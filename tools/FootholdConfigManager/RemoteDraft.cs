using System.IO;
using System.Text.Json;

namespace FootholdConfigManager;

internal sealed record RemoteDraft(string Host, int Port, string SavedGames, string Profile, string File, string BaseSha256)
{
    public bool UseHttps { get; init; } = true;

    internal static string Create(string root, RemoteNodeConnection connection, string profile, string file, RemoteConfigCopy copy)
    {
        if (!RuntimeSettings.SupportedConfigFileNames.Contains(file, StringComparer.Ordinal))
            throw new InvalidDataException(ManagerLocalization.Translate("The remote config name is invalid."));
        var directory = Path.Combine(root, Guid.NewGuid().ToString("N"));
        var draftPath = Path.Combine(directory, file);
        var draft = new RemoteDraft(connection.Host.Trim(), connection.Port,
            NormalizeRoot(connection.SavedGames), profile, file, copy.Sha256) { UseHttps = connection.UseHttps };
        AtomicFile.WriteUtf8Text(Path.Combine(directory, "remote-draft.json"), JsonSerializer.Serialize(draft));
        AtomicFile.WriteStaged(draftPath, staged => System.IO.File.WriteAllBytes(staged, Convert.FromBase64String(copy.Base64)));
        return draftPath;
    }

    internal static RemoteDraft Load(string draftPath, RemoteNodeConnection connection, string profile, string file)
    {
        var draft = Read(draftPath);
        if (!draft.MatchesTarget(connection.Host, connection.Port, connection.UseHttps, connection.SavedGames, profile, file))
            throw WrongDestination();
        return draft;
    }

    internal static RemoteDraft Read(string draftPath)
    {
        var directory = Path.GetDirectoryName(draftPath)!;
        var metadata = Path.Combine(directory, "remote-draft.json");
        if (!System.IO.File.Exists(metadata)) throw WrongDestination();
        var draft = JsonSerializer.Deserialize<RemoteDraft>(System.IO.File.ReadAllText(metadata));
        if (draft is null || !string.Equals(Path.GetFileName(draftPath), draft.File, StringComparison.OrdinalIgnoreCase)
            || draft.BaseSha256 is null || draft.BaseSha256.Length != 64 || !draft.BaseSha256.All(Uri.IsHexDigit))
        {
            throw WrongDestination();
        }

        return draft;
    }

    internal bool MatchesTarget(SavedRemoteInstance instance) =>
        MatchesTarget(instance.Host, instance.Port, instance.UseHttps, instance.SavedGames, instance.Profile, instance.File);

    private bool MatchesTarget(string host, int port, bool useHttps, string savedGames, string profile, string file) =>
        string.Equals(Host, host.Trim(), StringComparison.OrdinalIgnoreCase)
        && Port == port && UseHttps == useHttps
        && string.Equals(SavedGames, NormalizeRoot(savedGames), StringComparison.OrdinalIgnoreCase)
        && string.Equals(Profile, profile, StringComparison.OrdinalIgnoreCase) && File == file;

    internal void UpdateRevision(string draftPath, string sha256)
    {
        var path = Path.Combine(Path.GetDirectoryName(draftPath)!, "remote-draft.json");
        AtomicFile.WriteUtf8Text(path, JsonSerializer.Serialize(this with { BaseSha256 = sha256 }));
    }

    private static InvalidDataException WrongDestination()
        => new(ManagerLocalization.Translate("Choose a draft created for this server, instance, and config."));

    private static string NormalizeRoot(string path) => Path.TrimEndingDirectorySeparator(Path.GetFullPath(path.Trim()));
}
