using System.Reflection;
using System.Security.Cryptography;

namespace FootholdConfigManager;

internal static class AppMode
{
    public static bool IsExportedUserBuild { get; } =
#if FOOTHOLD_ADMIN_BUILD
        false;
#else
        ReadBuildMode().Equals("user", StringComparison.OrdinalIgnoreCase);
#endif

    public static bool MatchesAdminPassword(string password)
    {
#if FOOTHOLD_USER_BUILD
        return false;
#else
        var passwordFromEnvironment = Environment.GetEnvironmentVariable("FOOTHOLD_CONFIG_MANAGER_ADMIN_PASSWORD");
        if (!string.IsNullOrEmpty(passwordFromEnvironment))
            return password.Equals(passwordFromEnvironment, StringComparison.Ordinal);

        using var verifier = typeof(AppMode).Assembly.GetManifestResourceStream("FootholdConfigManager.AdminUnlock");
        const int saltLength = 16;
        const int hashLength = 32;
        if (verifier is null || verifier.Length != saltLength + hashLength) return false;

        Span<byte> expected = stackalloc byte[saltLength + hashLength];
        verifier.ReadExactly(expected);
        Span<byte> actual = stackalloc byte[hashLength];
        Rfc2898DeriveBytes.Pbkdf2(password.AsSpan(), expected[..saltLength], actual, 600_000, HashAlgorithmName.SHA256);
        return CryptographicOperations.FixedTimeEquals(actual, expected[saltLength..]);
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
