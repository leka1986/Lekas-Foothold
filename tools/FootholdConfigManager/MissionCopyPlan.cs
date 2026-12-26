using System.IO.Compression;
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
    private readonly HashSet<string> _managedScripts = new(StringComparer.Ordinal);
    private readonly HashSet<long> _retiredUnits = [];
    private readonly Dictionary<string,string> _refs = new(StringComparer.Ordinal);
    private Dictionary<(object,object),object[]> _statics = new();
    private sealed record AircraftSlot(bool AI, string Type, Table Original, Table Target, int Origin);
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
    private IReadOnlyList<MissionLayout.WaypointChange> _waypoints = [];
    private IReadOnlyList<MissionLayout.FormationLiteral> _formations = [];
    private bool _mergeWaypointFields;
    private bool _legacyAlias;

    internal static MissionVersionStamp? LegacyAtlantic(byte[] config,byte[] mission)
    {
        var line=Table.Utf8.GetString(config,0,Math.Min(config.Length,512)).Split('\n',2)[0].TrimEnd('\r');
        const string prefix="-- Foothold release: v";
        if (!line.StartsWith(prefix,StringComparison.Ordinal) ||
            line[prefix.Length..] is not ("6.7.0" or "6.7.1" or "6.7.2" or "6.7.5" or "6.7.7" or "6.7.8")) return null;
        return Table.Parse(Table.Utf8.GetString(mission),"mission",CancellationToken.None).Text("theatre")=="Falklands"
            ? new(line[prefix.Length..],"South Atlantic") : null;
    }
    private bool _preserveWaypointConfig;
    private byte[] _compressedWaypointSource = [];
    private string _waypointSourceLayout = "";
    private Dictionary<long,string> _removedZones = [];
    private long _lastRule;
    private byte[] _originalConfig = [];
    internal long LayoutBytes => _originalConfig.LongLength + (rule.Layout == null ? 0 : _replaced.Sum(x=>2L*x.Block.Length)) +
        _formations.Sum(f => 2L*f.Text.Length) + _compressedWaypointSource.LongLength;
    private string Fingerprint(Table doc) => rule.Layout == null ? doc.Protected(_statics) :
        MissionLayout.Protected(doc,_formations.Count!=0);
    private string _before = "", _after = "";
    private MissionScriptLinks _links = new();
    internal readonly Dictionary<string,string> RenamedFiles = new(StringComparer.Ordinal);
    internal readonly HashSet<string> NewFiles = new(StringComparer.Ordinal);
    internal Dictionary<string,MissionArchiveMember> Defaults { get; } = new(StringComparer.Ordinal);
    internal MissionArchiveMember Config { get; private set; } = null!;
    internal FilePatchTarget Target { get; private set; } = null!;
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
        var legacy=rule.Layout!=null && rule.Map=="South Atlantic" &&
            rule.Scripts.GetValueOrDefault("ResKey_Action_82")=="SA_SETUP.lua" &&
            LegacyAtlantic(source.Captures[Root+"Foothold Config.lua"],source.Captures["mission"]) is not null;
        if (legacy && map.GetValueOrDefault("ResKey_Action_62") is "SA_SETUP.lua")
        {
            Require(!Regex.IsMatch(Table.Utf8.GetString(source.Captures["mission"]),@"\bResKey_Action_62\b"),
                "Active South Atlantic setup alias.");
            plan._legacyAlias=true;
            map.Remove("ResKey_Action_62");
        }
        foreach (var (k,v) in map)
        {
            Require(k is string && v is string,"Invalid resource map.");
            plan._refs.Add((string)k,(string)v);
        }
        plan.CheckMap(map,false,false);
        var right = target.Members.ToDictionary(m => m.Name,StringComparer.Ordinal);
        var targetMap = Parse(target,MapFile,token);
        var a = Parse(source,"mission",token);
        var b = Parse(target,"mission",token);
        if (rule.Layout is { } layout)
            plan._links=MissionScriptLinks.Inspect(a,b,map,targetMap,rule.Scripts,layout.Keys,rule.MooseKey,
                Table.Utf8.GetString(target.Captures["mission"]));
        else
        {
            plan.CheckMap(targetMap,true,false);
            if (rule.MooseKey!="") plan._links.Renames.Add(rule.MooseKey,Moose);
        }
        var expected = Proof(source);
        foreach (var pair in expected) plan._hashes.Add(pair.Key,pair.Value);
        var replacements = new List<FilePatchReplacement>();
        foreach (var (key,script) in rule.Scripts)
        {
            var name = Root + plan._links.Renames.GetValueOrDefault(key,script);
            if (name!=Root+script) plan.RenamedFiles.Add(Root+script,name);
            Require(right.ContainsKey(name) && expected.Remove(Root+script), "Missing script.");
            var member = right[name];
            Require(expected.TryAdd(name,member.Sha256),"Script filename conflict.");
            var config = RuntimeSettings.SupportedConfigFileNames.Contains(script);
            if (config)
            {
                plan.Config = member;
                plan._originalConfig = source.Captures[name];
                foreach (var (input,version) in new[] { (source,rule.Source.Tag),(target,rule.Target.Tag) })
                {
                    var bytes = input.Captures[name];
                    var stamp=MissionVersionStamp.Read(bytes);
                    Require((stamp == new MissionVersionStamp(MissionVersionStamp.NormalizeVersion(version),rule.Map)
                            || legacy && input==source && stamp is null)
                        && Table.Utf8.GetString(bytes).TrimStart('\uFEFF').Split('\n',2)[0].TrimEnd('\r') == "-- Foothold release: " + version,
                        "Wrong embedded Config identity.");
                }
            }
            // Managed filenames refer to the player's input archive.
            if (!config) plan._managedScripts.Add(Root+script);
            plan.Defaults.Add(name,member);
            replacements.Add(new("mission:"+member.Sha256,name,key,config ? script : null));
        }
        foreach (var (key,script) in plan._links.Added)
        {
            var name=Root+script;
            var member=right[name];
            Require(expected.TryAdd(name,member.Sha256),"Script filename conflict.");
            plan.NewFiles.Add(name);
            plan.Defaults.Add(name,member);
            replacements.Add(new("mission:"+member.Sha256,name,key,null));
        }
        var actual = Proof(target);
        Require(actual.Count == expected.Count && expected.All(e => actual.GetValueOrDefault(e.Key) == e.Value),
            "Unexpected change to release members.");
        plan._lastRule = a.Table("trigrules").Keys.Cast<long>().DefaultIfEmpty().Max();
        // Group transfers can change the path to an aircraft. Match by ID and protect both releases' fields.
        var existing = AircraftUnits(a).ToDictionary(x => x.Id,x => x.Unit);
        var start = b.Table("coalition").Start;
        foreach (var (id,unit) in AircraftUnits(b))
        {
            if (!existing.TryGetValue(id,out var old)) continue;
            bool ai = old.GetValueOrDefault("skill") is not ("Client" or "Player");
            plan._aircraftSlots.Add(id,new(ai,old.Text("type"),AircraftFields(old),AircraftFields(unit),start));
        }
        var theatre = a.Text("theatre");
        plan.Target = new(rule.Family,theatre,rule.Source.MissionDigest,rule.Target.Tag[1..],rule.Target.MissionDigest,
            "","",replacements,[]);
        Require(MissionWarehouseService.GetMapVariant(plan.Target) == rule.Map,"Unexpected mission theatre.");
        if (rule.Layout is { } approval)
        {
            var counts = MissionLayout.Compare(a,b,approval.Keys,scriptChanges:plan._links.Changed || approval.Keys.Count>0,
                retiredUnits:plan._retiredUnits);
            Require((counts.Moved,counts.Planes,counts.Vehicles,counts.Zones) == (approval.Moved,rule.Planes,rule.Vehicles,rule.Zones),
                "Publisher layout counts disagree.");
            var text = Table.Utf8.GetString(target.Captures["mission"]);
            var incomingZones=b.At(["triggers","zones"]).Tables.Select(z=>z.Id("zoneId")).ToHashSet();
            plan._removedZones=a.At(["triggers","zones"]).Tables.Where(z=>!incomingZones.Contains(z.Id("zoneId")))
                .ToDictionary(z=>z.Id("zoneId"),z=>z.Text("name"));
            // Every approved layout needs the same custom merge, even a move with no additions.
            plan._mergeWaypointFields = true;
            plan._waypoints = counts.Waypoints;
            plan._formations = counts.Formations.Select(f =>
                new MissionLayout.FormationLiteral(f,text[f.After.Start..f.After.End])).ToArray();
            // Keep room for the selected warehouse while several maps share the preparation budget.
            using var buffer = new MemoryStream();
            using (var compressor = new DeflateStream(buffer, CompressionLevel.Fastest, leaveOpen:true))
                compressor.Write(source.Captures["mission"]);
            plan._compressedWaypointSource = buffer.ToArray();
            plan._waypointSourceLayout = MissionLayout.ReviewedWaypointLayout(a,[]);
            plan._preserveWaypointConfig = ConfigBody(plan._originalConfig) == ConfigBody(target.Captures[plan.Config.Name]);
            if (counts.FieldMerge) return plan;
            plan._before = plan.Fingerprint(a);
            // The output retains the original failures, including when DCS added disabled defaults.
            if (a.TryGetValue("failures",out var failures)) b["failures"] = failures;
            // Compare() verified the trigger changes. The copy keeps the player's keys.
            b["trig"]=a["trig"];
            b["trigrules"]=a["trigrules"];
            plan._after = plan.Fingerprint(b);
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

    private static readonly Dictionary<string,(string Category,string? Pattern)> ReviewedAircraftOptions = new(StringComparer.Ordinal)
    {
        ["STN_L16"] = ("Datalink station numbers","[A-Za-z0-9]{5}"),
        ["TN_IDM_LB"] = ("Datalink station numbers","[0-9]{1,3}"),
        ["VoiceCallsignLabel"] = ("Aircraft callsigns","[A-Za-z0-9]{2}"),
        ["VoiceCallsignNumber"] = ("Aircraft callsigns","[0-9]{1,3}"),
        ["OwnshipCallSign"] = ("Aircraft callsigns","[A-Za-z0-9-]{1,12}"),
        ["IFFMode2Code"] = ("IFF Mode 2","auto|[0-7]{4}"),
        ["IffMode2Digit1"] = ("IFF Mode 2",null),
        ["IffMode2Digit2"] = ("IFF Mode 2",null),
        ["IffMode2Digit3"] = ("IFF Mode 2",null),
        ["IffMode2Digit4"] = ("IFF Mode 2",null)
    };

    private string? CheckOption(string key, object? value, object? old, object? target)
    {
        var (category,pattern) = _mergeWaypointFields ? ReviewedAircraftOptions.GetValueOrDefault(key) : default;
        Require(key.Length > 0 && (category is not null || !ProtectedOption.IsMatch(key)),
            "Changed aircraft identity, radio or datalink setting.");
        if (category is not null)
            Require(pattern is null ? value is long and >= 0 and <= 7
                : value is string text && Regex.IsMatch(text,@"\A(?:"+pattern+@")\z",RegexOptions.CultureInvariant),
                "Invalid aircraft station number, callsign or IFF setting.");
        Require(value is null or string or bool or long or double,"Invalid aircraft option.");
        if (key == "AllowJHMCS")
            Require(old == null && target == null && value is bool,"Invalid AllowJHMCS change.");
        else if (old != null && value != null)
            Require(old.GetType() == value.GetType() || (old is long or double && value is long or double),
                "Changed aircraft option type.");
        return category;
    }

    // Like the web custom merge, validate only protected options on the same aircraft.
    private void CheckCustomAircraft(Table original,Table unit)
    {
        if (!unit.ContainsKey("AddPropAircraft")) return;
        var before = original.GetValueOrDefault("AddPropAircraft") as Table;
        foreach (var (key,value) in unit.Table("AddPropAircraft"))
        {
            if (key is not string name) throw new InvalidDataException("Invalid aircraft option name.");
            var old = before?.GetValueOrDefault(key);
            if (!Equals(value,old) && (ReviewedAircraftOptions.ContainsKey(name) || ProtectedOption.IsMatch(name)))
                CheckOption(name,value,old,null);
        }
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
            // A replacement aircraft is part of the custom mission, not a loadout on the old slot.
            if (_mergeWaypointFields && unit.Text("type") != slot.Type) continue;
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
                        var category = CheckOption(name,option,original.GetValueOrDefault(name),incoming.GetValueOrDefault(name));
                        if (name == "AllowJHMCS") continue;
                        if (!original.ContainsKey(name) && !incoming.ContainsKey(name) && option is bool flag)
                            changes.Flags.Add(name + (flag ? " = true" : " = false"));
                        else changes.Categories.Add(category ?? "Aircraft options");
                        changed = true;
                    }
                    continue;
                }
                if (!changes.Take(unit,key,baseline,slot.Target,slot.Origin,expected)) continue;
                if (key == "AddPropAircraft")
                {
                    Require(value is Table && !baseline.ContainsKey(key),"Missing or invalid aircraft options.");
                    foreach (var entry in (Table)value!)
                        if (CheckOption(entry.Key as string ?? "",entry.Value,null,null) is { } category)
                            changes.Categories.Add(category);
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

    internal bool MatchesUnstamped(byte[] local)
    {
        var parts=Table.Utf8.GetString(_originalConfig).Split('\n',4);
        return parts.Length==4 && parts[0].TrimEnd()=="-- Foothold release: "+rule.Source.Tag &&
            parts[1].TrimEnd()=="-- Foothold mission version: "+rule.Source.Tag &&
            parts[2].TrimEnd()=="-- Foothold map: "+rule.Map &&
            local.AsSpan().SequenceEqual(Table.Utf8.GetBytes(parts[3]));
    }

    private int EmbeddedChanges(byte[] local)
    {
        Require(MissionVersionStamp.Read(local) == MissionVersionStamp.Read(_originalConfig)
            && Table.Utf8.GetString(local).TrimStart('\uFEFF').Split('\n',2)[0].TrimEnd('\r') == "-- Foothold release: " + rule.Source.Tag,
            "The embedded Config identity differs.");
        Dictionary<string,string> Settings(byte[] bytes)
        {
            var root = WeatherLua.Parse(Table.Utf8.GetString(bytes).TrimStart('\uFEFF'), Config.Name);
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

    private static string ConfigBody(byte[] content)
    {
        var noIdentity = Table.Utf8.GetString(MissionVersionStamp.Remove(content));
        return noIdentity[(noIdentity.IndexOf('\n') + 1)..].TrimStart('\r','\n');
    }

    internal byte[] RestampPlayerConfig(byte[] content)
    {
        var text = Table.Utf8.GetString(content).TrimStart('\uFEFF');
        var rest = text.IndexOf('\n');
        var newline = rest > 0 && text[rest - 1] == '\r' ? "\r\n" : "\n";
        var revised = Table.Utf8.GetBytes("-- Foothold release: " + rule.Target.Tag + newline + text[(rest + 1)..]);
        return MissionVersionStamp.Write(revised,rule.Target.Tag,rule.Map);
    }

    internal static void CheckRemovedNames(string script,IReadOnlySet<string> removed)
    {
        if (removed.Count == 0) return;
        foreach (Match match in Regex.Matches(script, """["']([^"'\r\n]+)["']"""))
            Require(!removed.Contains(match.Groups[1].Value),"A script names a removed group or unit.");
    }

    internal MissionCopyEdits Review(InspectedMissionArchive archive, string sourcePath, CancellationToken token)
    {
        var hashes = Proof(archive);
        // A validated legacy receipt describes the previous copy, never its eligibility.
        hashes.Remove(MissionFileUpdateService.ReceiptPath);
        int? configChanges = null;
        bool unstamped=false;
        bool carryConfig=false;
        if (hashes.TryGetValue(Config.Name, out var hash) && hash != _hashes[Config.Name])
        {
            var local=archive.Captures[Config.Name];
            unstamped=_mergeWaypointFields && MatchesUnstamped(local);
            if (!unstamped)
            {
                var changed = EmbeddedChanges(local);
                carryConfig=_preserveWaypointConfig;
                if (!carryConfig) configChanges = changed;
            }
            hashes[Config.Name] = _hashes[Config.Name];
        }
        var resources = Parse(archive,MapFile,token);
        if (_legacyAlias && resources.GetValueOrDefault("ResKey_Action_62") is "SA_SETUP.lua"
            && resources.Values.Count(v=>v is "SA_SETUP.lua")>1)
        {
            CheckReferences(sourcePath,"ResKey_Action_62",token,_managedScripts);
            resources.Remove("ResKey_Action_62");
        }
        var extra = PlayerBindings(resources,archive,out var slots);
        Require(archive.Captures.ContainsKey("mission"),"Missing mission or resource map.");
        var mission = Table.Utf8.GetString(archive.Captures["mission"]);
        var doc = Table.Parse(mission,"mission",token);
        if (extra.Count!=0)
            extra.IntersectWith(doc.Table("trigrules").Tables.SelectMany(r=>r.Table("actions").Tables)
                .Where(a=>a.Text("predicate")=="a_do_script_file").Select(a=>a.Text("file")));
        // Extra archive members pass through unchanged. Only release-owned members are required.
        Require(_hashes.All(e => hashes.TryGetValue(e.Key,out var value)
                && (_managedScripts.Contains(e.Key) || value == e.Value || Sound(e.Key))),
            "Modified or missing script or mission resource.");
        foreach (var name in RenamedFiles.Values.Concat(NewFiles))
            Require(!archive.Members.Any(m=>m.Name.Equals(name,StringComparison.OrdinalIgnoreCase)),"Script filename conflict.");
        foreach (var previous in RenamedFiles.Keys)
        {
            CheckReferences(sourcePath,previous[Root.Length..],token,_managedScripts,
                extra.Select(k=>Root+resources.Text(k)).ToHashSet(StringComparer.Ordinal));
        }
        var mapping = MergeBindings(archive,resources,slots,doc,token,out var newKeys);
        foreach (var field in new[]{"pictureFileNameServer","pictureFileNameB","pictureFileNameR","pictureFileNameN"})
            if (doc.ContainsKey(field))
                foreach (string key in doc.Table(field).Values)
                    Require(Image(resources.Text(key)) && archive.Members.Any(m=>m.Name==Root+resources.Text(key)),
                        "Missing briefing image.");
        if (rule.Layout != null) CheckPlayer(doc,archive,token);
        HashSet<long> referencedZones=[];
        if (_removedZones.Count!=0 && extra.Count!=0)
        {
            using var zip=System.IO.Compression.ZipFile.OpenRead(sourcePath);
            foreach (var k in extra)
            {
                using var reader=new StreamReader(zip.GetEntry(Root+resources.Text(k))!.Open(),Encoding.UTF8);
                var script=reader.ReadToEnd();
                foreach (var (id,name) in _removedZones)
                    if (script.Contains(name,StringComparison.Ordinal) || Regex.IsMatch(script,@"\b"+id+@"\b"))
                        referencedZones.Add(id);
            }
        }
        // Validate each script schedule once per comparison tree. A timer alone is a
        // script review, independent of any aircraft or custom mission approval.
        Dictionary<string,long> delayed = new(StringComparer.Ordinal);
        AircraftChanges? recognized = null;
        Table? reviewed = null;
        if (_mergeWaypointFields)
        {
            var compare = Table.Parse(mission,"mission",token);
            reviewed = NormalizeScripts(BaseDocument(compare,extra,delayed),slots);
            try { recognized = TakeAircraft(compare,mission); }
            catch (InvalidDataException)
            {
                // Unsupported player edits go through the custom checks on the pristine
                // document below. Never write the partially normalized comparison tree.
            }
        }
        var roster=default(MissionLayout.AircraftRoster);
        MissionLayout.RosterPatch? rosterPatch=null;
        HashSet<string> removed=[];
        Table? original=null;
        Dictionary<long,Table> aligned=[];
        var waypoints=_waypoints;
        int waypointUpdates=0;
        bool customMission=false;
        if (reviewed is not null && (_replaced.Count==0 || unstamped || referencedZones.Count!=0 ||
            recognized is null || Fingerprint(reviewed)!=_before))
        {
            using var compressed = new MemoryStream(_compressedWaypointSource, writable:false);
            using var decompressor = new DeflateStream(compressed, CompressionMode.Decompress);
            using var waypointReader = new StreamReader(decompressor, Table.Utf8, detectEncodingFromByteOrderMarks:false);
            original=Table.Parse(waypointReader.ReadToEnd(),"mission",token);
            foreach (var field in new[]{"theatre","trig","trigrules"})
                Require(MissionLayout.Same(original[field],reviewed.GetValueOrDefault(field)), "Map or original triggers changed.");
            customMission = unstamped || referencedZones.Count>0 || recognized is null ||
                _replaced.Count!=0 || MissionLayout.ReviewedWaypointLayout(reviewed,_waypoints) != _waypointSourceLayout;
            removed = customMission
                ? MissionLayout.CheckCustomWaypointLayout(original,doc,CheckCustomAircraft,aligned)
                    .ToHashSet(StringComparer.Ordinal)
                : new HashSet<string>(StringComparer.Ordinal);
            if (aligned.Count!=0)
                waypoints=_waypoints.Select(w=>aligned.TryGetValue(w.GroupId,out var match)
                    ? w with { GroupId=match.Id("groupId"), Units=match.Table("units").Tables
                        .Select(u=>(u.Id("unitId"),u.Text("type"))).ToHashSet() } : w).ToArray();
            waypointUpdates = _replaced.Count==0 ? 0 :
                MissionLayout.MergeWaypointProperties(doc,mission,waypoints,token,reviewOnly:true).ChangedWaypoints;
            if (customMission && !unstamped && referencedZones.Count==0 && recognized is not null)
            {
                rosterPatch=new MissionLayout.RosterPatch();
                var target=_replaced.SingleOrDefault(op=>op.Path[0].Equals("coalition"))?.Block;
                roster=MissionLayout.ReviewAircraftRoster(original,reviewed,target,
                    target is null ? _waypointSourceLayout : _before,token,rosterPatch,
                    target is null || _formations.Count!=0);
            }
            if (roster.HasChanges || roster.Routes) customMission=false;
            if (removed.Count != 0)
            {
                using var zip=System.IO.Compression.ZipFile.OpenRead(sourcePath);
                foreach (var script in zip.Entries.Where(entry=>entry.Name.EndsWith(".lua",StringComparison.OrdinalIgnoreCase)
                    && entry.FullName!=Config.Name && !_managedScripts.Contains(entry.FullName)))
                {
                    token.ThrowIfCancellationRequested();
                    using var reader=new StreamReader(script.Open(),Encoding.Latin1);
                    CheckRemovedNames(reader.ReadToEnd(),removed);
                }
            }
        }
        if (original is not null && (_replaced.Count==0 || customMission))
        {
            List<Edit> layoutEdits=[];
            List<string> kept=[];
            HashSet<long> remapped=[];
            HashSet<long> retiredUnits=[];
            (int Added,int Changed,int Remapped) totals=default;
            if (_replaced.Count!=0)
            {
                string Block(string key) => _replaced.Single(op=>op.Path[0].Equals(key)).Block;
                var zones=MissionLayout.MergeZones(original,doc,mission,Block("triggers"),referencedZones,layoutEdits,kept,token);
                totals=MissionLayout.MergeGroups(original,doc,mission,Block("coalition"),layoutEdits,kept,remapped,token,aligned,retiredUnits);
                totals.Changed+=zones;
                layoutEdits.Sort((x,y)=>x.Start.CompareTo(y.Start));
                mission=MissionCopyEdits.Splice(mission,layoutEdits);
                var saved=Table.Parse(mission,"mission",token);
                var timers=new Dictionary<string,long>();
                var clean=NormalizeScripts(BaseDocument(saved,extra,timers),slots);
                foreach (var field in new[]{"trig","trigrules"})
                    Require(MissionLayout.Same(original.Table(field),clean.Table(field)),"Original trigger changed.");
                Require(timers.Count==delayed.Count && delayed.All(p=>timers.GetValueOrDefault(p.Key)==p.Value) &&
                    doc.Fingerprint()==saved.Fingerprint(),"Custom copy did not match the reviewed changes.");
                doc=saved;
            }
            var formations = MissionLayout.MergeFormations(doc,_formations);
            var delta = MissionLayout.MergeWaypointProperties(doc,mission,waypoints,token);
            var changes = formations.Concat(delta.Edits).OrderBy(edit => edit.Start).ThenBy(edit => edit.End)
                .Select(edit => new Edit(edit.Start,edit.End,edit.Text)).ToArray();
            var waypointPatch = new MissionCopyEdits(this,mapping,layoutEdits.Count==0 ? changes : layoutEdits.ToArray())
            {
                EmbeddedConfigChanges = configChanges,
                PreserveEmbeddedConfig = carryConfig,
                RestoreStamps = unstamped,
                ReleaseEdits = totals,
                WaypointUpdates = _replaced.Count!=0 ? waypointUpdates : delta.ChangedWaypoints,
                AfterLayout = layoutEdits.Count==0 ? [] : changes,
                RemappedIds = remapped,
                RetiredUnits = retiredUnits,
                Kept = kept,
                CustomMission = customMission,
                Roster = roster,
                RemovedNames = removed,
                CustomizedAircraft = !customMission && recognized!.Categories.Count > 0 ? recognized.Count : 0,
                CustomizedAI = !customMission && recognized!.Categories.Count > 0 ? recognized.AI : 0,
                AircraftSettings = customMission ? [] : roster.Routes
                    ? [..AircraftReviewLabels(recognized!), "Dynamic client waypoints and automatic options"]
                    : AircraftReviewLabels(recognized!),
                CustomScripts = extra.Select(k => delayed.TryGetValue(k,out var seconds)
                    ? ManagerLocalization.Translate("{0} — runs once after {1} s",resources.Text(k),seconds)
                    : resources.Text(k)).Order(StringComparer.Ordinal).ToArray()
            };
            if (waypointPatch.Changes.Length == 0) return WithScripts(waypointPatch,archive,slots,newKeys,token);
            var result = waypointPatch.Apply(archive.Captures["mission"]);
            Require(Table.Parse(Table.Utf8.GetString(result),"mission",token).Fingerprint() == doc.Fingerprint(),
                "Ground waypoint update changed unexpected mission data.");
            return WithScripts(waypointPatch with { ResultHash = FilePatchEnvelope.Digest(result) },archive,slots,newKeys,token);
        }
        var aircraft = recognized ?? TakeAircraft(doc,mission);
        if (reviewed is null)
            Require(Fingerprint(NormalizeScripts(BaseDocument(doc,extra,delayed),slots)) == _before,
                "Local groups, triggers or zones differ from the source.");
        CheckIds(doc,token);
        var edits = new List<Edit>();
        if (_formations.Count>0)
            edits.AddRange(MissionLayout.MergeFormations(doc,_formations).Select(e=>new Edit(e.Start,e.End,e.Text)));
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
            if (op.Path is ["coalition"] && rosterPatch is not null)
                block=rosterPatch.Apply(block,mission,token);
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
            PreserveEmbeddedConfig = carryConfig,
            Roster = roster,
            RemovedNames = removed,
            RetiredUnits = _retiredUnits,
            WaypointUpdates = _waypoints.Count,
            CustomizedAircraft = aircraft.Categories.Count > 0 ? aircraft.Count : 0,
            CustomizedAI = aircraft.Categories.Count > 0 ? aircraft.AI : 0,
            AircraftSettings = roster.Routes ? [..AircraftReviewLabels(aircraft),"Dynamic client waypoints and automatic options"]
                : AircraftReviewLabels(aircraft),
            CustomScripts = extra.Select(k => delayed.TryGetValue(k,out var seconds)
                ? ManagerLocalization.Translate("{0} — runs once after {1} s",resources.Text(k),seconds)
                : resources.Text(k)).Order(StringComparer.Ordinal).ToArray()
        };
        if (edits.Count > 0)
        {
            var result = patch.Apply(archive.Captures["mission"]);
            var updated = Table.Utf8.GetString(result);
            var finished = Table.Parse(updated,"mission",token);
            var saved = TakeAircraft(finished,updated,aircraft);
            Require(saved.Edits.Count == aircraft.Edits.Count
                && aircraft.Edits.All(x => saved.Edits.GetValueOrDefault(x.Key) == x.Value),
                "Aircraft settings mismatch.");
            var savedDelays = new Dictionary<string,long>(StringComparer.Ordinal);
            var cleanCopy=NormalizeScripts(BaseDocument(finished,extra,savedDelays),slots);
            if (rosterPatch is not null)
            {
                var target=_replaced.Single(op=>op.Path[0].Equals("coalition")).Block;
                var reference=new Table { ["coalition"]=Table.Parse("coalition="+target,"coalition",token) };
                Require(MissionLayout.ReviewAircraftRoster(reference,cleanCopy,null,_after,token,
                    ignoreFormations:_formations.Count!=0)==roster,"Aircraft additions or removals changed.");
            }
            Require((_formations.Count==0 || MissionLayout.Same(doc.GetValueOrDefault(MissionLayout.FormationKey),
                finished.GetValueOrDefault(MissionLayout.FormationKey))) && Fingerprint(cleanCopy) == _after &&
                savedDelays.Count==delayed.Count && delayed.All(p=>savedDelays.GetValueOrDefault(p.Key)==p.Value),
                "Updated mission did not match the target.");
            patch = patch with { ResultHash = FilePatchEnvelope.Digest(result) };
        }
        return WithScripts(patch,archive,slots,newKeys,token);
    }

    private static string[] AircraftReviewLabels(AircraftChanges changes) =>
        new[] { "Custom liveries","Onboard numbers","Weapon loadouts","Aircraft options",
            "Fuel","Countermeasures","Fuel and countermeasures","Datalink station numbers","Aircraft callsigns","IFF Mode 2" }
            .Where(changes.Categories.Contains).Concat(changes.Flags).ToArray();

    // Scan in bounded blocks, including references spanning two blocks.
    internal static void CheckReferences(string path,string previous,CancellationToken token,
        IReadOnlySet<string>? replacing = null,IReadOnlySet<string>? retainedScripts=null)
    {
        using var archive = System.IO.Compression.ZipFile.OpenRead(path);
        var name = Encoding.ASCII.GetBytes(previous.ToLowerInvariant());
        var buffer = new byte[65536 + name.Length];
        foreach (var member in archive.Entries)
        {
            if (member.FullName == MapFile || replacing?.Contains(member.FullName) == true) continue;
            if (retainedScripts!=null && member.FullName!="mission" && member.FullName!=Root+"dictionary"
                && !RuntimeSettings.SupportedConfigFileNames.Contains(member.Name)
                && !retainedScripts.Contains(member.FullName)) continue;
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
                Require(block.IndexOf(name) < 0,"Direct script filename reference.");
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
    internal int WaypointUpdates { get; init; }
    internal bool CustomMission { get; init; }
    internal bool PreserveEmbeddedConfig { get; init; }
    internal IReadOnlySet<string> RemovedNames { get; init; } = new HashSet<string>(StringComparer.Ordinal);
    internal IReadOnlySet<long> RetiredUnits { get; init; } = new HashSet<long>();
    internal int CustomizedAircraft { get; init; }
    internal int CustomizedAI { get; init; }
    internal IReadOnlyList<string> AircraftSettings { get; init; } = [];
    internal MissionLayout.AircraftRoster Roster { get; init; }
    internal bool RestoreStamps { get; init; }
    internal (int Added,int Changed,int Remapped) ReleaseEdits { get; init; }
    internal string CustomReview
    {
        get
        {
            if (!CustomMission) return "";
            var lines=new List<string> {
                ManagerLocalization.Translate("Custom mission detected"),
                ManagerLocalization.Translate("New groups · {0} · Other release edits · {1} · Reassigned IDs · {2}",
                    ReleaseEdits.Added,ReleaseEdits.Changed,ReleaseEdits.Remapped)
            };
            if (RestoreStamps) lines.Add(ManagerLocalization.Translate(
                "Missing Config stamps. The original settings match. The new copy restores the release stamps."));
            if (Kept.Count>0) lines.Add(ManagerLocalization.Translate("Kept local changes ({0}) · {1}",Kept.Count,
                string.Join(", ",Kept.Order(StringComparer.Ordinal).Take(6))+(Kept.Count>6 ? " …" : "")));
            lines.Add(ManagerLocalization.Translate("Foothold will apply available release changes while preserving your custom mission content. Compatibility cannot be guaranteed. Test the updated mission before using it on a live server."));
            return string.Join(Environment.NewLine,lines);
        }
    }
    internal IReadOnlyList<string> CustomScripts { get; init; } = [];
    internal MissionCopyPlan.Edit[] AfterLayout { get; init; } = [];
    internal MissionCopyPlan.Edit[] ScriptEdits { get; init; } = [];
    internal IReadOnlySet<long> RemappedIds { get; init; } = new HashSet<long>();
    internal IReadOnlyList<string> Kept { get; init; } = [];
    internal byte[] Apply(byte[] bytes)
    {
        var result=Splice(Table.Utf8.GetString(bytes),Changes);
        if (AfterLayout.Length!=0) result=Splice(result,AfterLayout);
        return Table.Utf8.GetBytes(ScriptEdits.Length==0 ? result : Splice(result,ScriptEdits));
    }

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
