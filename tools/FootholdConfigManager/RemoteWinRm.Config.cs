namespace FootholdConfigManager;

internal static partial class RemoteWinRm
{
    internal const string ConfigScript = Connect + """
        try {
            $operation = ConvertTo-Json -InputObject $request.operation -Depth 4 -Compress
            $result = Invoke-Command -Session $session -ArgumentList ([string]$request.savedGames), $operation -ScriptBlock {
                param([string]$SavedGames, [string]$OperationJson)
                $ErrorActionPreference = 'Stop'
                $operation = ConvertFrom-Json -InputObject $OperationJson

                if (!$operation.profile -or $operation.profile -in '.', '..' -or
                    $operation.profile.IndexOfAny([IO.Path]::GetInvalidFileNameChars()) -ge 0 -or
                    $operation.file -cnotin $operation.configNames) {
                    throw 'Invalid config target.'
                }
                $root = Get-Item -LiteralPath $SavedGames
                $profile = Get-Item -LiteralPath (Join-Path $root.FullName $operation.profile)
                $missions = Get-Item -LiteralPath (Join-Path $profile.FullName 'Missions')
                $saves = Get-Item -LiteralPath (Join-Path $missions.FullName 'Saves')
                foreach ($directory in @($root, $profile, $missions, $saves)) {
                    if (!$directory.PSIsContainer -or ($directory.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                        throw 'Expected a physical Saved Games directory.'
                    }
                }
                $path = Join-Path $saves.FullName $operation.file
                $file = Get-Item -LiteralPath $path
                if ($file.PSIsContainer -or ($file.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                    throw 'Expected a regular config file.'
                }
                $sha256 = [Security.Cryptography.SHA256]::Create()
                function Get-Digest([byte[]]$Bytes) {
                    [BitConverter]::ToString($sha256.ComputeHash($Bytes)).Replace('-', '')
                }

                $managerLock = $null
                $source = $null
                $stage = $null
                $stageOwned = $false
                try {
                    if ($operation.mode -eq 'publish') {
                        $lockPath = $path + '.foothold.lock'
                        if ([IO.File]::Exists($lockPath) -and ([IO.File]::GetAttributes($lockPath) -band [IO.FileAttributes]::ReparsePoint)) {
                            throw 'Expected a regular lock file.'
                        }
                        $managerLock = [IO.FileStream]::new($lockPath, [IO.FileMode]::OpenOrCreate, [IO.FileAccess]::Write,
                            [IO.FileShare]::None, 4096, [IO.FileOptions]::DeleteOnClose)
                    }
                    $sharing = [IO.FileShare]::Read
                    if ($operation.mode -eq 'publish') { $sharing = $sharing -bor [IO.FileShare]::Delete }
                    $source = [IO.File]::Open($path, [IO.FileMode]::Open, [IO.FileAccess]::Read, $sharing)
                    if ($source.Length -gt 2097152) { throw 'Config exceeds the supported size.' }
                    $bytes = [byte[]]::new([int]$source.Length)
                    $offset = 0
                    while ($offset -lt $bytes.Length) {
                        $read = $source.Read($bytes, $offset, $bytes.Length - $offset)
                        if ($read -eq 0) { throw 'Config ended unexpectedly.' }
                        $offset += $read
                    }
                    $current = Get-Digest $bytes
                    if ($operation.mode -eq 'read') {
                        return [pscustomobject]@{ base64 = [Convert]::ToBase64String($bytes); sha256 = $current }
                    }
                    if ($operation.mode -ne 'publish') { throw 'Unknown config operation.' }
                    $incoming = [Convert]::FromBase64String([string]$operation.base64)
                    if ($incoming.Length -gt 2097152 -or (Get-Digest $incoming) -cne $operation.sha256) {
                        throw 'Uploaded config failed verification.'
                    }
                    if ($current -ceq $operation.sha256) { return [pscustomobject]@{ status = 'same'; sha256 = $current } }
                    if ($current -cne $operation.expected) { return [pscustomobject]@{ status = 'conflict' } }
                    $stage = Join-Path $saves.FullName ('.foothold-' + [Guid]::NewGuid().ToString('N') + '.tmp')
                    $backup = [NullString]::Value
                    $backupName = $null
                    if ($operation.createBackup) {
                        $backup = $path + '.foothold-' + [Guid]::NewGuid().ToString('N') + '.bak'
                        $backupName = [IO.Path]::GetFileName($backup)
                    }
                    $output = [IO.File]::Open($stage, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
                    $stageOwned = $true
                    try { $output.Write($incoming, 0, $incoming.Length); $output.Flush($true) }
                    finally { $output.Dispose() }
                    if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -cne $current) {
                        return [pscustomobject]@{ status = 'conflict' }
                    }
                    [IO.File]::Replace($stage, $path, $backup, $false)
                    $stageOwned = $false
                    if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -cne $operation.sha256 -or
                        ($operation.createBackup -and (Get-FileHash -LiteralPath $backup -Algorithm SHA256).Hash -cne $current)) {
                        return [pscustomobject]@{ status = 'uncertain'; backup = $backupName }
                    }
                    return [pscustomobject]@{ status = 'saved'; sha256 = $operation.sha256; backup = $backupName }
                }
                catch {
                    $failure = $_.Exception
                    while ($failure.InnerException) { $failure = $failure.InnerException }
                    if ($failure -is [IO.IOException] -and ($failure.HResult -band 65535) -in 32, 33) {
                        return [pscustomobject]@{ status = 'locked' }
                    }
                    throw
                }
                finally {
                    if ($source) { $source.Dispose() }
                    if ($managerLock) { $managerLock.Dispose() }
                    if ($stageOwned) { [IO.File]::Delete($stage) }
                    $sha256.Dispose()
                }
            }
            [Console]::WriteLine((ConvertTo-Json -InputObject $result -Depth 4 -Compress))
        }
        catch { exit 12 }
        finally { Remove-PSSession -Session $session -ErrorAction SilentlyContinue }
        """;
}
