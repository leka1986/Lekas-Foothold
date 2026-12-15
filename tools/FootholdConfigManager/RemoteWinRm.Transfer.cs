using System.IO;
using System.IO.Compression;
using System.Security.Cryptography;

namespace FootholdConfigManager;

internal sealed record RemoteMissionTransfer(string Profile, string Name, string Id, string Sha256);

internal static partial class RemoteWinRm
{
    internal static async Task<RemotePublishResult> InstallMissionAsync(
        RemoteNodeConnection connection, string profile, string missionPath, CancellationToken token,
        string? missionName = null, string? expectedSha256 = null, Action? committing = null)
    {
        var (transfer, result) = await StageMissionAsync(connection, profile, missionPath, token,
            missionName, expectedSha256);
        if (result.Status != "verified") return result;
        if (token.IsCancellationRequested)
        {
            await CleanupMissionAsync(connection, transfer).ConfigureAwait(false);
            token.ThrowIfCancellationRequested();
        }
        try { committing?.Invoke(); }
        catch
        {
            await CleanupMissionAsync(connection, transfer).ConfigureAwait(false);
            throw;
        }
        result = await CommitMissionAsync(connection, transfer).ConfigureAwait(false);
        return result.Status == "installed" && result.Sha256 != transfer.Sha256
            ? result with { Status = "uncertain" } : result;
    }

    private static async Task<(RemoteMissionTransfer Transfer, RemotePublishResult Result)> StageMissionAsync(
        RemoteNodeConnection connection, string profile, string missionPath, CancellationToken cancellationToken,
        string? missionName, string? expectedSha256)
    {
        cancellationToken.ThrowIfCancellationRequested();
        using var source = new FileStream(missionPath, FileMode.Open, FileAccess.Read, FileShare.Read);
        using (var archive = new ZipArchive(source, ZipArchiveMode.Read, leaveOpen: true))
        {
            if (archive.GetEntry("mission") is not { Length: > 0 })
                throw new InvalidDataException(ManagerLocalization.Translate("The selected file has no DCS mission entry."));
        }
        source.Position = 0;
        var sha256 = Convert.ToHexString(await SHA256.HashDataAsync(source, cancellationToken).ConfigureAwait(false));
        if (expectedSha256 is not null && !sha256.Equals(expectedSha256, StringComparison.OrdinalIgnoreCase))
            throw new InvalidDataException(ManagerLocalization.Translate("The prepared mission no longer matches the inspected release file."));
        var name = missionName ?? Path.GetFileName(missionPath);
        if (name.IndexOfAny(Path.GetInvalidFileNameChars()) >= 0
            || !Path.GetExtension(name).Equals(".miz", StringComparison.OrdinalIgnoreCase))
            throw new InvalidDataException(ManagerLocalization.Translate("The mission filename is invalid."));
        var transfer = new RemoteMissionTransfer(profile, name, Guid.NewGuid().ToString("N"), sha256);
        try
        {
            var result = await RunMissionAsync(connection, transfer, "stage", missionPath, cancellationToken).ConfigureAwait(false);
            if (result.Status is not ("verified" or "exists")) await CleanupMissionAsync(connection, transfer).ConfigureAwait(false);
            return (transfer, result);
        }
        catch
        {
            await CleanupMissionAsync(connection, transfer).ConfigureAwait(false);
            throw;
        }
    }

    private static async Task<RemotePublishResult> CommitMissionAsync(RemoteNodeConnection connection, RemoteMissionTransfer transfer)
    {
        try
        {
            return await RunMissionAsync(connection, transfer, "commit", null, CancellationToken.None).ConfigureAwait(false);
        }
        finally { await CleanupMissionAsync(connection, transfer).ConfigureAwait(false); }
    }

    private static async Task CleanupMissionAsync(RemoteNodeConnection connection, RemoteMissionTransfer transfer)
    {
        try { await RunMissionAsync(connection, transfer, "cleanup", null, CancellationToken.None).ConfigureAwait(false); }
        catch (Exception error) when (error is IOException or TimeoutException or System.ComponentModel.Win32Exception
            or System.Text.Json.JsonException or UnauthorizedAccessException)
        {
            // An unreachable node may retain this transaction's non-MIZ file. Never delete or overwrite the final mission.
        }
    }

    private static Task<RemotePublishResult> RunMissionAsync(
        RemoteNodeConnection connection, RemoteMissionTransfer transfer, string mode, string? localPath, CancellationToken token)
        => RunAsync<RemotePublishResult>(connection, MissionScript, new
        {
            mode, transfer.Profile, transfer.Name, transfer.Id, transfer.Sha256, localPath
        }, token, timeoutSeconds: mode switch { "stage" => 600, "cleanup" => 18, _ => 40 });
}
