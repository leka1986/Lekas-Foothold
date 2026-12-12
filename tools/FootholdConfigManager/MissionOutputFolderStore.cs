using System.Text;
using System.Text.Json;

namespace FootholdConfigManager;

internal static class MissionOutputFolderStore
{
    private static string FilePath => Path.Combine(RuntimeSettings.SettingsDirectory, "mission-output-folder.json");

    internal static string? Load()
    {
        string json;
        try { json = File.ReadAllText(FilePath, new UTF8Encoding(false, true)); }
        catch (FileNotFoundException) { return null; }
        catch (DirectoryNotFoundException) { return null; }
        return Normalize(JsonSerializer.Deserialize<string>(json)
            ?? throw ValidationError(() => ManagerLocalization.Lookup("Ui.Download.EmptyOutputFolder")));
    }

    internal static string Save(string folder)
    {
        var normalized = Normalize(folder);
        AtomicFile.WriteUtf8Text(FilePath, JsonSerializer.Serialize(normalized));
        return normalized;
    }

    private static InvalidDataException ValidationError(Func<string> format)
    {
        var error = new InvalidDataException(format());
        error.Data[typeof(MissionOutputFolderStore)] = format;
        return error;
    }

    internal static string GetLocalizedErrorDetail(Exception error) =>
        error.Data[typeof(MissionOutputFolderStore)] is Func<string> format ? format() : error.Message;

    private static string Normalize(string folder)
    {
        if (string.IsNullOrWhiteSpace(folder) || !Path.IsPathFullyQualified(folder))
            throw ValidationError(() => ManagerLocalization.Lookup("Ui.Download.InvalidOutputFolder"));
        return Path.TrimEndingDirectorySeparator(Path.GetFullPath(folder));
    }
}
