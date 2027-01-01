using System.Text.Json;
using System.Text.Json.Serialization;

namespace FootholdConfigManager;

internal sealed record WeaponDetails(
    [property: JsonPropertyName("label")] string? Label,
    [property: JsonPropertyName("aliases")] string[]? Aliases,
    [property: JsonPropertyName("aircraft")] string[]? Aircraft);

internal sealed record ReleaseWeaponCatalog(
    [property: JsonPropertyName("schema")] int Schema,
    [property: JsonPropertyName("releaseTag")] string ReleaseTag,
    [property: JsonPropertyName("weaponIds")] string[] WeaponIds,
    [property: JsonPropertyName("metadata")] Dictionary<string, WeaponDetails>? Metadata = null,
    [property: JsonPropertyName("mounts")] Dictionary<string, Dictionary<string, string[]>>? Mounts = null,
    [property: JsonPropertyName("supplemental")] Dictionary<string, WeaponDetails>? Supplemental = null,
    [property: JsonPropertyName("modWeapons")] Dictionary<string, string[]>? ModWeapons = null)
{
    internal const string AssetName = "foothold-weapon-catalog.json";
    internal const string CacheName = "weapon-catalog-cache.json";
    internal const int MaximumBytes = 256 * 1024;

    internal static ReleaseWeaponCatalog Parse(ReadOnlyMemory<byte> bytes, string? expectedTag = null)
    {
        if (bytes.Length is <= 0 or > MaximumBytes)
            throw new InvalidDataException("The weapon catalog has an invalid size.");
        var catalog = JsonSerializer.Deserialize<ReleaseWeaponCatalog>(bytes.Span, new JsonSerializerOptions { MaxDepth = 4 });
        if (catalog is null || catalog.Schema != 1 || catalog.ReleaseTag is not { Length: > 1 and <= 32 } tag
            || tag[0] != 'v' || !Version.TryParse(tag[1..], out var version) || version.Build < 0
            || expectedTag is not null && tag != expectedTag
            || catalog.WeaponIds is not { Length: > 0 and <= 5000 }
            || !catalog.WeaponIds.All(IsWeaponId)
            || catalog.WeaponIds.Distinct(StringComparer.Ordinal).Count() != catalog.WeaponIds.Length)
            throw new InvalidDataException("The weapon catalog is invalid or belongs to a different release.");
        var ids = catalog.WeaponIds.ToHashSet(StringComparer.Ordinal);
        if (catalog.Metadata is { } rows)
            foreach (var (id, info) in rows)
                if (!ids.Contains(id) && !(IsWeaponId(id) && id.StartsWith("weapons.adapters.", StringComparison.Ordinal))
                    || !ValidDetails(info))
                    throw new InvalidDataException("Invalid weapon catalog metadata.");
        if (catalog.Supplemental is { } supplemental)
            foreach (var (id, info) in supplemental)
                if (!IsWeaponId(id) || ids.Contains(id) || catalog.Metadata?.ContainsKey(id) == true || !ValidDetails(info))
                    throw new InvalidDataException("Invalid supplemental store.");
        if (catalog.Mounts is not null)
            foreach (var (id, types) in catalog.Mounts)
                if (!id.StartsWith("weapons.adapters.", StringComparison.Ordinal) || types is null
                    || catalog.Metadata?.GetValueOrDefault(id)?.Aircraft is not { } aircraft
                    || types.Any(t => !IsWeaponId($"weapons.{t.Key}.item") || t.Key.Contains('.')
                        || !ValidList(t.Value) || t.Value.Except(aircraft, StringComparer.Ordinal).Any()))
                    throw new InvalidDataException("Invalid weapon catalog adapter links.");
        if (catalog.ModWeapons is { } groups)
        {
            var seen = new HashSet<string>(StringComparer.Ordinal);
            foreach (var (family, names) in groups)
            {
                if (family.Contains('.') || !IsWeaponId($"weapons.{family}.item") || names is null)
                    throw new InvalidDataException("Invalid mod weapon family.");
                foreach (var name in names)
                {
                    var id = $"weapons.{family}.{name}";
                    if (!IsWeaponId(id) || !seen.Add(id) || seen.Count > 5000 ||
                        !(ids.Contains(id) || catalog.Metadata?.ContainsKey(id) == true || catalog.Supplemental?.ContainsKey(id) == true))
                        throw new InvalidDataException("Invalid mod weapon ID.");
                }
            }
        }
        return catalog;

        static bool ValidDetails(WeaponDetails? info) => info is not null &&
            (info.Label is null || ValidText(info.Label)) && (info.Aliases is null || ValidList(info.Aliases)) &&
            (info.Aircraft is null || ValidList(info.Aircraft));
        static bool ValidText(string s) => !string.IsNullOrWhiteSpace(s) && s.Length <= 320 && !s.Any(char.IsControl);
        static bool ValidList(string[] list) => list is { Length: <= 256 } && list.All(ValidText);
    }

    // Both the Publisher and the offline picker build from the same two tab-separated resources.
    internal static ReleaseWeaponCatalog WithSearchData(ReleaseWeaponCatalog? release, SortedSet<string>? mods = null)
    {
        static IEnumerable<string[]> Rows(string resource)
        {
            using var stream = typeof(ReleaseWeaponCatalog).Assembly.GetManifestResourceStream("FootholdConfigManager." + resource)
                ?? throw new InvalidOperationException($"Missing catalog resource {resource}.");
            using var reader = new StreamReader(stream);
            while (reader.ReadLine() is { } line)
                if (!string.IsNullOrWhiteSpace(line)) yield return line.Split('\t', StringSplitOptions.TrimEntries);
        }

        var aircraft = Rows("WarehouseWeaponAircraft").ToDictionary(r => r[0], StringComparer.Ordinal);
        var allowed = release?.WeaponIds.ToHashSet(StringComparer.Ordinal);
        var metadata = new Dictionary<string, WeaponDetails>(StringComparer.Ordinal);
        var mounts = new Dictionary<string, Dictionary<string, string[]>>(StringComparer.Ordinal);
        // Keep optional stock searchable without changing the release's base inventory.
        var supplemental = new Dictionary<string, WeaponDetails>(StringComparer.Ordinal);
        bool optional = false;
        foreach (var row in Rows("WarehouseWeaponIds"))
        {
            var id = row[0];
            if (id == "# Supplemental") { optional = true; continue; }
            if (id is "weapons.adapters." or "weapons.containers." || metadata.ContainsKey(id)) continue;
            var outside = allowed is not null && !allowed.Contains(id);
            bool supplement = outside && !id.StartsWith("weapons.adapters.", StringComparison.Ordinal);
            if (supplement && !optional && mods?.Contains(id) != true) continue;
            string[]? names = null;
            if (aircraft.TryGetValue(id, out var links))
            {
                // Adapter cells append only the store families actually carried by this aircraft.
                var cells = links.Skip(1).Select(value => value.Split('|')).ToArray();
                names = cells.Select(cell => cell[0]).ToArray();
                var families = cells.SelectMany(cell => cell.Skip(1), (cell, family) => (family, name: cell[0]))
                    .GroupBy(pair => pair.family).ToDictionary(g => g.Key, g => g.Select(pair => pair.name).ToArray());
                if (families.Count > 0) mounts.Add(id, families);
            }
            if (release is null || optional || row.Length > 1 || names is not null)
                (supplement ? supplemental : metadata).Add(id, new WeaponDetails(row.ElementAtOrDefault(1), row.Length > 2 ? row[2..] : null, names));
        }
        // A mod-only store can be new to the search resources. Offer it without changing stock membership.
        if (mods is not null)
            foreach (var id in mods)
                if (allowed?.Contains(id) != true && !metadata.ContainsKey(id))
                    supplemental.TryAdd(id, new(null, null, null));

        // Share the repeated "weapons.<family>." prefix to stay within the catalog size limit.
        var groups = mods?.Select(id => id.Split('.', 3)).GroupBy(parts => parts[1], parts => parts[2])
            .ToDictionary(g => g.Key, g => g.ToArray(), StringComparer.Ordinal);
        return new(1, release?.ReleaseTag ?? "", release?.WeaponIds ?? metadata.Keys.ToArray(), metadata, mounts, supplemental, groups);
    }

    internal static bool IsWeaponId(string? id)
    {
        if (id is not { Length: > 10 and <= 250 } || id != id.Trim() ||
            !id.StartsWith("weapons.", StringComparison.Ordinal) || id.Any(char.IsControl)) return false;
        var categoryEnd = id.IndexOf('.', 8);
        return categoryEnd > 8 && categoryEnd < id.Length - 1 &&
            id.AsSpan(8, categoryEnd - 8).IndexOfAnyExceptInRange('a', 'z') < 0;
    }
}
