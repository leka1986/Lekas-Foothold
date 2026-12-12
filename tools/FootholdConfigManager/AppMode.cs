using System.Reflection;

namespace FootholdConfigManager;

internal static class AppMode
{
    public static bool IsExportedUserBuild { get; } = ReadBuildMode()
        .Equals("user", StringComparison.OrdinalIgnoreCase);

    public static bool MatchesAdminPassword(string password)
    {
#if FOOTHOLD_USER_BUILD
        return false;
#else
        var passwordFromEnvironment = Environment.GetEnvironmentVariable("FOOTHOLD_CONFIG_MANAGER_ADMIN_PASSWORD");
        return !string.IsNullOrEmpty(passwordFromEnvironment) && password.Equals(passwordFromEnvironment, StringComparison.Ordinal);
#endif
    }

    private static string ReadBuildMode()
    {
        var assembly = Assembly.GetExecutingAssembly();
        using var stream = assembly.GetManifestResourceStream("FootholdConfigManager.EmbeddedBuildMode.txt");
        if (stream is null)
        {
            return "";
        }

        using var reader = new StreamReader(stream);
        return reader.ReadToEnd().Trim();
    }
}
