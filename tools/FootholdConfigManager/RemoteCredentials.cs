using System.Runtime.InteropServices;
using System.Security.Cryptography;
using System.Text;

namespace FootholdConfigManager;

internal static class RemoteCredentials
{
    private const int GenericCredential = 1;
    private const int LocalMachinePersistence = 2;
    private const int NotFound = 1168;
    private const int MaximumPasswordBytes = 2560;

    internal static string Target(string host, int port, bool useHttps, string user)
    {
        var identity = $"{host.Trim().ToUpperInvariant()}\n{port}\n{useHttps}\n{user.Trim().ToUpperInvariant()}";
        return "FootholdConfigManager/WinRM/" + Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(identity)));
    }

    internal static string? Read(string target)
    {
        if (!CredRead(target, GenericCredential, 0, out var pointer)) return null;
        try
        {
            var entry = Marshal.PtrToStructure<Credential>(pointer);
            if (entry.BlobSize is <= 0 or > MaximumPasswordBytes || entry.BlobSize % 2 != 0) return null;
            return Marshal.PtrToStringUni(entry.Blob, entry.BlobSize / 2);
        }
        finally { CredFree(pointer); }
    }

    internal static bool Remember(string target, string password)
    {
        if (password.Length is 0 or > MaximumPasswordBytes / 2) return false;
        var blob = Marshal.StringToCoTaskMemUni(password);
        try
        {
            var entry = new Credential
            {
                Type = GenericCredential,
                TargetName = target,
                Blob = blob,
                BlobSize = password.Length * sizeof(char),
                Persist = LocalMachinePersistence
            };
            return CredWrite(ref entry, 0);
        }
        finally { Marshal.ZeroFreeCoTaskMemUnicode(blob); }
    }

    internal static bool Forget(string target) =>
        CredDelete(target, GenericCredential, 0) || Marshal.GetLastWin32Error() == NotFound;

    [StructLayout(LayoutKind.Sequential, CharSet = CharSet.Unicode)]
    private struct Credential
    {
        internal int Flags, Type;
        internal string? TargetName, Comment;
        internal System.Runtime.InteropServices.ComTypes.FILETIME LastWritten;
        internal int BlobSize;
        internal IntPtr Blob;
        internal int Persist, AttributeCount;
        internal IntPtr Attributes;
        internal string? TargetAlias, UserName;
    }

    [DllImport("advapi32.dll", EntryPoint = "CredReadW", ExactSpelling = true, CharSet = CharSet.Unicode, SetLastError = true)]
    private static extern bool CredRead(string target, int type, int flags, out IntPtr entry);

    [DllImport("advapi32.dll", EntryPoint = "CredWriteW", ExactSpelling = true, CharSet = CharSet.Unicode, SetLastError = true)]
    private static extern bool CredWrite(ref Credential entry, int flags);

    [DllImport("advapi32.dll", EntryPoint = "CredDeleteW", ExactSpelling = true, CharSet = CharSet.Unicode, SetLastError = true)]
    private static extern bool CredDelete(string target, int type, int flags);

    [DllImport("advapi32.dll")]
    private static extern void CredFree(IntPtr entry);
}
