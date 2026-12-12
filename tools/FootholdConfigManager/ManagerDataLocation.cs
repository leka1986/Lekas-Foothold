using System.Runtime.InteropServices;
using System.Security.Cryptography;
using System.Text.Json.Nodes;

namespace FootholdConfigManager;

internal static class ManagerDataLocation
{
    internal const string FolderName = "Foothold Config Manager";
    internal const string OverrideKey = "FootholdManager3.DataDirectory";
    internal enum DestinationKind { Empty, ManagerData, OtherFiles }
    internal sealed record Change(string Destination, bool UseWindowsDefault, bool UseExistingData, bool Restart);

    private const string LeaseFile = ".manager.lock";
    private const string SettingsFile = "settings.json";
    private static string LocatorPath => Path.Combine(
        Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), FolderName, "data-folder.txt");
    internal static string DefaultDirectory => Path.Combine(WindowsSavedGames.Directory, FolderName);
    internal static string LegacyDirectory => Path.Combine(WindowsSavedGames.LegacyDirectory, FolderName);
    internal static string? SelectedDirectory { get; private set; }
    internal static bool IsManaged => !ExperimentBootstrap.IsIsolated && AppContext.GetData(OverrideKey) is null;

    internal static bool IsFolderError(Exception error) =>
        error is IOException or UnauthorizedAccessException or ArgumentException or NotSupportedException
            or System.Text.Json.JsonException or System.Security.SecurityException;

    internal static void ReadSelection() => SelectedDirectory = ReadSelection(LocatorPath);

    internal static string? ReadSelection(string locator)
    {
        try { return Normalize(File.ReadAllText(locator)); }
        catch (FileNotFoundException) { return null; }
        catch (DirectoryNotFoundException) { return null; }
    }

    internal static string Normalize(string path)
    {
        path = path.Trim();
        if (!Path.IsPathFullyQualified(path) || path.StartsWith(@"\\?\", StringComparison.Ordinal) ||
            path.StartsWith(@"\\.\", StringComparison.Ordinal))
            throw new ArgumentException(ManagerLocalization.Translate("Choose a full folder path, such as {0} or {1}.", @"D:\Foothold", @"\\server\share"));

        var full = Path.TrimEndingDirectorySeparator(Path.GetFullPath(path));
        if (Path.GetPathRoot(full) is { Length: 3 } root && !full.StartsWith(@"\\", StringComparison.Ordinal))
        {
            // A mapped drive may be absent in a later Windows sign-in session.
            var remote = new char[1024];
            var count = remote.Length;
            if (WNetGetConnection(root[..2], remote, ref count) == 0 && Array.IndexOf(remote, '\0') is > 0 and var end)
                full = Path.TrimEndingDirectorySeparator(
                    Path.Combine(new string(remote, 0, end), full[3..]));
        }
        return full;
    }

    internal static string DestinationFor(string selected)
    {
        var folder = Normalize(selected);
        return Path.GetFileName(folder).Equals(FolderName, StringComparison.OrdinalIgnoreCase) || HasManagerData(folder)
            ? folder
            : Path.Combine(folder, FolderName);
    }

    internal static DestinationKind Inspect(string folder)
    {
        if (!Directory.Exists(folder))
        {
            if (File.Exists(folder)) return DestinationKind.OtherFiles;
            if (Path.GetPathRoot(folder) is not { } root || !Directory.Exists(root))
                throw new IOException(ManagerLocalization.Translate("The destination drive or network share is unavailable."));
            return DestinationKind.Empty;
        }
        if (HasManagerData(folder)) return DestinationKind.ManagerData;
        return HasOtherEntries(folder) ? DestinationKind.OtherFiles : DestinationKind.Empty;
    }

    internal static bool HasManagerData(string folder) => File.Exists(Path.Combine(folder, SettingsFile));

    internal static FileStream AcquireLease(string folder, bool create = true)
    {
        if (create) Directory.CreateDirectory(folder);
        return new FileStream(Path.Combine(folder, LeaseFile), FileMode.OpenOrCreate, FileAccess.ReadWrite, FileShare.None);
    }

    internal static FileStream AcquireStartupLease(out RuntimeSettings? settings)
    {
        settings = null;
        var folder = RuntimeSettings.SettingsDirectory;
        var lease = AcquireLease(folder, create: SelectedDirectory is null);
        try
        {
            if (SelectedDirectory is not null)
            {
                var verifiedSettings = ValidateExistingData(folder);
                VerifyWritable(folder);
                settings = verifiedSettings;
            }
            return lease;
        }
        catch
        {
            lease.Dispose();
            throw;
        }
    }

    internal static void ApplyChange(string source, Change change, string? locator = null)
    {
        source = Normalize(source);
        var destination = Normalize(change.Destination);
        locator ??= LocatorPath;
        if (PathsEqual(source, destination))
        {
            if (!change.UseWindowsDefault) throw new IOException(ManagerLocalization.Translate("The Manager is already using this folder."));
        }
        else if (change.UseExistingData)
        {
            if (IsUnder(source, destination) || IsUnder(destination, source))
                throw new IOException(ManagerLocalization.Translate("The current and new Manager data folders must be separate."));
            ValidateDestination(destination, locator);
            using var lease = AcquireLease(destination, create: false);
            ValidateExistingData(destination);
            VerifyWritable(destination);
            Remember();
            return;
        }
        else
        {
            CopyData(source, destination, locator);
        }
        Remember();

        void Remember()
        {
            if (change.UseWindowsDefault)
                ClearSelection(locator);
            else
                AtomicFile.WriteUtf8Text(locator, destination);
        }
    }

    internal static void SelectExisting(string destination, bool useDefault)
    {
        ValidateDestination(destination, LocatorPath);
        using var lease = AcquireLease(destination, create: false);
        ValidateExistingData(destination);
        VerifyWritable(destination);
        if (useDefault) ClearSelection(LocatorPath);
        else AtomicFile.WriteUtf8Text(LocatorPath, destination);
        SelectedDirectory = useDefault ? null : destination;
    }

    internal static RuntimeSettings ValidateExistingData(string folder) =>
        RuntimeSettings.ReadFrom(Path.Combine(folder, SettingsFile));

    internal static string? ReadLanguageForStartup(string folder)
    {
        try
        {
            var settings = JsonNode.Parse(File.ReadAllText(Path.Combine(folder, SettingsFile)));
            return settings is JsonObject root && root[nameof(RuntimeSettings.UiLanguage)] is JsonValue value &&
                value.TryGetValue<string>(out var language) ? language : null;
        }
        catch (Exception error) when (IsFolderError(error)) { return null; }
    }

    private static void ClearSelection(string locator)
    {
        try { File.Delete(locator); }
        catch (DirectoryNotFoundException) { }
    }

    private static void ValidateDestination(string destination, string locator)
    {
        if (Path.GetPathRoot(destination) is { } root &&
            PathsEqual(Path.TrimEndingDirectorySeparator(root), destination))
            throw new IOException(ManagerLocalization.Translate("Choose a folder inside the drive or network share."));
        if (PathsEqual(Path.GetDirectoryName(locator)!, destination) || IsUnder(destination, locator))
            throw new IOException(ManagerLocalization.Translate("Choose a folder outside the Manager's startup settings folder."));
        RejectLinks(destination);
    }

    private static bool HasOtherEntries(string folder) => Directory.EnumerateFileSystemEntries(folder).Any(path =>
        !Path.GetFileName(path).Equals(LeaseFile, StringComparison.OrdinalIgnoreCase));

    private static void CopyData(string source, string destination, string locator)
    {
        var physicalSource = ResolveSourceDirectory(new DirectoryInfo(source));
        if (PathsEqual(physicalSource, destination) || IsUnder(physicalSource, destination) ||
            IsUnder(destination, physicalSource) || IsUnder(source, destination) || IsUnder(destination, source))
            throw new IOException(ManagerLocalization.Translate("The current and new Manager data folders must be separate."));
        ValidateDestination(destination, locator);
        if (Inspect(destination) != DestinationKind.Empty)
            throw new IOException(ManagerLocalization.Translate("The destination contains files. Choose an empty folder or use existing Manager data."));

        var parent = Path.GetDirectoryName(destination)
            ?? throw new IOException(ManagerLocalization.Translate("Choose a folder inside the drive or network share."));
        Directory.CreateDirectory(parent);
        var stage = Path.Combine(parent, ".foothold-copy-" + Guid.NewGuid().ToString("N"));
        try
        {
            Directory.CreateDirectory(stage);
            VerifyWritable(stage);
            CopyTree(physicalSource, stage, root: true);
            RebaseCopiedPaths(stage, source, physicalSource, destination);
            ValidateExistingData(stage);
            if (Directory.Exists(destination))
                CommitToEmptyFolder(stage, destination);
            else
                Directory.Move(stage, destination);
        }
        finally
        {
            if (Directory.Exists(stage))
            {
                try { Directory.Delete(stage, recursive: true); }
                catch (IOException) { }
                catch (UnauthorizedAccessException) { }
            }
        }
    }

    private static void CommitToEmptyFolder(string stage, string destination)
    {
        using var lease = AcquireLease(destination, create: false);
        if (HasOtherEntries(destination))
            throw new IOException(ManagerLocalization.Translate("The destination is no longer empty."));
        VerifyWritable(destination);
        var moved = new List<(string Source, string Destination, bool Directory)>();
        try
        {
            // A disconnected share must never advertise a partial copy as an existing Manager folder.
            foreach (var entry in new DirectoryInfo(stage).EnumerateFileSystemInfos()
                         .OrderBy(entry => entry.Name.Equals(SettingsFile, StringComparison.OrdinalIgnoreCase)))
            {
                var target = Path.Combine(destination, entry.Name);
                if (entry is DirectoryInfo) Directory.Move(entry.FullName, target);
                else File.Move(entry.FullName, target);
                moved.Add((entry.FullName, target, entry is DirectoryInfo));
            }
        }
        catch
        {
            foreach (var entry in moved)
            {
                if (entry.Directory) Directory.Move(entry.Destination, entry.Source);
                else File.Move(entry.Destination, entry.Source);
            }
            throw;
        }
    }

    private static void CopyTree(string source, string destination, bool root)
    {
        foreach (var entry in new DirectoryInfo(source).EnumerateFileSystemInfos())
        {
            if (root && entry.Name.Equals(LeaseFile, StringComparison.OrdinalIgnoreCase)) continue;
            if ((entry.Attributes & FileAttributes.ReparsePoint) != 0)
                throw new IOException(ManagerLocalization.Translate("The Manager data folder contains a linked item: {0}", entry.FullName));
            var target = Path.Combine(destination, entry.Name);
            if (entry is DirectoryInfo)
            {
                Directory.CreateDirectory(target);
                CopyTree(entry.FullName, target, root: false);
            }
            else
            {
                using var input = new FileStream(entry.FullName, FileMode.Open, FileAccess.Read, FileShare.Read);
                using (var output = new FileStream(target, FileMode.CreateNew, FileAccess.Write, FileShare.None))
                    input.CopyTo(output);
                input.Position = 0;
                using var copy = File.OpenRead(target);
                if (!SHA256.HashData(input).AsSpan().SequenceEqual(SHA256.HashData(copy)))
                    throw new IOException(ManagerLocalization.Translate("Could not verify the copied file: {0}", entry.Name));
            }
        }
    }

    private static void VerifyWritable(string folder)
    {
        var probe = Path.Combine(folder, ".foothold-write-" + Guid.NewGuid().ToString("N"));
        try
        {
            AtomicFile.WriteUtf8Text(probe, "test");
            AtomicFile.WriteUtf8Text(probe, "verified");
            if (File.ReadAllText(probe) != "verified") throw new IOException(ManagerLocalization.Translate("The folder failed its write check."));
        }
        finally { File.Delete(probe); }
    }

    private static void RejectLinks(string folder)
    {
        for (var path = new DirectoryInfo(folder); path is not null; path = path.Parent)
            if (path.Exists && (path.Attributes & FileAttributes.ReparsePoint) != 0)
                throw new IOException(ManagerLocalization.Translate("Choose the actual folder instead of a linked path: {0}", path.FullName));
    }

    private static string ResolveSourceDirectory(DirectoryInfo directory)
    {
        var actualParent = directory.Parent is { } parent ? ResolveSourceDirectory(parent) : null;
        var realPath = actualParent is null ? directory.FullName : Path.Combine(actualParent, directory.Name);
        var info = new DirectoryInfo(realPath);
        if (!info.Exists) throw new DirectoryNotFoundException(ManagerLocalization.Translate("The current Manager data folder is unavailable."));
        return (info.Attributes & FileAttributes.ReparsePoint) != 0
            ? info.ResolveLinkTarget(returnFinalTarget: true)?.FullName ?? realPath
            : realPath;
    }

    private static bool IsUnder(string root, string path)
    {
        var prefix = Path.EndsInDirectorySeparator(root) ? root : root + Path.DirectorySeparatorChar;
        return path.StartsWith(prefix, StringComparison.OrdinalIgnoreCase);
    }

    private static bool PathsEqual(string left, string right) => left.Equals(right, StringComparison.OrdinalIgnoreCase);

    private static void RebaseCopiedPaths(string stage, string source, string physicalSource, string destination)
    {
        string? Rebase(string? value)
        {
            if (value is null || !Path.IsPathFullyQualified(value)) return value;
            var full = Path.TrimEndingDirectorySeparator(Path.GetFullPath(value));
            if (PathsEqual(source, full) || PathsEqual(physicalSource, full)) return destination;
            var root = IsUnder(source, full) ? source : physicalSource;
            if (!IsUnder(root, full)) return value;
            var relative = Path.GetRelativePath(root, full);
            var copy = Path.Combine(stage, relative);
            return File.Exists(copy) || Directory.Exists(copy) ? Path.Combine(destination, relative) : value;
        }

        bool ReplacePath(JsonNode? value, out string? updated)
        {
            updated = null;
            if (value is not JsonValue text || !text.TryGetValue<string>(out var raw)) return false;
            updated = Rebase(raw);
            return updated != raw;
        }

        void SetPaths(JsonObject? obj, params string[] names)
        {
            if (obj is null) return;
            foreach (var name in names)
                if (ReplacePath(obj[name], out var updated)) obj[name] = updated;
        }

        void SetList(JsonArray? list)
        {
            if (list is null) return;
            for (var index = 0; index < list.Count; index++)
                if (ReplacePath(list[index], out var updated)) list[index] = updated;
        }

        void Edit(string name, Func<JsonNode, JsonNode> transform)
        {
            var file = Path.Combine(stage, name);
            if (!File.Exists(file)) return;
            var node = JsonNode.Parse(File.ReadAllText(file))
                ?? throw new InvalidDataException(ManagerLocalization.Translate("Unable to read {0}", name));
            var before = node.ToJsonString();
            var after = transform(node).ToJsonString();
            if (after != before) AtomicFile.WriteUtf8Text(file, after);
        }

        Edit("settings.json", node =>
        {
            var settings = node as JsonObject ?? throw new InvalidDataException(ManagerLocalization.Translate("The copied Manager settings are invalid."));
            SetPaths(settings, "LastConfigPath", "LastMizDirectory", "LastImportConfigDirectory", "MasterConfigPath", "MissionScriptingPath");
            SetList(settings["RecentConfigPaths"] as JsonArray);
            SetList(settings["DeployTargetFolders"] as JsonArray);
            if (settings["ServerProfiles"] is JsonArray profiles)
                foreach (var profile in profiles) SetPaths(profile as JsonObject, "ConfigPath", "MissionDirectory");
            return settings;
        });
        Edit(Path.Combine("Backups", "index.json"), node =>
        {
            if (node is JsonObject index && index["Items"] is JsonArray items)
                foreach (var item in items) SetPaths(item as JsonObject, "BackupPath", "OriginalConfigPath", "SourcePath");
            return node;
        });
        Edit(Path.Combine("MizDefaults", "index.json"), node =>
        {
            if (node is JsonObject index && index["Items"] is JsonArray items)
                foreach (var item in items.OfType<JsonObject>())
                {
                    SetPaths(item, "ConfigPath", "MizPath");
                    SetList(item["TargetConfigPaths"] as JsonArray);
                }
            return node;
        });
        JsonNode SetConfigKeys(JsonNode node)
        {
            if (node is JsonObject store && store["configs"] is JsonObject configs)
                foreach (var oldKey in configs.Select(pair => pair.Key).ToArray())
                    if (Rebase(oldKey) is { } key && key != oldKey)
                    {
                        if (configs.ContainsKey(key)) throw new IOException(ManagerLocalization.Translate("The copied config paths have conflicting pending changes."));
                        configs.Remove(oldKey, out var value);
                        configs.Add(key, value);
                    }
            return node;
        }
        Edit("pending-new-items.json", SetConfigKeys);
        Edit("catalog.json", SetConfigKeys);
        Edit("mission-output-folder.json", node => ReplacePath(node, out var updated) ? JsonValue.Create(updated)! : node);
        Edit("mission-source-folders.json", node => { SetList(node as JsonArray); return node; });
        Edit("signed-release-job.json", node => { SetPaths(node as JsonObject, "OutputDirectory"); return node; });
    }

    [DllImport("mpr.dll", CharSet = CharSet.Unicode)]
    private static extern int WNetGetConnection(string drive, [Out] char[] remoteName, ref int length);
}
