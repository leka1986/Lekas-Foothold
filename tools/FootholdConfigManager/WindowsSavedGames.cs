using System.Runtime.InteropServices;

namespace FootholdConfigManager;

internal static class WindowsSavedGames
{
    internal static readonly Guid SavedGamesId = new("4C5C32FF-BB9D-43B0-B5B4-2D72E54EAAA4");
    private static readonly Guid DownloadsId = new("374DE290-123F-4565-9164-39C4925E467B");
    private const uint DontVerify = 0x00004000;

    internal static string LegacyDirectory =>
        Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.UserProfile), "Saved Games");

    internal static string Directory { get; } = ResolveDirectory(SavedGamesId, LegacyDirectory);
    internal static string DownloadsDirectory => ResolveDirectory(DownloadsId,
        Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.UserProfile), "Downloads"));

    private static string ResolveDirectory(Guid id, string fallback)
    {
        var result = SHGetKnownFolderPath(in id, DontVerify, IntPtr.Zero, out var address);
        try
        {
            return result >= 0 && Marshal.PtrToStringUni(address) is { Length: > 0 } path
                ? path
                : fallback;
        }
        finally
        {
            Marshal.FreeCoTaskMem(address);
        }
    }

    [DllImport("shell32.dll", ExactSpelling = true)]
    private static extern int SHGetKnownFolderPath(in Guid folderId, uint flags, IntPtr token, out IntPtr path);
}
