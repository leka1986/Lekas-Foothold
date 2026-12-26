using System.IO.Compression;
using System.Text.Json;
using System.Text.RegularExpressions;

namespace FootholdConfigManager;

// The Publisher pins both ZIPs and both inner MIZs. Never take a URL from a manifest.
internal sealed class MissionCopyCatalog
{
    internal const string AssetName = "foothold-mission-updates.json";
    internal const string LayoutAssetName = "foothold-mission-updates-v2.json";
    internal const string Root = "l10n/DEFAULT/", MapFile = Root + "mapResource", Moose = "Moose_Foothold.lua";
    internal sealed record Package(string Tag, string Name, long Size, string Digest, string MissionDigest);
    internal sealed record Transition(string Family, string Map, Package Source, Package Target, int Planes, int Vehicles,
        int Zones, string MooseKey, Dictionary<string,string> Scripts)
    {
        internal LayoutDetails? Layout { get; init; }
    }
    internal sealed record LayoutDetails(int Moved, Dictionary<string,string> Keys);
    private readonly Dictionary<MissionVersionStamp, Transition> _rules = new();
    private readonly Dictionary<Transition, MissionCopyPlan> _plans = new();
    private readonly Dictionary<Package, MissionWarehouseService.ReleaseWarehouse> _warehouses = new();
    private readonly Dictionary<string, byte[]> _scripts = new(StringComparer.Ordinal);
    internal bool HasLayouts { get; }
    internal long RetainedBytes { get; private set; }
    private readonly MissionDownloadService _transport;
    private readonly PreparedMissionDownload _stage;
    private readonly MissionPackageLimits _limits;

    internal static void Require(bool ok, string reason)
    {
        if (!ok) throw new InvalidDataException(reason);
    }
    private static void Fields(JsonElement item, params string[] names)
    {
        var remaining = names.ToHashSet(StringComparer.Ordinal);
        foreach (var field in item.EnumerateObject())
            Require(remaining.Remove(field.Name), "Unknown or duplicate mission update field.");
        Require(remaining.Count == 0, "Incomplete mission update manifest.");
    }
    private static string Text(JsonElement item, string key) =>
        item.GetProperty(key).GetString() ?? throw new InvalidDataException("Missing mission update value.");

    private static Package Archive(JsonElement item)
    {
        Fields(item, "tag", "name", "size", "sha256", "miz");
        var p = new Package(Text(item,"tag"), Text(item,"name"), item.GetProperty("size").GetInt64(),
            Text(item,"sha256"), Text(item,"miz"));
        Require(Regex.IsMatch(p.Tag, @"\Av[0-9]+(?:\.[0-9]+){2,3}\z") && p.Tag.Length <= 24
            && Version.TryParse(p.Tag[1..], out _) && p.Size is > 0 and <= 512L * 1024 * 1024
            && Regex.IsMatch(p.Name, @"\A[A-Za-z0-9_.-]{1,250}\.zip\z") && p.Name.Contains("Foothold", StringComparison.OrdinalIgnoreCase)
            && Regex.IsMatch(p.Digest, @"\A[0-9a-f]{64}\z") && Regex.IsMatch(p.MissionDigest, @"\A[0-9a-f]{64}\z"),
            "Invalid mission ZIP identity.");
        return p;
    }
    internal MissionCopyCatalog(byte[] bytes, FootholdReleaseInfo release, MissionDownloadService transport,
        PreparedMissionDownload stage, MissionPackageLimits limits)
    {
        _transport = transport; _stage = stage; _limits = limits;
        try
        {
            using var doc = JsonDocument.Parse(bytes, new() { MaxDepth = 12 });
            var root = doc.RootElement;
            Fields(root, "schema", "release", "transitions");
            var rows = root.GetProperty("transitions");
            var schema = release.MissionUpdatesAsset?.Name == LayoutAssetName ? 2 : 1;
            Require(root.GetProperty("schema").GetInt32() == schema && Text(root, "release") == release.Tag
                && rows.GetArrayLength() is > 0 and <= 512, "Wrong mission update release or schema.");
            foreach (var row in rows.EnumerateArray())
            {
                Fields(row,"family","map","source","target","change");
                var src = Archive(row.GetProperty("source"));
                var dst = Archive(row.GetProperty("target"));
                var map = Text(row,"map");
                var family = Text(row,"family");
                var asset = release.Assets.SingleOrDefault(a => a.Name == dst.Name);
                Require(dst.Tag == release.Tag && Version.Parse(src.Tag[1..]) < Version.Parse(dst.Tag[1..])
                    && asset is not null && GitHubUpdateChecker.IsValidReleaseAsset(asset, release.Tag)
                    && asset.Size == dst.Size && asset.Sha256 == dst.Digest && map.Length is > 0 and <= 80
                    && Regex.IsMatch(family, @"\A[A-Za-z0-9_-]{1,100}\z"), "Mission update does not match the release assets.");
                var change = row.GetProperty("change");
                LayoutDetails? layout = null;
                if (schema == 2 && change.TryGetProperty("layout",out var details))
                {
                    Fields(change,"planes","vehicles","zones","moose","scripts","layout");
                    Fields(details,"moved","keys");
                    var moved = details.GetProperty("moved").GetInt32();
                    var keys = details.GetProperty("keys").EnumerateObject()
                        .ToDictionary(e=>e.Name,e=>e.Value.GetString() ?? "",StringComparer.Ordinal);
                    Require(moved is >= 0 and <= 65536 && keys.Count <= 256,"Invalid layout operation count.");
                    layout = new(moved,keys);
                    HasLayouts = true;
                }
                else Fields(change, "planes","vehicles","zones","moose","scripts");
                var scripts = new Dictionary<string,string>(StringComparer.Ordinal);
                var names = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
                foreach (var e in change.GetProperty("scripts").EnumerateObject())
                {
                    var path = e.Value.GetString() ?? "";
                    MissionScriptReferenceFacts.SafePath(path);
                    Require(Regex.IsMatch(e.Name, @"\AResKey_Action_[0-9]+\z") && path.EndsWith(".lua",StringComparison.Ordinal)
                        && !path.Contains('/') && names.Add(path) && scripts.TryAdd(e.Name, path), "Invalid script bindings.");
                }
                var key = Text(change,"moose");
                Require(scripts.Count is > 0 and <= 256 && scripts.Values.Count(n => RuntimeSettings.SupportedConfigFileNames.Contains(n)) == 1
                    && (key == "" || Regex.IsMatch(scripts.GetValueOrDefault(key,""), @"\AMoose_[0-9]{4}-[0-9]{2}-[0-9]{2}\.lua\z")),
                    "Invalid mission Config or MOOSE binding.");
                int Count(string name)
                {
                    var n = change.GetProperty(name).GetInt32();
                    Require(n is >= 0 and <= 4096, "Invalid operation count.");
                    return n;
                }
                var rule = new Transition(family,map,src,dst,Count("planes"),Count("vehicles"),Count("zones"),key,scripts) { Layout = layout };
                Require(_rules.TryAdd(new(MissionVersionStamp.NormalizeVersion(src.Tag),map),rule), "Ambiguous mission update.");
            }
        }
        catch (Exception ex) when (ex is JsonException or InvalidOperationException or FormatException or OverflowException or ArgumentException)
        { throw new InvalidDataException("Invalid mission update manifest.",ex); }
    }

    internal Transition? Find(MissionVersionStamp stamp) => _rules.GetValueOrDefault(stamp);
    internal MissionWarehouseService.ReleaseWarehouse? Warehouse(Transition rule) => _warehouses.GetValueOrDefault(rule.Target);

    // Narrow the candidates only. The plan must still prove an exact Config body.
    internal MissionVersionStamp? UnstampedCandidate(string path,IReadOnlySet<string> members)
    {
        var name=Path.GetFileNameWithoutExtension(path);
        var matches=_rules.Where(entry=>entry.Value.Layout is not null &&
            Regex.IsMatch(name,@"(?<![\d.])"+Regex.Escape(entry.Key.Version)+@"(?![\d.])") &&
            entry.Value.Scripts.Values.All(script=>members.Contains(Root+script))).Take(2).ToArray();
        return matches.Length==1 ? matches[0].Key : null;
    }

    // Called on the inventory worker only, once per encountered transition.
    internal MissionCopyPlan Prepare(Transition rule, CancellationToken token)
    {
        if (_plans.TryGetValue(rule,out var plan)) return plan;
        using var scratch = new PreparedMissionDownload(Path.Combine(_stage.StageDirectory,Guid.NewGuid().ToString("N")), _limits);
        Directory.CreateDirectory(scratch.StageDirectory);
        var source = Read(rule.Source, false);
        var target = Read(rule.Target, true);
        plan = MissionCopyPlan.Create(rule, source, target, token);
        var unique = plan.Defaults.Values.Where(b => !_scripts.ContainsKey(b.Sha256)).DistinctBy(b => b.Sha256).ToArray();
        var length = unique.Sum(b => b.Length) + plan.LayoutBytes;
        // Keep one verified MIZ per target on disk. Only open its warehouses on demand.
        if (!_warehouses.ContainsKey(rule.Target) && target.Length <= _limits.StagedBytes - _stage.StagedBytes &&
            target.Members.SingleOrDefault(m => m.Name == "warehouses") is { Length: > 0 } member)
        {
            var path = Path.Combine(_stage.StageDirectory, Guid.NewGuid().ToString("N") + ".miz");
            File.Move(Path.Combine(scratch.StageDirectory, "target"), path);
            _stage.ReserveStagedBytes(target.Length);
            _warehouses.Add(rule.Target, new(path, member));
        }
        _stage.ReserveCapturedBytes(length);
        RetainedBytes += length;
        foreach (var blob in unique) _scripts.Add(blob.Sha256, target.Captures[blob.Name]);
        _plans.Add(rule,plan);
        return plan;

        InspectedMissionArchive Read(Package package, bool incoming)
        {
            var uri = new Uri($"https://github.com/leka1986/Lekas-Foothold/releases/download/{package.Tag}/{package.Name}");
            string path = Path.Combine(scratch.StageDirectory, incoming ? "target" : "source");
            scratch.ReserveStagedBytes(package.Size);
            _transport.DownloadAsync(uri,package.Size,package.Digest,path+".zip",token).GetAwaiter().GetResult();
            using var zip = ZipFile.OpenRead(path+".zip");
            _transport.CheckNames(zip);
            var candidates = zip.Entries.Where(e => e.FullName.EndsWith(".miz",StringComparison.OrdinalIgnoreCase)).ToArray();
            Require(candidates.Length == 1, "Expected one mission in the release ZIP.");
            var entry = candidates[0];
            scratch.ReserveStagedBytes(entry.Length);
            using (var input = entry.Open())
            using (var output = new FileStream(path,FileMode.CreateNew,FileAccess.Write,FileShare.None))
                MissionDownloadService.CopyBounded(input,output,entry.Length,_limits.MizBytes,entry.Crc32,token);
            var archive = _transport.InspectArchive(path,scratch,n => n is "mission" or MapFile ||
                n.StartsWith(Root,StringComparison.Ordinal) && (incoming && n.EndsWith(".lua",StringComparison.Ordinal)
                || RuntimeSettings.SupportedConfigFileNames.Contains(n[Root.Length..])),true,token);
            Require(archive.Sha256.Equals(package.MissionDigest,StringComparison.OrdinalIgnoreCase), "Release mission hash differs.");
            if (rule.MooseKey.Length > 0) MissionCopyPlan.CheckReferences(path,rule.Scripts[rule.MooseKey],token);
            return archive;
        }
    }

    internal IEnumerable<KeyValuePair<string,byte[]>> Configs => _plans.Values
        .Select(p => p.Config).DistinctBy(m => m.Sha256).Select(m => KeyValuePair.Create("mission:"+m.Sha256,_scripts[m.Sha256]));

    internal byte[] Script(MissionArchiveMember member)
    {
        var data = _scripts[member.Sha256];
        Require(data.LongLength == member.Length && FilePatchEnvelope.Digest(data).Equals(member.Sha256,StringComparison.OrdinalIgnoreCase), "Prepared script changed.");
        return data;
    }
}
