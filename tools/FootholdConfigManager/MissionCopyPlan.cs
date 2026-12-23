using System.Text;
using System.Text.RegularExpressions;
using static FootholdConfigManager.MissionCopyCatalog;
using Table = FootholdConfigManager.MissionCopyTable;

namespace FootholdConfigManager;

internal sealed partial class MissionCopyPlan(Transition rule)
{
    internal static string OutputName(string path, string oldVersion, string newVersion)
    {
        var name = Path.GetFileName(path);
        if (name.EndsWith(".miz.orig",StringComparison.OrdinalIgnoreCase)) name = name[..^5];
        var stem = Path.GetFileNameWithoutExtension(name);
        var pattern = new Regex(@"(?<![\d.])" + Regex.Escape(oldVersion) + @"(?![\d.])");
        var matches = pattern.Matches(stem);
        Require(matches.Count <= 1,"Ambiguous source version in filename.");
        var updated = (matches.Count == 1 ? pattern.Replace(stem,newVersion) : stem + "_" + newVersion) + ".miz";
        Require(WeatherExportNames.Normalize(updated,path,Path.GetDirectoryName(Path.GetFullPath(path))!,keepBoth:true) == updated,
            "The proposed mission filename requires unsupported normalization.");
        return updated;
    }

    internal sealed record Edit(int Start, int End, string Block);
    private sealed record Operation(object[] Path, string Block);
    private readonly List<Operation> _added = [], _replaced = [];
    private readonly Dictionary<string,string> _hashes = new(StringComparer.Ordinal);
    private readonly Dictionary<string,string> _refs = new(StringComparer.Ordinal);
    private Dictionary<(object,object),object[]> _statics = new();
    private sealed record AircraftSlot(bool AI, Table Original, Table Target, int Origin);
    private static readonly string[] AircraftKeys = ["livery_id","onboard_num","hardpoint_racks","AddPropAircraft"];

    private static Table AircraftFields(Table unit)
    {
        var fields = new Table { Start = unit.Start, Fields = unit.Fields };
        foreach (var key in AircraftKeys)
            if (unit.TryGetValue(key,out var value)) fields[key] = value;
        if (unit.TryGetValue("payload",out var payload)) fields["payload"] = payload;
        return fields;
    }

    private readonly Dictionary<long,AircraftSlot> _aircraftSlots = new();
    private long _lastRule;
    private byte[] _originalConfig = [];
    internal long LayoutBytes => _originalConfig.LongLength + (rule.Layout == null ? 0 : _replaced.Sum(x=>2L*x.Block.Length));
    private string Fingerprint(Table doc) => rule.Layout == null ? doc.Protected(_statics) : MissionLayout.Protected(doc);
    private string _before = "", _after = "";
    internal string? Previous => rule.MooseKey == "" ? null : rule.Scripts[rule.MooseKey];
    internal Dictionary<string,MissionArchiveMember> Defaults { get; } = new(StringComparer.Ordinal);
    internal MissionArchiveMember Config { get; private set; } = null!;
    internal FilePatchTarget Target { get; private set; } = null!;
    private static readonly Regex Cartridge = new(@"\A[Dd][Tt][Cc]/[^/\\:\x00-\x1f]+\.[Dd][Tt][Cc]\z");
    private static bool Image(string name) => Path.GetExtension(name).ToLowerInvariant() is
        ".png" or ".jpg" or ".jpeg" or ".bmp" or ".dds" or ".webp";

    private static Dictionary<string,string> Proof(InspectedMissionArchive archive)
    {
        var proof = new Dictionary<string,string>(StringComparer.Ordinal);
        foreach (var m in archive.Members)
        {
            if (m.Name is MapFile or "mission" or "options" or "warehouses" || Image(m.Name)) continue;
            proof.Add(m.Name,m.Name == Root+"dictionary" ? "" : m.Sha256);
        }
        return proof;
    }
    private static Table Parse(InspectedMissionArchive archive, string member, CancellationToken token)
    {
        Require(archive.Captures.ContainsKey(member),"Missing mission or resource map.");
        return Table.Parse(Table.Utf8.GetString(archive.Captures[member]), member == MapFile ? "mapResource" : "mission",token);
    }

    private void CheckMap(Table map, bool updated, bool player)
    {
        foreach (var (key,name) in _refs)
            Require(map.Text(key) == (updated && key == rule.MooseKey ? Moose : name),"Changed mission resource.");
        foreach (var key in map.Keys)
            Require(key is string s && (_refs.ContainsKey(s) || player && Image(map.Text(s))),"Unexpected mission resource.");
        foreach (var (key,name) in rule.Scripts)
        {
            var script = updated && key == rule.MooseKey ? Moose : name;
            Require(map.Text(key) == script && map.Values.Count(v => string.Equals(v as string,script,StringComparison.OrdinalIgnoreCase)) == 1,
                "Changed or ambiguous script binding.");
        }
    }

    internal static MissionCopyPlan Create(Transition rule, InspectedMissionArchive source, InspectedMissionArchive target, CancellationToken token)
    {
        var plan = new MissionCopyPlan(rule);
        var map = Parse(source,MapFile,token);
        foreach (var (k,v) in map)
        {
            Require(k is string && v is string,"Invalid resource map.");
            plan._refs.Add((string)k,(string)v);
        }
        plan.CheckMap(map,false,false);
        var right = target.Members.ToDictionary(m => m.Name,StringComparer.Ordinal);
        var targetMap = Parse(target,MapFile,token);
        if (rule.Layout is { } layout)
            MissionLayout.CheckMap(map,targetMap,rule.Scripts,rule.MooseKey,layout.Keys);
        else plan.CheckMap(targetMap,true,false);
        var expected = Proof(source);
        foreach (var pair in expected) plan._hashes.Add(pair.Key,pair.Value);
        var replacements = new List<FilePatchReplacement>();
        foreach (var (key,script) in rule.Scripts)
        {
            var name = Root + (key == rule.MooseKey ? Moose : script);
            Require(right.ContainsKey(name) && expected.Remove(Root+script), "Missing script.");
            var member = right[name];
            Require(expected.TryAdd(name,member.Sha256),"MOOSE filename conflict.");
            var config = RuntimeSettings.SupportedConfigFileNames.Contains(script);
            if (config)
            {
                plan.Config = member;
                plan._originalConfig = source.Captures[name];
                foreach (var (input,version) in new[] { (source,rule.Source.Tag),(target,rule.Target.Tag) })
                {
                    var bytes = input.Captures[name];
                    Require(MissionVersionStamp.Read(bytes) == new MissionVersionStamp(MissionVersionStamp.NormalizeVersion(version),rule.Map)
                        && Table.Utf8.GetString(bytes).TrimStart('\uFEFF').Split('\n',2)[0].TrimEnd('\r') == "-- Foothold release: " + version,
                        "Wrong embedded Config identity.");
                }
            }
            if (config || key == rule.MooseKey || member.Sha256 != plan._hashes[Root+script])
            {
                plan.Defaults.Add(name,member);
                replacements.Add(new("mission:"+member.Sha256,name,key,config ? script : null));
            }
        }
        var actual = Proof(target);
        Require(actual.Count == expected.Count && expected.All(e => actual.GetValueOrDefault(e.Key) == e.Value),
            "Unexpected change to release members.");
        var a = Parse(source,"mission",token);
        var b = Parse(target,"mission",token);
        plan._lastRule = a.Table("trigrules").Keys.Cast<long>().DefaultIfEmpty().Max();
        // Group transfers can change the path to an aircraft. Match by ID and protect both releases' fields.
        var existing = AircraftUnits(a).ToDictionary(x => x.Id,x => x.Unit);
        var start = b.Table("coalition").Start;
        foreach (var (id,unit) in AircraftUnits(b))
        {
            if (!existing.TryGetValue(id,out var old)) continue;
            bool ai = old.GetValueOrDefault("skill") is not ("Client" or "Player");
            plan._aircraftSlots.Add(id,new(ai,AircraftFields(old),AircraftFields(unit),start));
        }
        var theatre = a.Text("theatre");
        plan.Target = new(rule.Family,theatre,rule.Source.MissionDigest,rule.Target.Tag[1..],rule.Target.MissionDigest,
            "","",replacements,[]);
        Require(MissionWarehouseService.GetMapVariant(plan.Target) == rule.Map,"Unexpected mission theatre.");
        if (rule.Layout is { } approval)
        {
            Require(MissionLayout.Compare(a,b,approval.Keys) == (approval.Moved,rule.Planes,rule.Vehicles,rule.Zones),
                "Publisher layout counts disagree.");
            plan._before = plan.Fingerprint(a);
            // The output retains the original failures, including when DCS added disabled defaults.
            if (a.TryGetValue("failures",out var failures)) b["failures"] = failures;
            plan._after = plan.Fingerprint(b);
            var text = Table.Utf8.GetString(target.Captures["mission"]);
            foreach (var name in MissionLayout.Blocks)
            {
                if (name is "trig" or "trigrules") continue;
                var value = b.Table(name);
                plan._replaced.Add(new([name],text[value.Start..value.End]));
            }
            return plan;
        }
        plan._statics = a.StaticKeys();
        plan._before = a.Protected(plan._statics);
        plan._after = b.Protected(plan._statics);
        plan.Compare(a,b,Table.Utf8.GetString(target.Captures["mission"]),token);
        plan.CheckIds(a,token);
        return plan;
    }

    private static IEnumerable<(long Id, Table Unit)> AircraftUnits(Table doc)
    {
        foreach (var side in doc.Table("coalition").Tables)
        foreach (var country in side.Table("country").Tables)
        foreach (var kind in new[] {"plane","helicopter"})
        {
            if (!country.ContainsKey(kind) || !country.Table(kind).ContainsKey("group")) continue;
            foreach (var group in country.Table(kind).Table("group").Tables)
            foreach (var unit in group.Table("units").Tables)
                yield return (unit.Id("unitId"),unit);
        }
    }

    private static bool LoadoutChanges(Table original, Table payload, HashSet<string> categories)
    {
        bool changed = false;
        foreach (var key in original.Keys.Union(payload.Keys))
        {
            var value = payload.GetValueOrDefault(key);
            if (MissionLayout.Same(original.GetValueOrDefault(key),value)) continue;
            changed = true;
            if (key is "pylons")
            {
                Require(value is Table pylons && pylons.All(p => p.Key is long index && index > 0
                    && p.Value is Table store && store.Keys.All(k => k is "CLSID" or "settings")
                    && store.GetValueOrDefault("CLSID") is string
                    && (!store.ContainsKey("settings") || store["settings"] is Table)), "Invalid aircraft pylons.");
            }
            else if (key is "fuel" && value is string fuel)
                Require(Regex.IsMatch(fuel,@"\A[0-9]+(?:\.[0-9]+)?\z"),"Invalid aircraft fuel.");
            else
                Require(value is (long and >= 0L) or (double and >= 0d),"Invalid aircraft payload value.");
            categories.Add(key switch {
                "pylons" or "gun" or "ammo_type" => "Weapon loadouts",
                "chaff" or "flare" => "Countermeasures",
                "fuel" => "Fuel",
                _ => throw new InvalidDataException("Unsupported local payload change.")
            });
        }
        return changed;
    }

    private static readonly Regex ProtectedOption = new(
        "callsign|frequency|radio|datalink|link16|stn_l16|sadl|tn_idm|tacnet|tacan|ilschannel|persistentaircraftkey|iff|ky28|unitid|groupid",
        RegexOptions.IgnoreCase | RegexOptions.CultureInvariant);

    private static void CheckOption(string key, object? value, object? old, object? target)
    {
        Require(key.Length > 0 && !ProtectedOption.IsMatch(key),"Changed aircraft identity, radio or datalink setting.");
        Require(value is null or string or bool or long or double,"Invalid aircraft option.");
        if (key == "AllowJHMCS")
            Require(old == null && target == null && value is bool,"Invalid AllowJHMCS change.");
        else if (old != null && value != null)
            Require(old.GetType() == value.GetType() || (old is long or double && value is long or double),
                "Changed aircraft option type.");
    }

    private sealed class AircraftChanges(string raw)
    {
        internal readonly Dictionary<(int Start,int End,string Key),string> Edits = new();
        internal readonly HashSet<string> Categories = new(StringComparer.Ordinal);
        internal readonly SortedSet<string> Flags = new(StringComparer.Ordinal);
        internal int Count, AI;

        internal bool Take(Table table, string key, Table reference, Table target, int origin, AircraftChanges? expected)
        {
            int i = target.Start + 1, j = i;
            if (target.Fields != null && target.Fields.TryGetValue(key,out var span)) (i,j) = (span.Start,span.End);
            var edit = (i-origin,j-origin,key);
            var value = table.GetValueOrDefault(key);
            var prior = reference.GetValueOrDefault(key);
            if (expected != null ? !expected.Edits.ContainsKey(edit) : Equals(value,prior)) return false;
            var literal = "";
            if (value != null)
            {
                var field = table.Fields![key];
                literal = "[\"" + key + "\"]=" + raw[field.Left..field.Right] + ",";
            }
            Require(Edits.TryAdd(edit,literal),"Duplicate aircraft edit.");
            if (prior == null) table.Remove(key);
            else table[key] = prior;
            return true;
        }
    }

    private AircraftChanges TakeAircraft(Table doc, string raw, AircraftChanges? expected = null)
    {
        // Normalize the disposable comparison tree and verify each literal again after patching.
        var changes = new AircraftChanges(raw);
        foreach (var (id,unit) in AircraftUnits(doc))
        {
            if (!_aircraftSlots.TryGetValue(id,out var slot)) continue;
            var baseline = expected == null ? slot.Original : slot.Target;
            bool changed = false;
            foreach (var key in AircraftKeys)
            {
                var value = unit.GetValueOrDefault(key);
                if (key == "AddPropAircraft" && value is Table props && baseline.GetValueOrDefault(key) is Table prior)
                {
                    var original = slot.Original.Table(key);
                    var incoming = slot.Target.Table(key);
                    // Only patch locally changed options so new author defaults still take effect.
                    foreach (var name in props.Keys.Union(prior.Keys).OfType<string>().ToArray())
                    {
                        var option = props.GetValueOrDefault(name);
                        if (!changes.Take(props,name,prior,incoming,slot.Origin,expected)) continue;
                        CheckOption(name,option,original.GetValueOrDefault(name),incoming.GetValueOrDefault(name));
                        if (name == "AllowJHMCS") continue;
                        if (!original.ContainsKey(name) && !incoming.ContainsKey(name) && option is bool flag)
                            changes.Flags.Add(name + (flag ? " = true" : " = false"));
                        else changes.Categories.Add("Aircraft options");
                        changed = true;
                    }
                    continue;
                }
                if (!changes.Take(unit,key,baseline,slot.Target,slot.Origin,expected)) continue;
                if (key == "AddPropAircraft")
                {
                    Require(value is Table && !baseline.ContainsKey(key),"Missing or invalid aircraft options.");
                    foreach (var entry in (Table)value!)
                        CheckOption(entry.Key as string ?? "",entry.Value,null,null);
                }
                else Require(key == "hardpoint_racks" ? value is null or bool : value is null or string,
                    "Invalid aircraft customization.");
                changes.Categories.Add(key switch {
                    "livery_id" => "Custom liveries", "onboard_num" => "Onboard numbers",
                    "hardpoint_racks" => "Weapon loadouts", _ => "Aircraft options"
                });
                changed = true;
            }
            if (slot.Original.GetValueOrDefault("payload") is Table originalPayload
                && slot.Target.GetValueOrDefault("payload") is Table targetPayload
                && unit.GetValueOrDefault("payload") is Table payload
                && LoadoutChanges(originalPayload,payload,changes.Categories))
            {
                var edit = (targetPayload.Start-slot.Origin,targetPayload.End-slot.Origin,"payload");
                Require(changes.Edits.TryAdd(edit,raw[payload.Start..payload.End]),"Duplicate aircraft payload.");
                unit["payload"] = originalPayload;
                changed = true;
            }
            if (changed)
            {
                changes.Count++;
                if (slot.AI) changes.AI++;
            }
        }
        if (changes.Categories.Contains("Fuel") && changes.Categories.Contains("Countermeasures"))
        {
            changes.Categories.Remove("Fuel");
            changes.Categories.Remove("Countermeasures");
            changes.Categories.Add("Fuel and countermeasures");
        }
        return changes;
    }

    private void Compare(Table a, Table b, string target, CancellationToken token)
    {
        var path = new List<object>();
        var units = new HashSet<Table>();
        var zones = new HashSet<Table>();
        void Change(int depth, HashSet<Table> distinct)
        {
            var keys = path.Take(depth).ToArray();
            var value = b.At(keys);
            if (distinct.Add(value)) _replaced.Add(new(keys,target[value.Start..value.End]));
        }
        void Difference()
        {
            if (path is ["map", "centerX" or "centerY" or "zoom"]) return;
            if (path is ["coalition","red","country",long,"plane","group",long slot])
            {
                var parent = a.At(path.Take(6));
                var group = b.At(path);
                Require(slot > 0 && !parent.ContainsKey(slot) && group.Text("task") == "CAP" && group["lateActivation"] is true
                    && group.Text("name").StartsWith("RED_",StringComparison.Ordinal) && group.Table("units").Count > 0
                    && group.Table("units").Tables.All(u => u.Text("skill") is not ("Client" or "Player")),
                    "Unexpected aircraft group.");
                _added.Add(new(path.ToArray(),target[group.Start..group.End]));
                return;
            }
            if (path is ["coalition","red","country",long,"vehicle","group",long,"units",long,
                         "type" or "livery_id" or "AddPropVehicle", ..] &&
                a.At(path.Take(9)).Text("type") == "CHAP_MATV" && b.At(path.Take(9)).Text("type") == "CHAP_Atlet")
            {
                Change(9,units);
                return;
            }
            if (path is ["triggers","zones",long,"x" or "y"])
            {
                var zone = a.At(path.Take(3));
                var name = zone.Text("name");
                Require(zone["type"] is 0L && Regex.IsMatch(name,@"\A.+-[1-9][0-9]*\z")
                    && zone[path[3]] is double or long && b.At(path.Take(3))[path[3]] is double or long,"Unexpected subzone.");
                var all = a.Table("triggers").Table("zones");
                var parent = name[..name.LastIndexOf('-')];
                Require(all.Tables.Count(z => z.Text("name") == name) == 1 && all.Tables.Count(z => z.Text("name") == parent) == 1,
                    "Ambiguous subzone.");
                Change(3,zones);
                return;
            }
            throw new InvalidDataException("Unsupported author change. A full mission is required.");
        }
        void Walk(Table left, Table right)
        {
            token.ThrowIfCancellationRequested();
            foreach (var key in left.Keys.Union(right.Keys))
            {
                if (path.Count == 0 && key is "weather" or "date" or "start_time" or "forcedOptions" or "currentKey" or "maxDictId") continue;
                path.Add(key);
                var l = left.GetValueOrDefault(key);
                var r = right.GetValueOrDefault(key);
                if (l is Table x && r is Table y) Walk(x,y);
                else if (!Equals(l,r)) Difference();
                path.RemoveAt(path.Count-1);
            }
        }
        Walk(a,b);
        Require((_added.Count,units.Count,zones.Count) == (rule.Planes,rule.Vehicles,rule.Zones),
            "Publisher operation counts disagree.");
    }

    private void CheckIds(Table doc, CancellationToken token)
    {
        var groups = new HashSet<long>();
        var units = new HashSet<long>();
        var names = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        foreach (var side in doc.Table("coalition").Tables)
        foreach (var country in side.Table("country").Tables)
        foreach (var kind in new[] {"plane","helicopter","vehicle","ship","static"})
        {
            if (!country.ContainsKey(kind) || !country.Table(kind).ContainsKey("group")) continue;
            foreach (var g in country.Table(kind).Table("group").Tables)
            {
                Require(groups.Add(g.Id("groupId")),"Duplicate group ID.");
                names.Add(g.Text("name"));
                foreach (var u in g.Table("units").Tables)
                {
                    Require(units.Add(u.Id("unitId")),"Duplicate unit ID.");
                    names.Add(u.Text("name"));
                }
            }
        }
        groups.UnionWith(units);
        void Admit(Table item,string key)
        {
            var id = item.Id(key);
            var name = item.Text("name");
            Require(id > 0 && groups.Add(id) && name.Length > 0 && names.Add(name),
                "New aircraft conflicts with an existing name or ID.");
        }
        foreach (var op in _added)
        {
            var g = Table.Parse("mission="+op.Block,"mission",token);
            Admit(g,"groupId");
            foreach (var u in g.Table("units").Tables) Admit(u,"unitId");
        }
    }

    private static void CheckPlayer(Table doc,InspectedMissionArchive archive,CancellationToken token)
    {
        static double Number(Table row,string key) => row.GetValueOrDefault(key) switch
        {
            long i => i, double f => f, _ => throw new InvalidDataException("Invalid "+key+".")
        };
        var date=doc.Table("date");
        var year=date.Id("Year");
        var month=date.Id("Month");
        var day=date.Id("Day");
        Require(year is >=1 and <=9999 && month is >=1 and <=12 && day>=1 &&
            day<=DateTime.DaysInMonth((int)year,(int)month),"Invalid mission date.");
        Require(Number(doc,"start_time") is >=0 and <86400,"Invalid mission start time.");
        doc.Table("forcedOptions");
        doc.Table("weather").Table("clouds");
        var wind=doc.Table("weather").Table("wind");
        foreach (var level in new[]{"atGround","at2000","at8000"})
        {
            var layer=wind.Table(level);
            Require(Number(layer,"speed")>=0 && Number(layer,"dir") is >=0 and <=360,"Invalid wind at "+level+".");
        }
        Require(archive.Captures.ContainsKey(Root+"dictionary") && archive.Captures.ContainsKey("options"),
            "Missing briefing dictionary or options.");
        var dictionary=Table.Parse(Table.Utf8.GetString(archive.Captures[Root+"dictionary"]),"dictionary",token);
        foreach (var field in new[]{"descriptionText","descriptionBlueTask","descriptionRedTask","descriptionNeutralsTask","sortie"})
            if (doc.Text(field) is { Length: >0 } id) dictionary.Text(id);
        Table.Parse(Table.Utf8.GetString(archive.Captures["options"]),"options",token);
    }

    private int EmbeddedChanges(byte[] local)
    {
        Require(MissionVersionStamp.Read(local) == MissionVersionStamp.Read(_originalConfig)
            && Table.Utf8.GetString(local).TrimStart('\uFEFF').Split('\n',2)[0].TrimEnd('\r') == "-- Foothold release: " + rule.Source.Tag,
            "The embedded Config identity differs.");
        Dictionary<string,string> Settings(byte[] bytes)
        {
            var root = WeatherLua.Parse(Table.Utf8.GetString(bytes), Config.Name);
            var values = new Dictionary<string,string>(StringComparer.Ordinal);
            foreach (var statement in root.Statements.Statements.OfType<Loretta.CodeAnalysis.Lua.Syntax.AssignmentStatementSyntax>())
                if (statement.Variables.Count == 1 && statement.EqualsValues.Values.Count == 1)
                    values[statement.Variables[0].ToString()] = string.Join(" ", statement.EqualsValues.Values[0].DescendantTokens().Select(t => t.Text));
            return values;
        }
        var before = Settings(_originalConfig);
        var after = Settings(local);
        return before.Keys.Union(after.Keys).Count(key => before.GetValueOrDefault(key) != after.GetValueOrDefault(key));
    }

    internal MissionCopyEdits Review(InspectedMissionArchive archive, string sourcePath, CancellationToken token)
    {
        var hashes = Proof(archive);
        // A validated legacy receipt describes the previous copy, never its eligibility.
        hashes.Remove(MissionFileUpdateService.ReceiptPath);
        foreach (var name in hashes.Keys.Except(_hashes.Keys).ToArray())
            if (Cartridge.IsMatch(name) || name.Equals("DTC/",StringComparison.OrdinalIgnoreCase)
                && archive.Members.Any(m => m.Name == name && m.Length == 0)) hashes.Remove(name);
        int? configChanges = null;
        if (hashes.TryGetValue(Config.Name, out var hash) && hash != _hashes[Config.Name])
        {
            configChanges = EmbeddedChanges(archive.Captures[Config.Name]);
            // Only this Config will be replaced. All other member checks still apply.
            hashes[Config.Name] = _hashes[Config.Name];
        }
        var resources = Parse(archive,MapFile,token);
        var extra = PlayerBindings(resources,archive,hashes);
        if (extra.Count>0 && rule.Layout?.Keys is { Count:>0 } keys)
        {
            using var zip=System.IO.Compression.ZipFile.OpenRead(sourcePath);
            foreach (var k in extra)
            {
                token.ThrowIfCancellationRequested();
                var name=resources.Text(k);
                var entry=zip.GetEntry(Root+name)!;
                var bytes=new byte[checked((int)entry.Length)];
                using var input=entry.Open();
                input.ReadExactly(bytes);
                foreach (Match m in Regex.Matches(Encoding.Latin1.GetString(bytes),@"\bResKey_Action_[0-9]+\b",RegexOptions.ECMAScript))
                    Require(!keys.ContainsKey(m.Value),name+" refers to a retiring script key "+m.Value+".");
            }
        }
        Require(hashes.Count == _hashes.Count && _hashes.All(e => hashes.GetValueOrDefault(e.Key) == e.Value),
            "Modified or missing script or mission resource.");
        var mapping = MergeBindings(archive,resources,token);
        if (Previous is { } previous)
        {
            var raw = Table.Utf8.GetString(archive.Captures[MapFile]);
            var at = raw.IndexOf(previous,StringComparison.Ordinal);
            Require(at >= 0 && at == raw.LastIndexOf(previous,StringComparison.Ordinal) &&
                !archive.Members.Any(m => m.Name.Equals(Root+Moose,StringComparison.OrdinalIgnoreCase)),"MOOSE filename conflict.");
            CheckReferences(sourcePath,previous,token);
        }
        Require(archive.Captures.ContainsKey("mission"),"Missing mission or resource map.");
        var mission = Table.Utf8.GetString(archive.Captures["mission"]);
        var doc = Table.Parse(mission,"mission",token);
        foreach (var field in new[]{"pictureFileNameServer","pictureFileNameB","pictureFileNameR","pictureFileNameN"})
            if (doc.ContainsKey(field))
                foreach (string key in doc.Table(field).Values)
                    Require(Image(resources.Text(key)) && archive.Members.Any(m=>m.Name==Root+resources.Text(key)),
                        "Missing briefing image.");
        if (rule.Layout != null) CheckPlayer(doc,archive,token);
        var aircraft = TakeAircraft(doc,mission);
        Require(Fingerprint(BaseDocument(doc,extra)) == _before,"Local groups, triggers or zones differ from the source.");
        CheckIds(doc,token);
        var edits = new List<Edit>();
        var highest = TriggerEdits(doc,archive,edits);
        foreach (var op in _replaced)
        {
            var local = doc.At(op.Path);
            var block = op.Block;
            if (op.Path is ["coalition"] && aircraft.Edits.Count > 0)
            {
                var overrides = aircraft.Edits.OrderBy(e=>e.Key.Start).ThenBy(e=>e.Key.End)
                    .ThenBy(e=>e.Key.Key,StringComparer.Ordinal).Select(e => new Edit(e.Key.Start,e.Key.End,e.Value));
                block = MissionCopyEdits.Splice(block,overrides);
            }
            edits.Add(new(local.Start,local.End,block));
        }
        foreach (var op in _added)
        {
            var parent = doc.At(op.Path.SkipLast(1));
            Require(!parent.ContainsKey(op.Path[^1]),"Aircraft slot already taken.");
            edits.Add(new(parent.End-1,parent.End-1,"\n["+op.Path[^1]+"] = "+op.Block+",\n"));
        }
        var patch = new MissionCopyEdits(this,mapping,edits.OrderBy(e=>e.Start).ToArray())
        {
            EmbeddedConfigChanges = configChanges,
            CustomizedAircraft = aircraft.Categories.Count > 0 ? aircraft.Count : 0,
            CustomizedAI = aircraft.Categories.Count > 0 ? aircraft.AI : 0,
            AircraftSettings = new[] { "Custom liveries","Onboard numbers","Weapon loadouts","Aircraft options",
                "Fuel","Countermeasures","Fuel and countermeasures" }
                .Where(aircraft.Categories.Contains).Concat(aircraft.Flags).ToArray(),
            CustomScripts = extra.Select(k => resources.Text(k)).Order(StringComparer.Ordinal).ToArray()
        };
        if (edits.Count > 0)
        {
            var result = patch.Apply(archive.Captures["mission"]);
            var updated = Table.Utf8.GetString(result);
            var finished = Table.Parse(updated,"mission",token);
            Require(highest==0 || finished.Id("maxDictId")>=highest,"Resource counter mismatch.");
            var saved = TakeAircraft(finished,updated,aircraft);
            Require(saved.Edits.Count == aircraft.Edits.Count
                && aircraft.Edits.All(x => saved.Edits.GetValueOrDefault(x.Key) == x.Value),
                "Aircraft settings mismatch.");
            Require(Fingerprint(BaseDocument(finished,extra)) == _after,
                "Updated mission did not match the target.");
            patch = patch with { ResultHash = FilePatchEnvelope.Digest(result) };
        }
        return patch;
    }

    // Scan in bounded blocks, including references spanning two blocks.
    internal static void CheckReferences(string path,string previous,CancellationToken token)
    {
        using var archive = System.IO.Compression.ZipFile.OpenRead(path);
        var name = Encoding.ASCII.GetBytes(previous.ToLowerInvariant());
        var buffer = new byte[65536 + name.Length];
        foreach (var member in archive.Entries)
        {
            if (member.FullName == MapFile) continue;
            using var input = member.Open();
            int kept = 0, read;
            long total = 0;
            while ((read = input.Read(buffer,kept,65536)) > 0)
            {
                token.ThrowIfCancellationRequested();
                total += read;
                Require(total <= member.Length,"Unexpected archive length.");
                var block = buffer.AsSpan(0,kept+read);
                for (int i = kept; i < block.Length; i++)
                    if (block[i] is >= 65 and <= 90) block[i] += 32;
                Require(block.IndexOf(name) < 0,"Direct MOOSE filename reference.");
                kept = Math.Min(block.Length,name.Length-1);
                block[^kept..].CopyTo(buffer);
            }
        }
    }
}

internal sealed record MissionCopyEdits(MissionCopyPlan Plan,byte[]? Mapping,MissionCopyPlan.Edit[] Changes)
{
    internal string? ResultHash { get; init; }
    internal int? EmbeddedConfigChanges { get; init; }
    internal int CustomizedAircraft { get; init; }
    internal int CustomizedAI { get; init; }
    internal IReadOnlyList<string> AircraftSettings { get; init; } = [];
    internal IReadOnlyList<string> CustomScripts { get; init; } = [];
    internal byte[] Apply(byte[] bytes) => Table.Utf8.GetBytes(Splice(Table.Utf8.GetString(bytes),Changes));

    internal static string Splice(string text,IEnumerable<MissionCopyPlan.Edit> edits)
    {
        var output = new StringBuilder(text.Length);
        int start = 0;
        foreach (var edit in edits)
        {
            Require(start <= edit.Start && edit.Start <= edit.End && edit.End <= text.Length,"Overlapping mission edits.");
            output.Append(text,start,edit.Start-start).Append(edit.Block);
            start = edit.End;
        }
        output.Append(text,start,text.Length-start);
        return output.ToString();
    }
}
