using System.Diagnostics;
using System.IO;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;

namespace FootholdConfigManager;

internal sealed record RemoteDcsInstance(string Name, string[] ConfigFiles, string SavedGames);
internal sealed record RemoteNodeConnection(string Host, int Port, string User, string Password, string SavedGames)
{
    internal bool UseHttps { get; init; } = true;
}
internal sealed record RemoteConfigCopy(string Base64, string Sha256);
internal sealed record RemotePublishResult(string Status, string? Sha256, string? Backup);

internal static partial class RemoteWinRm
{
    private static readonly JsonSerializerOptions Protocol = new(JsonSerializerDefaults.Web);

    internal static Task<RemoteDcsInstance[]> DiscoverAsync(RemoteNodeConnection connection, CancellationToken cancellationToken)
        => RunAsync<RemoteDcsInstance[]>(connection, DiscoveryScript,
            new { configFiles = RuntimeSettings.SupportedConfigFileNames, savedGamesFolderId = WindowsSavedGames.SavedGamesId.ToString("B") },
            cancellationToken, allowAutomaticSavedGames: true);

    internal static async Task<RemoteConfigCopy> ReadConfigAsync(
        RemoteNodeConnection connection, string profile, string file, CancellationToken cancellationToken)
    {
        var copy = await RunAsync<RemoteConfigCopy>(connection, ConfigScript,
            new { mode = "read", profile, file, configNames = RuntimeSettings.SupportedConfigFileNames }, cancellationToken)
            .ConfigureAwait(false);
        var bytes = Convert.FromBase64String(copy.Base64);
        if (!Convert.ToHexString(SHA256.HashData(bytes)).Equals(copy.Sha256, StringComparison.Ordinal))
            throw new InvalidDataException(ManagerLocalization.Translate("The downloaded config failed verification."));
        return copy;
    }

    internal static Task<RemotePublishResult> PublishConfigAsync(
        RemoteNodeConnection connection, string draftPath, RemoteDraft draft, CancellationToken cancellationToken, bool createBackup)
    {
        cancellationToken.ThrowIfCancellationRequested();
        using var source = new FileStream(draftPath, FileMode.Open, FileAccess.Read, FileShare.Read);
        if (source.Length > 2 * 1024 * 1024)
            throw new InvalidDataException(ManagerLocalization.Translate("The remote config is larger than 2 MB."));
        var bytes = new byte[(int)source.Length];
        source.ReadExactly(bytes);
        using var reader = new StreamReader(new MemoryStream(bytes, writable: false), new UTF8Encoding(false, true));
        var text = reader.ReadToEnd();
        if (string.IsNullOrWhiteSpace(text))
            throw new InvalidDataException(ManagerLocalization.Translate("The config draft is empty."));
        if (LuaSyntaxValidator.Validate(text, draftPath).FirstOrDefault() is { } syntaxError)
            throw new InvalidDataException(syntaxError);
        var sha256 = Convert.ToHexString(SHA256.HashData(bytes));
        return RunAsync<RemotePublishResult>(connection, ConfigScript, new
        {
            mode = "publish", draft.Profile, draft.File, expected = draft.BaseSha256, sha256, createBackup,
            base64 = Convert.ToBase64String(bytes), configNames = RuntimeSettings.SupportedConfigFileNames
        }, cancellationToken);
    }

    private static async Task<T> RunAsync<T>(
        RemoteNodeConnection connection, string script, object operation, CancellationToken cancellationToken,
        int timeoutSeconds = 40, bool allowAutomaticSavedGames = false)
    {
        var host = connection.Host.Trim();
        var port = connection.Port;
        var user = connection.User.Trim();
        var savedGames = connection.SavedGames.Trim();
        var hostType = Uri.CheckHostName(host);
        if (connection.UseHttps && (hostType != UriHostNameType.Dns || !host.Contains('.')))
            throw new InvalidDataException(ManagerLocalization.Translate("Enter the server’s DNS name for HTTPS."));
        if (hostType == UriHostNameType.Unknown)
            throw new InvalidDataException(ManagerLocalization.Translate("Enter the server’s IP address or hostname."));
        if (port is < 1 or > 65535 || user.Length == 0 || connection.Password.Length == 0)
            throw new InvalidDataException(ManagerLocalization.Translate("Enter a port, a username and a password."));
        if (!(allowAutomaticSavedGames && savedGames.Length == 0)
            && (!Path.IsPathFullyQualified(savedGames) || savedGames.Length < 3 || savedGames[1] != ':'))
            throw new InvalidDataException(ManagerLocalization.Translate("Enter the full Saved Games path on that server."));

        cancellationToken.ThrowIfCancellationRequested();
        using var timeout = CancellationTokenSource.CreateLinkedTokenSource(cancellationToken);
        timeout.CancelAfter(TimeSpan.FromSeconds(timeoutSeconds));
        var startInfo = new ProcessStartInfo
        {
            FileName = Path.Combine(Environment.SystemDirectory, @"WindowsPowerShell\v1.0\powershell.exe"),
            UseShellExecute = false,
            CreateNoWindow = true,
            RedirectStandardInput = true,
            RedirectStandardOutput = true,
            RedirectStandardError = true,
            StandardInputEncoding = new UTF8Encoding(false),
            StandardOutputEncoding = Encoding.UTF8,
            StandardErrorEncoding = Encoding.UTF8
        };
        startInfo.ArgumentList.Add("-NoProfile");
        startInfo.ArgumentList.Add("-NonInteractive");
        startInfo.ArgumentList.Add("-EncodedCommand");
        startInfo.ArgumentList.Add(Convert.ToBase64String(Encoding.Unicode.GetBytes(script)));
        using var process = Process.Start(startInfo)
            ?? throw new IOException(ManagerLocalization.Translate("Windows PowerShell could not be started."));
        var output = process.StandardOutput.ReadToEndAsync(timeout.Token);
        var errors = process.StandardError.ReadToEndAsync(timeout.Token);

        try
        {
            var request = new { host, port, user, connection.Password, connection.UseHttps, savedGames, operation };
            await process.StandardInput.WriteAsync(JsonSerializer.Serialize(request, Protocol).AsMemory(), timeout.Token).ConfigureAwait(false);
            process.StandardInput.Close();
            await process.WaitForExitAsync(timeout.Token).ConfigureAwait(false);
            var result = await output.ConfigureAwait(false);
            await errors.ConfigureAwait(false);
            if (process.ExitCode == 0)
            {
                return JsonSerializer.Deserialize<T>(result, Protocol)
                    ?? throw new IOException(ManagerLocalization.Translate("The remote server returned an invalid response."));
            }

            throw new IOException(ManagerLocalization.Translate(process.ExitCode switch
            {
                11 => connection.UseHttps
                    ? "Could not connect over HTTPS. Check the server name, trusted certificate, and account permissions."
                    : "Could not connect over HTTP. Check the WinRM port, account permissions, and Windows TrustedHosts settings.",
                12 => "The remote folder or file could not be accessed. Check its path and account permissions on the server.",
                _ => "The remote operation failed."
            }));
        }
        catch (OperationCanceledException) when (!cancellationToken.IsCancellationRequested)
        {
            throw new TimeoutException(ManagerLocalization.Translate("The remote operation timed out."));
        }
        finally
        {
            if (!process.HasExited)
            {
                try { process.Kill(entireProcessTree: true); }
                catch (InvalidOperationException) when (process.HasExited) { }
            }
        }
    }
}
