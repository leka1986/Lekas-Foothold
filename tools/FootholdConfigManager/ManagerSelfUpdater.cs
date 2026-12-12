using System.Diagnostics;
using System.Globalization;
using System.Net.Http.Headers;
using System.Security.AccessControl;
using System.Security.Cryptography;
using System.Security.Principal;
using System.Text;
using System.Text.Json;
using System.Text.RegularExpressions;

namespace FootholdConfigManager;

internal sealed record ManagerSelfUpdateCandidate(string Name, string Version, string GitBlobSha, long Size);

internal static partial class ManagerSelfUpdater
{
    internal const string HelperArgument = "--manager-update-helper";
    internal const string HelperLanguageArgument = "--manager-ui-language=";
    internal const long MaximumExecutableSize = 512L * 1024 * 1024;
    internal const string StagePrefix = ".FootholdManagerUpdate-";
    private const string RepositoryPath = "tools/FootholdConfigManager/";
    private static readonly HttpClient Client = new(new SocketsHttpHandler { AllowAutoRedirect = false })
    {
        Timeout = Timeout.InfiniteTimeSpan
    };

    public static Task<PreparedManagerUpdate> PrepareAsync(ManagerSelfUpdateCandidate candidate, CancellationToken cancellationToken)
    {
        return Task.Run(async () =>
        {
            if (!AppMode.IsExportedUserBuild)
                throw new InvalidOperationException(ManagerLocalization.Translate("The admin/source Manager cannot install a public player update."));
            var version = ValidateCandidate(candidate);
            if (ManagerBuildInfo.ReleaseVersion is not { } localVersion || version <= localVersion)
                throw new InvalidOperationException(ManagerLocalization.Translate("Only a newer public Manager version can be installed."));
            cancellationToken.ThrowIfCancellationRequested();
            var target = Path.GetFullPath(Environment.ProcessPath ?? throw new InvalidOperationException(ManagerLocalization.Translate("The running Manager path is unavailable.")));
            if (!target.EndsWith(".exe", StringComparison.OrdinalIgnoreCase) || new Uri(target).IsUnc)
                throw new InvalidOperationException(ManagerLocalization.Translate("The running Manager must be a local executable."));
            var directory = Path.GetDirectoryName(target)!;
            PreflightDestination(target, directory);
            var stageId = Guid.NewGuid().ToString("N");
            var stage = Path.Combine(directory, StagePrefix + stageId);
            CreatePrivateDirectory(stage);
            try
            {
                var payload = Path.Combine(stage, "manager-update.exe");
                var downloadSha256 = await DownloadVerifiedAsync(Client, candidate, payload, cancellationToken).ConfigureAwait(false);
                cancellationToken.ThrowIfCancellationRequested();
                return PrepareVerifiedHandoff(stage, target, candidate, downloadSha256);
            }
            catch
            {
                DeleteOwnedStage(stage);
                throw;
            }
        }, cancellationToken);
    }

    // The injected client is only a transport seam for disposable tests; production owns a no-redirect client.
    internal static async Task<string> DownloadVerifiedAsync(HttpClient client, ManagerSelfUpdateCandidate candidate,
        string destination, CancellationToken cancellationToken)
    {
        ValidateCandidate(candidate);
        cancellationToken.ThrowIfCancellationRequested();
        var escapedName = Uri.EscapeDataString(candidate.Name);
        var metadataUri = new Uri("https://api.github.com/repos/leka1986/Lekas-Foothold/contents/" + RepositoryPath + escapedName + "?ref=main");
        var downloadUri = new Uri("https://raw.githubusercontent.com/leka1986/Lekas-Foothold/main/" + RepositoryPath + escapedName);
        using (var timeout = CancellationTokenSource.CreateLinkedTokenSource(cancellationToken))
        {
            timeout.CancelAfter(TimeSpan.FromSeconds(8));
            using var request = CreateRequest(metadataUri, "application/vnd.github.object+json");
            using var response = await client.SendAsync(request, HttpCompletionOption.ResponseHeadersRead, timeout.Token).ConfigureAwait(false);
            RequireDirectResponse(response, metadataUri);
            var json = await ReadBoundedAsync(response.Content, 64 * 1024, timeout.Token).ConfigureAwait(false);
            try
            {
                using var document = JsonDocument.Parse(json);
                var entry = document.RootElement;
                if (entry.GetProperty("type").GetString() != "file" || entry.GetProperty("name").GetString() != candidate.Name ||
                    entry.GetProperty("path").GetString() != RepositoryPath + candidate.Name ||
                    !string.Equals(entry.GetProperty("sha").GetString(), candidate.GitBlobSha, StringComparison.OrdinalIgnoreCase) ||
                    entry.GetProperty("size").GetInt64() != candidate.Size ||
                    !Uri.TryCreate(entry.GetProperty("download_url").GetString(), UriKind.Absolute, out var returnedUri) ||
                    returnedUri != downloadUri)
                    throw new InvalidDataException(ManagerLocalization.Translate("The public Manager file changed. Check again before updating."));
            }
            catch (Exception error) when (error is JsonException or KeyNotFoundException or InvalidOperationException or FormatException)
            {
                throw new InvalidDataException(ManagerLocalization.Translate("The public Manager metadata was invalid."), error);
            }
        }
        var ownsDestination = false;
        using var downloadTimeout = CancellationTokenSource.CreateLinkedTokenSource(cancellationToken);
        downloadTimeout.CancelAfter(TimeSpan.FromMinutes(5));
        try
        {
            using var request = CreateRequest(downloadUri, "application/octet-stream");
            using var response = await client.SendAsync(request, HttpCompletionOption.ResponseHeadersRead, downloadTimeout.Token).ConfigureAwait(false);
            RequireDirectResponse(response, downloadUri);
            if (response.Content.Headers.ContentLength is { } length && length != candidate.Size)
                throw new InvalidDataException(ManagerLocalization.Translate("The Manager download size did not match its public metadata."));
            using var blobHash = IncrementalHash.CreateHash(HashAlgorithmName.SHA1);
            using var stageHash = IncrementalHash.CreateHash(HashAlgorithmName.SHA256);
            blobHash.AppendData(Encoding.ASCII.GetBytes("blob " + candidate.Size.ToString(CultureInfo.InvariantCulture) + "\0"));
            await using (var source = await response.Content.ReadAsStreamAsync(downloadTimeout.Token).ConfigureAwait(false))
            await using (var output = new FileStream(destination, FileMode.CreateNew, FileAccess.Write, FileShare.None, 64 * 1024, FileOptions.Asynchronous | FileOptions.SequentialScan))
            {
                ownsDestination = true;
                var buffer = new byte[64 * 1024];
                long count = 0;
                int read;
                while ((read = await source.ReadAsync(buffer, downloadTimeout.Token).ConfigureAwait(false)) != 0)
                {
                    count += read;
                    if (count > candidate.Size || count > MaximumExecutableSize)
                        throw new InvalidDataException(ManagerLocalization.Translate("The Manager download exceeded its declared size."));
                    blobHash.AppendData(buffer, 0, read);
                    stageHash.AppendData(buffer, 0, read);
                    await output.WriteAsync(buffer.AsMemory(0, read), downloadTimeout.Token).ConfigureAwait(false);
                }
                if (count != candidate.Size || !string.Equals(Convert.ToHexString(blobHash.GetHashAndReset()), candidate.GitBlobSha, StringComparison.OrdinalIgnoreCase))
                    throw new InvalidDataException(ManagerLocalization.Translate("The Manager download did not match its public Git blob identity."));
                await output.FlushAsync(downloadTimeout.Token).ConfigureAwait(false);
                output.Flush(flushToDisk: true);
            }
            ValidateExecutable(destination);
            return Convert.ToHexString(stageHash.GetHashAndReset());
        }
        catch
        {
            if (ownsDestination && File.Exists(destination)) File.Delete(destination);
            throw;
        }
    }

    private static Version ValidateCandidate(ManagerSelfUpdateCandidate candidate)
    {
        if (!Regex.IsMatch(candidate.Name, @"\AFoothold Config Manager ([0-9]+\.[0-9]+\.[0-9]+(?:\.[0-9]+)?)\.exe\z", RegexOptions.CultureInvariant) ||
            !ManagerBuildInfo.TryParseReleaseVersion(candidate.Version, out var chosenVersion) ||
            !ManagerBuildInfo.TryParseReleaseVersion(candidate.Name[24..^4], out var fileVersion) || chosenVersion != fileVersion ||
            !Regex.IsMatch(candidate.GitBlobSha, @"\A[0-9a-fA-F]{40}\z", RegexOptions.CultureInvariant) ||
            candidate.Size < 128 || candidate.Size > MaximumExecutableSize)
            throw new InvalidDataException(ManagerLocalization.Translate("The selected public Manager file is invalid."));
        return chosenVersion;
    }

    private static HttpRequestMessage CreateRequest(Uri uri, string mediaType)
    {
        var request = new HttpRequestMessage(HttpMethod.Get, uri);
        request.Headers.UserAgent.ParseAdd("FootholdConfigManager-Updater/1.0");
        request.Headers.Accept.Add(new MediaTypeWithQualityHeaderValue(mediaType));
        request.Headers.CacheControl = new CacheControlHeaderValue { NoCache = true, NoStore = true };
        return request;
    }

    private static void RequireDirectResponse(HttpResponseMessage response, Uri expectedUri)
    {
        response.EnsureSuccessStatusCode();
        if (response.RequestMessage?.RequestUri != expectedUri)
            throw new InvalidDataException(ManagerLocalization.Translate("The update request left its trusted repository URL."));
    }

    private static async Task<byte[]> ReadBoundedAsync(HttpContent content, int maximum, CancellationToken cancellationToken)
    {
        if (content.Headers.ContentLength > maximum) throw new InvalidDataException(ManagerLocalization.Translate("The update metadata was too large."));
        await using var source = await content.ReadAsStreamAsync(cancellationToken).ConfigureAwait(false);
        using var output = new MemoryStream();
        var buffer = new byte[8192];
        int read;
        while ((read = await source.ReadAsync(buffer, cancellationToken).ConfigureAwait(false)) != 0)
        {
            if (output.Length + read > maximum) throw new InvalidDataException(ManagerLocalization.Translate("The update metadata was too large."));
            output.Write(buffer, 0, read);
        }
        return output.ToArray();
    }

    private static void PreflightDestination(string target, string directory)
    {
        if ((File.GetAttributes(target) & FileAttributes.ReadOnly) != 0)
            throw new UnauthorizedAccessException(ManagerLocalization.Translate("The running Manager is read-only. Move it to a writable folder before updating."));
        var probe = Path.Combine(directory, ".FootholdManagerWrite-" + Guid.NewGuid().ToString("N"));
        using var stream = new FileStream(probe, FileMode.CreateNew, FileAccess.Write, FileShare.None, 1, FileOptions.DeleteOnClose);
        stream.WriteByte(0);
        stream.Flush(flushToDisk: true);
    }

    private static void CreatePrivateDirectory(string path)
    {
        if (Directory.Exists(path)) throw new IOException(ManagerLocalization.Translate("The private update stage already exists."));
        var user = WindowsIdentity.GetCurrent().User ?? throw new InvalidOperationException(ManagerLocalization.Translate("The current Windows user is unavailable."));
        var security = new DirectorySecurity();
        security.SetAccessRuleProtection(isProtected: true, preserveInheritance: false);
        security.SetOwner(user);
        security.AddAccessRule(new FileSystemAccessRule(user, FileSystemRights.FullControl,
            InheritanceFlags.ContainerInherit | InheritanceFlags.ObjectInherit, PropagationFlags.None, AccessControlType.Allow));
        new DirectoryInfo(path).Create(security);
    }

    internal static string[] ApprovedRestartArguments(IEnumerable<string> arguments) =>
        arguments.Where(argument => argument.Equals("--normal-data", StringComparison.OrdinalIgnoreCase)).Take(1).ToArray();

    internal static string FileSha256(string path)
    {
        using var stream = File.OpenRead(path);
        return Convert.ToHexString(SHA256.HashData(stream));
    }

    private static void ValidateExecutable(string path)
    {
        using var stream = File.OpenRead(path);
        using var reader = new BinaryReader(stream);
        if (stream.Length < 128 || reader.ReadUInt16() != 0x5A4D)
            throw new InvalidDataException(ManagerLocalization.Translate("The verified download is not a Windows executable."));
        stream.Position = 60;
        var signatureOffset = reader.ReadInt32();
        if (signatureOffset < 64 || signatureOffset > stream.Length - 4)
            throw new InvalidDataException(ManagerLocalization.Translate("The downloaded executable header is invalid."));
        stream.Position = signatureOffset;
        if (reader.ReadUInt32() != 0x00004550)
            throw new InvalidDataException(ManagerLocalization.Translate("The downloaded executable header is invalid."));
    }

    internal static void DeleteOwnedStage(string stage)
    {
        var name = Path.GetFileName(stage);
        if (name.StartsWith(StagePrefix, StringComparison.Ordinal) && Guid.TryParseExact(name[StagePrefix.Length..], "N", out _) &&
            Directory.Exists(stage) && (File.GetAttributes(stage) & FileAttributes.ReparsePoint) == 0)
        {
            try { Directory.Delete(stage, recursive: true); }
            catch (Exception error) when (error is IOException or UnauthorizedAccessException) { }
        }
    }
}
internal sealed record ManagerUpdateManifest(string StageId, string TargetPath, int ParentProcessId, long ParentStartUtcTicks,
    string WorkingDirectory, string[] RestartArguments, string OriginalSha256, string HelperSha256, string DownloadSha256,
    string GitBlobSha, long DownloadSize, int AuthorizationTimeoutSeconds, int ParentExitTimeoutSeconds)
{
    public string? DownloadFileName { get; init; }
    public bool RequireStartupReady { get; init; }
    public string? LegacyRecoveryStage { get; init; }
    public int StartupTimeoutSeconds { get; init; } = 120;
}

internal sealed record ManagerUpdateRecoveryResult(bool Success, bool Cancelled, string Message, string TargetPath, string BackupPath)
{
    public int HelperProcessId { get; init; }
    public long HelperStartUtcTicks { get; init; }
}

internal static partial class ManagerSelfUpdater
{
    public static bool TryRunHelper(string[] args, out int exitCode)
    {
        exitCode = 64;
        if (args.Length == 0 || !args[0].Equals(HelperArgument, StringComparison.OrdinalIgnoreCase)) return false;
        // Deliberately before all startup/settings code. The admin assembly never reads a helper manifest.
        if (!AppMode.IsExportedUserBuild || args.Length is < 2 or > 3) return true;
        if (args.Length == 3)
        {
            if (!args[2].StartsWith(HelperLanguageArgument, StringComparison.Ordinal)) return true;
            var locale = args[2][HelperLanguageArgument.Length..];
            if (!ManagerLocalization.Languages.Any(language => language.Code == locale)) return true;
            ManagerLocalization.Activate(ManagerLocalization.Load(locale));
        }
        ManagerUpdateRecoveryResult result;
        try { result = RunHelperCore(args[1]); }
        catch (Exception error) when (error is IOException or UnauthorizedAccessException or InvalidDataException or ArgumentException or
            InvalidOperationException or System.ComponentModel.Win32Exception or System.Security.SecurityException or System.Runtime.InteropServices.COMException or WaitHandleCannotBeOpenedException)
        {
            result = new(false, false, ManagerLocalization.Translate("The Manager update was not installed. {0}", error.Message), "", "");
        }
        exitCode = result.Success ? 0 : result.Cancelled ? 2 : 3;
        if (!result.Success && !result.Cancelled)
            MessageBox.Show(result.Message, ManagerLocalization.Translate("Foothold Config Manager update"), MessageBoxButtons.OK, MessageBoxIcon.Error);
        return true;
    }

    internal static ManagerUpdateRecoveryResult RunHelperCore(string manifestPath)
    {
        if (!AppMode.IsExportedUserBuild)
            throw new InvalidOperationException(ManagerLocalization.Translate("Only a player build can run the update helper."));
        var manifest = ReadHelperManifest(manifestPath, out var stage);
        var backup = Path.Combine(stage, "previous-manager.exe");
        ManagerUpdateRecoveryResult result;
        var replaced = false;
        InstalledManagerUpdate? installed = null;
        Process? restarted = null;
        using var started = manifest.RequireStartupReady ? PreparedManagerUpdate.CreateSignal(manifest.StageId, "started") : null;
        using var finished = manifest.RequireStartupReady ? PreparedManagerUpdate.CreateSignal(manifest.StageId, "finished") : null;
        try
        {
            using var parent = Process.GetProcessById(manifest.ParentProcessId);
            // Holding this process handle distinguishes exit of the original process from PID reuse/absence.
            _ = parent.SafeHandle;
            if (parent.StartTime.ToUniversalTime().Ticks != manifest.ParentStartUtcTicks ||
                !SamePath(parent.MainModule!.FileName, manifest.TargetPath))
                throw new InvalidDataException(ManagerLocalization.Translate("The original Manager process identity no longer matches."));
            using var authorization = EventWaitHandle.OpenExisting(EventName(manifest.StageId, "authorize"));
            using var cancellation = EventWaitHandle.OpenExisting(EventName(manifest.StageId, "cancel"));
            using var ready = EventWaitHandle.OpenExisting(EventName(manifest.StageId, "ready"));
            if (FileSha256(manifest.TargetPath) != manifest.OriginalSha256 ||
                FileSha256(Path.Combine(stage, "update-helper.exe")) != manifest.HelperSha256 ||
                manifest.HelperSha256 != manifest.OriginalSha256)
                throw new InvalidDataException(ManagerLocalization.Translate("The running Manager or its helper changed before updating."));
            VerifyStagedPayload(Path.Combine(stage, "manager-update.exe"), manifest);
            ready.Set();
            var signal = WaitHandle.WaitAny(new WaitHandle[] { cancellation, authorization }, TimeSpan.FromSeconds(manifest.AuthorizationTimeoutSeconds));
            if (signal == 0)
                result = new(false, true, ManagerLocalization.Translate("The Manager update was cancelled. The original executable was kept."), manifest.TargetPath, backup);
            else if (signal == WaitHandle.WaitTimeout)
                result = new(false, false, ManagerLocalization.Translate("The Manager update timed out waiting for close authorization. The original executable was kept."), manifest.TargetPath, backup);
            else if (!parent.WaitForExit(manifest.ParentExitTimeoutSeconds * 1000))
                result = new(false, false, ManagerLocalization.Translate("The Manager did not exit in time. The original executable was kept."), manifest.TargetPath, backup);
            else
            {
                if (FileSha256(manifest.TargetPath) != manifest.OriginalSha256)
                    throw new InvalidDataException(ManagerLocalization.Translate("The original executable changed after the update was prepared."));
                // Recheck after waiting: nothing unverified is moved or executed.
                VerifyStagedPayload(Path.Combine(stage, "manager-update.exe"), manifest);
                File.Replace(Path.Combine(stage, "manager-update.exe"), manifest.TargetPath, backup, ignoreMetadataErrors: true);
                replaced = true;
                if (manifest.DownloadFileName is not null) installed = FinalizeInstalledUpdate(stage, manifest);
                var restartPath = installed?.InstalledPath ?? manifest.TargetPath;
                using (var restartReadLock = new FileStream(restartPath, FileMode.Open, FileAccess.Read, FileShare.Read))
                {
                    VerifyStagedPayload(restartPath, manifest);
                    var start = new ProcessStartInfo(restartPath) { UseShellExecute = false, WorkingDirectory = manifest.WorkingDirectory };
                    foreach (var argument in manifest.RestartArguments) start.ArgumentList.Add(argument);
                    if (manifest.RequireStartupReady) { start.ArgumentList.Add(CompletionArgument); start.ArgumentList.Add(manifestPath); }
                    restarted = Process.Start(start) ?? throw new IOException(ManagerLocalization.Translate("Windows did not start the updated Manager."));
                }
                if (manifest.RequireStartupReady) WaitForConfirmedStartup(restarted, started!, stage, manifest, restartPath);
                result = new(true, false, ManagerLocalization.Translate("The updated Manager opened successfully at {0}", restartPath), restartPath, backup);
            }
        }
        catch (Exception error) when (error is IOException or UnauthorizedAccessException or InvalidDataException or ArgumentException or
            InvalidOperationException or System.ComponentModel.Win32Exception or System.Security.SecurityException or System.Runtime.InteropServices.COMException or WaitHandleCannotBeOpenedException)
        {
            var completionRecovery = "";
            try
            {
                if (restarted is { HasExited: false }) { restarted.Kill(); if (!restarted.WaitForExit(5000)) throw new IOException(ManagerLocalization.Translate("The updated process did not stop for recovery.")); }
                installed?.Rollback();
            }
            catch (Exception recoveryError) when (recoveryError is IOException or UnauthorizedAccessException or InvalidOperationException or System.ComponentModel.Win32Exception)
            { completionRecovery = " " + ManagerLocalization.Translate("Filename/shortcut recovery needs attention: {0}", recoveryError.Message); }
            var recovery = (replaced || File.Exists(backup) ? RestorePreviousExecutable(manifest, backup) : ManagerLocalization.Translate("The original executable was kept.")) + completionRecovery;
            result = new(false, false, ManagerLocalization.Translate("The Manager update failed. {0}{1}{2}{1}Recovery files: {3}", error.Message, Environment.NewLine, recovery, stage), manifest.TargetPath, backup);
        }
        finally { restarted?.Dispose(); }
        using (var self = Process.GetCurrentProcess()) result = result with { HelperProcessId = self.Id, HelperStartUtcTicks = self.StartTime.ToUniversalTime().Ticks };
        AtomicFile.WriteUtf8Text(Path.Combine(stage, "recovery-result.json"), JsonSerializer.Serialize(result));
        finished?.Set();
        return result;
    }

    internal static ManagerUpdateManifest ReadHelperManifest(string manifestPath, out string stage) => ReadUpdateManifest(manifestPath, out stage, completing: false);

    private static ManagerUpdateManifest ReadUpdateManifest(string manifestPath, out string stage, bool completing)
    {
        var fullPath = Path.GetFullPath(manifestPath);
        stage = Path.GetDirectoryName(fullPath) ?? throw new InvalidDataException(ManagerLocalization.Translate("The update stage is missing."));
        var name = Path.GetFileName(stage);
        if (!name.StartsWith(StagePrefix, StringComparison.Ordinal) || !Guid.TryParseExact(name[StagePrefix.Length..], "N", out _) ||
            !SamePath(fullPath, Path.Combine(stage, "update.json")) ||
            !completing && !SamePath(Environment.ProcessPath!, Path.Combine(stage, "update-helper.exe")) ||
            (File.GetAttributes(stage) & FileAttributes.ReparsePoint) != 0 || new FileInfo(fullPath).Length > 64 * 1024)
            throw new InvalidDataException(ManagerLocalization.Translate("The helper was not started from its private update stage."));
        foreach (var file in completing ? new[] { fullPath, Path.Combine(stage, "update-helper.exe") } : new[] { fullPath, Path.Combine(stage, "update-helper.exe"), Path.Combine(stage, "manager-update.exe") })
            if ((File.GetAttributes(file) & FileAttributes.ReparsePoint) != 0)
                throw new InvalidDataException(ManagerLocalization.Translate("Update files cannot be links."));
        ManagerUpdateManifest manifest;
        try { manifest = JsonSerializer.Deserialize<ManagerUpdateManifest>(File.ReadAllText(fullPath)) ?? throw new InvalidDataException(ManagerLocalization.Translate("The update manifest is empty.")); }
        catch (JsonException error) { throw new InvalidDataException(ManagerLocalization.Translate("The update manifest is invalid."), error); }
        if (manifest.StageId != name[StagePrefix.Length..] || !Path.IsPathFullyQualified(manifest.TargetPath) ||
            !SamePath(Path.GetDirectoryName(manifest.TargetPath)!, Path.GetDirectoryName(stage)!) ||
            !manifest.TargetPath.EndsWith(".exe", StringComparison.OrdinalIgnoreCase) || new Uri(manifest.TargetPath).IsUnc ||
            SamePath(manifest.TargetPath, Path.Combine(stage, "update-helper.exe")) ||
            manifest.ParentProcessId <= 0 || manifest.ParentStartUtcTicks <= 0 ||
            !Path.IsPathFullyQualified(manifest.WorkingDirectory) || !Directory.Exists(manifest.WorkingDirectory) ||
            manifest.RestartArguments is null || !manifest.RestartArguments.SequenceEqual(ApprovedRestartArguments(manifest.RestartArguments)) ||
            !IsSha256(manifest.OriginalSha256) || !IsSha256(manifest.HelperSha256) || !IsSha256(manifest.DownloadSha256) ||
            !Regex.IsMatch(manifest.GitBlobSha ?? "", @"\A[0-9a-f]{40}\z", RegexOptions.CultureInvariant) ||
            manifest.DownloadSize < 128 || manifest.DownloadSize > MaximumExecutableSize ||
            manifest.AuthorizationTimeoutSeconds is < 1 or > 120 || manifest.ParentExitTimeoutSeconds is < 1 or > 120 ||
            manifest.StartupTimeoutSeconds is < 1 or > 120 || manifest.RequireStartupReady && manifest.DownloadFileName is null)
            throw new InvalidDataException(ManagerLocalization.Translate("The update manifest does not identify an approved same-path player update."));
        if (manifest.DownloadFileName is not null)
        {
            var install = GetInstallPath(manifest.TargetPath, DownloadCandidate(manifest));
            if (completing && !SamePath(Environment.ProcessPath!, install)) throw new InvalidDataException(ManagerLocalization.Translate("Startup completion came from the wrong executable."));
        }
        if (manifest.LegacyRecoveryStage is not null) ReadLegacyRecovery(manifest.LegacyRecoveryStage, manifest.TargetPath, manifest.OriginalSha256);
        return manifest;
    }

    private static void VerifyStagedPayload(string path, ManagerUpdateManifest manifest)
    {
        if ((File.GetAttributes(path) & FileAttributes.ReparsePoint) != 0)
            throw new InvalidDataException(ManagerLocalization.Translate("The verified executable cannot be a link."));
        using var source = File.OpenRead(path);
        if (source.Length != manifest.DownloadSize || Convert.ToHexString(SHA256.HashData(source)) != manifest.DownloadSha256)
            throw new InvalidDataException(ManagerLocalization.Translate("The staged update changed after download verification."));
        source.Position = 0;
        using var hash = IncrementalHash.CreateHash(HashAlgorithmName.SHA1);
        hash.AppendData(Encoding.ASCII.GetBytes("blob " + manifest.DownloadSize.ToString(CultureInfo.InvariantCulture) + "\0"));
        var buffer = new byte[64 * 1024];
        int read;
        while ((read = source.Read(buffer, 0, buffer.Length)) != 0) hash.AppendData(buffer, 0, read);
        if (!string.Equals(Convert.ToHexString(hash.GetHashAndReset()), manifest.GitBlobSha, StringComparison.OrdinalIgnoreCase))
            throw new InvalidDataException(ManagerLocalization.Translate("The staged Git blob identity changed."));
        ValidateExecutable(path);
    }

    private static string RestorePreviousExecutable(ManagerUpdateManifest manifest, string backup)
    {
        try
        {
            var restoreSha256 = manifest.OriginalSha256;
            if (manifest.LegacyRecoveryStage is not null)
            {
                var legacy = ReadLegacyRecovery(manifest.LegacyRecoveryStage, manifest.TargetPath, manifest.OriginalSha256);
                var originalBackup = Path.Combine(manifest.LegacyRecoveryStage, "previous-manager.exe");
                backup = Path.Combine(Path.GetDirectoryName(backup)!, "recovery-original-manager.exe");
                AtomicFile.Copy(originalBackup, backup);
                restoreSha256 = legacy.OriginalSha256;
            }
            if (FileSha256(backup) != restoreSha256)
                return ManagerLocalization.Translate("Automatic recovery was refused because the backup identity changed. Recovery backup: {0}", backup);
            if (File.Exists(manifest.TargetPath)) File.Replace(backup, manifest.TargetPath, destinationBackupFileName: null, ignoreMetadataErrors: true);
            else File.Move(backup, manifest.TargetPath);
            return FileSha256(manifest.TargetPath) == restoreSha256
                ? ManagerLocalization.Translate("The previous executable was restored. Start it again at {0}", manifest.TargetPath)
                : ManagerLocalization.Translate("Recovery could not be verified. Recovery backup: {0}", backup);
        }
        catch (Exception error) when (error is IOException or UnauthorizedAccessException)
        {
            return ManagerLocalization.Translate("Automatic recovery failed: {0}. Keep the recovery backup at {1}", error.Message, backup);
        }
    }

    private static bool IsSha256(string? value) => Regex.IsMatch(value ?? "", @"\A[0-9A-F]{64}\z", RegexOptions.CultureInvariant);
    internal static bool SamePath(string left, string right) => string.Equals(Path.GetFullPath(left), Path.GetFullPath(right), StringComparison.OrdinalIgnoreCase);
    internal static string EventName(string stageId, string purpose) => @"Local\FootholdManagerUpdate-" + stageId + "-" + purpose;
}

internal sealed class PreparedManagerUpdate : IDisposable
{
    private readonly ManagerUpdateManifest _manifest;
    private readonly EventWaitHandle _authorization;
    private readonly EventWaitHandle _cancellation;
    private readonly EventWaitHandle _ready;
    private Process? _helper;
    private bool _authorized;
    private bool _disposed;
    public string StagingDirectory { get; }
    public string RecoveryResultPath => Path.Combine(StagingDirectory, "recovery-result.json");

    internal PreparedManagerUpdate(string stage, ManagerUpdateManifest manifest)
    {
        StagingDirectory = stage;
        _manifest = manifest;
        _authorization = CreateSignal(manifest.StageId, "authorize");
        try
        {
            _cancellation = CreateSignal(manifest.StageId, "cancel");
            try { _ready = CreateSignal(manifest.StageId, "ready"); }
            catch { _cancellation.Dispose(); throw; }
        }
        catch { _authorization.Dispose(); throw; }
    }

    public async Task StartHelperAsync(CancellationToken cancellationToken)
    {
        ObjectDisposedException.ThrowIf(_disposed, this);
        if (_helper is not null) throw new InvalidOperationException(ManagerLocalization.Translate("The update helper has already been started."));
        try
        {
            cancellationToken.ThrowIfCancellationRequested();
            var start = new ProcessStartInfo(Path.Combine(StagingDirectory, "update-helper.exe"))
            {
                UseShellExecute = false, CreateNoWindow = true, WorkingDirectory = StagingDirectory
            };
            start.ArgumentList.Add(ManagerSelfUpdater.HelperArgument);
            start.ArgumentList.Add(Path.Combine(StagingDirectory, "update.json"));
            start.ArgumentList.Add(ManagerSelfUpdater.HelperLanguageArgument + ManagerLocalization.ActiveLocale);
            using (var helperReadLock = await Task.Run(() =>
            {
                if ((File.GetAttributes(StagingDirectory) & FileAttributes.ReparsePoint) != 0 ||
                    (File.GetAttributes(start.FileName) & FileAttributes.ReparsePoint) != 0)
                    throw new InvalidDataException(ManagerLocalization.Translate("The private update helper cannot be a link."));
                var locked = new FileStream(start.FileName, FileMode.Open, FileAccess.Read, FileShare.Read);
                try
                {
                    if (Convert.ToHexString(SHA256.HashData(locked)) != _manifest.HelperSha256 ||
                        File.ReadAllText(Path.Combine(StagingDirectory, "update.json")) != JsonSerializer.Serialize(_manifest))
                        throw new InvalidDataException(ManagerLocalization.Translate("The private update helper or manifest changed before launch."));
                    return locked;
                }
                catch { locked.Dispose(); throw; }
            }, cancellationToken).ConfigureAwait(false))
            {
                cancellationToken.ThrowIfCancellationRequested();
                _helper = Process.Start(start) ?? throw new IOException(ManagerLocalization.Translate("The private update helper could not be started."));
            }
            var ready = await Task.Run(() => WaitHandle.WaitAny(new WaitHandle[] { _ready, cancellationToken.WaitHandle }, TimeSpan.FromSeconds(15)), CancellationToken.None).ConfigureAwait(false);
            cancellationToken.ThrowIfCancellationRequested();
            if (ready != 0 || _helper.HasExited)
                throw new IOException(ManagerLocalization.Translate("The update helper was not ready. The running Manager was kept open."));
        }
        catch { Dispose(); throw; }
    }

    // The owner must call this only from the actual, uncancelled FormClosed event.
    public void AuthorizeAfterFormClosed() => AuthorizeExit();

    internal void AuthorizeStartupMigrationExit() => AuthorizeExit();

    private void AuthorizeExit()
    {
        ObjectDisposedException.ThrowIf(_disposed, this);
        if (_helper is null || _helper.HasExited || !_ready.WaitOne(0))
            throw new InvalidOperationException(ManagerLocalization.Translate("The update helper is no longer waiting. The original Manager was kept."));
        _authorization.Set();
        _authorized = true;
    }

    public void Dispose()
    {
        if (_disposed) return;
        _disposed = true;
        if (!_authorized)
        {
            _cancellation.Set();
            if (_helper is not null && !_helper.HasExited)
            {
                try { _helper.Kill(); _helper.WaitForExit(1000); }
                catch (Exception error) when (error is InvalidOperationException or System.ComponentModel.Win32Exception) { }
            }
        }
        _helper?.Dispose();
        _authorization.Dispose();
        _cancellation.Dispose();
        _ready.Dispose();
        if (!_authorized) ManagerSelfUpdater.DeleteOwnedStage(StagingDirectory);
    }

    internal static EventWaitHandle CreateSignal(string stageId, string purpose)
    {
        var signal = new EventWaitHandle(false, EventResetMode.ManualReset, ManagerSelfUpdater.EventName(stageId, purpose), out var createdNew);
        if (createdNew) return signal;
        signal.Dispose();
        throw new IOException(ManagerLocalization.Translate("An update authorization signal already exists. Prepare the update again."));
    }
}
