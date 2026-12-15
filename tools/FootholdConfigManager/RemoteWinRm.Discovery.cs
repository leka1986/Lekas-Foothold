namespace FootholdConfigManager;

internal static partial class RemoteWinRm
{
    private const string Connect = """
        $ErrorActionPreference = 'Stop'
        $ProgressPreference = 'SilentlyContinue'
        [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
        $reader = [IO.StreamReader]::new([Console]::OpenStandardInput(), [Text.Encoding]::UTF8)
        try { $request = $reader.ReadToEnd() | ConvertFrom-Json } finally { $reader.Dispose() }
        $session = $null
        try {
            $secret = ConvertTo-SecureString -String ([string]$request.password) -AsPlainText -Force
            $credential = [PSCredential]::new([string]$request.user, $secret)
            $options = New-PSSessionOption -OpenTimeout 12000 -OperationTimeout 20000 -CancelTimeout 3000
            $session = New-PSSession -ComputerName ([string]$request.host) -Port ([int]$request.port) -UseSSL:($request.useHttps -ne $false) -Authentication Negotiate -Credential $credential -SessionOption $options
        }
        catch { exit 11 }
        finally {
            $request.password = $null
            $credential = $null
            if ($secret) { $secret.Dispose() }
        }
        """ + "\n";

    internal const string DiscoveryScript = Connect + """
        try {
            $configNames = ConvertTo-Json -InputObject $request.operation.configFiles -Compress
            $profiles = @(Invoke-Command -Session $session -ArgumentList ([string]$request.savedGames), $configNames, ([string]$request.operation.savedGamesFolderId) -ScriptBlock {
                param([string]$SavedGames, [string]$ConfigNamesJson, [string]$SavedGamesFolderId)
                $ErrorActionPreference = 'Stop'
                $supportedConfigNames = ConvertFrom-Json -InputObject $ConfigNamesJson

                # Enumerate only direct profile children. Do not follow junctions out of the selected tree.
                function Find-FootholdProfiles([IO.DirectoryInfo]$Root) {
                    $directories = @([IO.Directory]::EnumerateDirectories($Root.FullName) | Select-Object -First 257)
                    if ($directories.Count -gt 256) { throw 'Choose a more specific Saved Games folder.' }
                    foreach ($directory in $directories) {
                        $profile = [IO.DirectoryInfo]::new($directory)
                        if ($profile.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
                        $missions = [IO.DirectoryInfo]::new((Join-Path $directory 'Missions'))
                        if (!$missions.Exists -or ($missions.Attributes -band [IO.FileAttributes]::ReparsePoint)) { continue }
                        $saves = [IO.DirectoryInfo]::new((Join-Path $missions.FullName 'Saves'))
                        if (!$saves.Exists -or ($saves.Attributes -band [IO.FileAttributes]::ReparsePoint)) { continue }
                        $configs = @(foreach ($name in $SupportedConfigNames) {
                            $file = [IO.FileInfo]::new((Join-Path $saves.FullName $name))
                            if ($file.Exists -and !($file.Attributes -band [IO.FileAttributes]::ReparsePoint)) { $name }
                        })
                        if ($configs.Count) {
                            [pscustomobject]@{ name = $profile.Name; configFiles = $configs; savedGames = $Root.FullName }
                        }
                    }
                }

                if ($SavedGames) {
                    $root = Get-Item -LiteralPath $SavedGames
                    if (!$root.PSIsContainer -or ($root.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                        throw 'Choose a physical Saved Games folder.'
                    }
                    Find-FootholdProfiles $root
                    return
                }

                $knownPath = $null
                try {
                    $knownPath = [Microsoft.Win32.Registry]::GetValue(
                        'HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\User Shell Folders',
                        $SavedGamesFolderId, $null)
                }
                catch [System.Security.SecurityException], [UnauthorizedAccessException] {
                    # The shell-folder override is optional. Fall back to the standard profile location.
                }
                $accountRoot = [Environment]::ExpandEnvironmentVariables([string]$knownPath)
                if ($accountRoot -notmatch '^[A-Za-z]:[\\/]') {
                    $accountRoot = Join-Path $env:USERPROFILE 'Saved Games'
                }
                $root = Get-Item -LiteralPath $accountRoot -ErrorAction SilentlyContinue
                if ($root.PSIsContainer -and !($root.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                    $accountProfiles = @(Find-FootholdProfiles $root)
                    if ($accountProfiles.Count) { $accountProfiles; return }
                }

                # DCS may run under a different Windows account. Check only standard sibling profile folders.
                $profileFolders = @(Get-ChildItem -LiteralPath (Split-Path -Parent $env:USERPROFILE) -Directory -ErrorAction SilentlyContinue | Select-Object -First 65)
                if ($profileFolders.Count -gt 64) { throw 'Choose a Saved Games folder to scan.' }
                foreach ($folder in $profileFolders) {
                    if ($folder.FullName -eq $env:USERPROFILE -or ($folder.Attributes -band [IO.FileAttributes]::ReparsePoint)) { continue }
                    $other = Get-Item -LiteralPath (Join-Path $folder.FullName 'Saved Games') -ErrorAction SilentlyContinue
                    if (!$other.PSIsContainer -or ($other.Attributes -band [IO.FileAttributes]::ReparsePoint) -or $other.FullName -eq $accountRoot) { continue }
                    try { Find-FootholdProfiles $other }
                    catch [UnauthorizedAccessException], [IO.DirectoryNotFoundException] { continue }
                }
            })
            $results = @($profiles | Sort-Object Name | ForEach-Object {
                [pscustomobject]@{ name = $_.name; configFiles = @($_.configFiles); savedGames = $_.savedGames }
            })
            [Console]::WriteLine((ConvertTo-Json -InputObject $results -Depth 4 -Compress))
        }
        catch { exit 12 }
        finally { Remove-PSSession -Session $session -ErrorAction SilentlyContinue }
        """;
}
