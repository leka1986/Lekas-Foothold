using System.Text;
using System.Text.RegularExpressions;
using static FootholdConfigManager.MissionCopyCatalog;
using Table = FootholdConfigManager.MissionCopyTable;

namespace FootholdConfigManager;

internal sealed class MissionCopyPlan(Transition rule)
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
        plan.CheckMap(Parse(target,MapFile,token),true,false);
        var right = target.Members.ToDictionary(m => m.Name,StringComparer.Ordinal);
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
        var theatre = a.Text("theatre");
        plan.Target = new(rule.Family,theatre,rule.Source.MissionDigest,rule.Target.Tag[1..],rule.Target.MissionDigest,
            "","",replacements,[]);
        Require(MissionWarehouseService.GetMapVariant(plan.Target) == rule.Map,"Unexpected mission theatre.");
        plan._statics = a.StaticKeys();
        plan._before = a.Protected(plan._statics);
        plan._after = b.Protected(plan._statics);
        plan.Compare(a,b,Table.Utf8.GetString(target.Captures["mission"]),token);
        plan.CheckIds(a,token);
        return plan;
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

    internal MissionCopyEdits Review(InspectedMissionArchive archive, string sourcePath, CancellationToken token)
    {
        var hashes = Proof(archive);
        foreach (var name in hashes.Keys.Except(_hashes.Keys).ToArray())
            if (Cartridge.IsMatch(name) || name.Equals("DTC/",StringComparison.OrdinalIgnoreCase)
                && archive.Members.Any(m => m.Name == name && m.Length == 0)) hashes.Remove(name);
        Require(hashes.Count == _hashes.Count && _hashes.All(e => hashes.GetValueOrDefault(e.Key) == e.Value),
            "Modified or missing script or mission resource.");
        var resources = Parse(archive,MapFile,token);
        CheckMap(resources,false,true);
        byte[]? mapping = null;
        if (Previous is { } previous)
        {
            var raw = Table.Utf8.GetString(archive.Captures[MapFile]);
            var at = raw.IndexOf(previous,StringComparison.Ordinal);
            Require(at >= 0 && at == raw.LastIndexOf(previous,StringComparison.Ordinal) &&
                !archive.Members.Any(m => m.Name.Equals(Root+Moose,StringComparison.OrdinalIgnoreCase)),"MOOSE filename conflict.");
            var changed = raw.Replace(previous,Moose,StringComparison.Ordinal);
            CheckMap(Table.Parse(changed,"mapResource",token),true,true);
            mapping = Table.Utf8.GetBytes(changed);
            CheckReferences(sourcePath,previous,token);
        }
        var doc = Parse(archive,"mission",token);
        Require(doc.Protected(_statics) == _before,"Local groups, triggers or zones differ from the source.");
        CheckIds(doc,token);
        var edits = new List<Edit>();
        foreach (var op in _replaced)
        {
            var local = doc.At(op.Path);
            edits.Add(new(local.Start,local.End,op.Block));
        }
        foreach (var op in _added)
        {
            var parent = doc.At(op.Path.SkipLast(1));
            Require(!parent.ContainsKey(op.Path[^1]),"Aircraft slot already taken.");
            edits.Add(new(parent.End-1,parent.End-1,"\n["+op.Path[^1]+"] = "+op.Block+",\n"));
        }
        var patch = new MissionCopyEdits(this,mapping,edits.OrderBy(e=>e.Start).ToArray());
        if (edits.Count > 0)
        {
            var result = patch.Apply(archive.Captures["mission"]);
            Require(Table.Parse(Table.Utf8.GetString(result),"mission",token).Protected(_statics) == _after,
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
    internal byte[] Apply(byte[] bytes)
    {
        var text = Table.Utf8.GetString(bytes);
        var output = new StringBuilder(text.Length);
        int start = 0;
        foreach (var edit in Changes)
        {
            Require(start <= edit.Start && edit.End <= text.Length,"Overlapping mission edits.");
            output.Append(text,start,edit.Start-start).Append(edit.Block);
            start = edit.End;
        }
        output.Append(text,start,text.Length-start);
        return Table.Utf8.GetBytes(output.ToString());
    }
}
