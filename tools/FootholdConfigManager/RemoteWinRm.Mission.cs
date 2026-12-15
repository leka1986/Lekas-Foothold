namespace FootholdConfigManager;

internal static partial class RemoteWinRm
{
    internal const string MissionScript = Connect + """
        try {
            $operation = $request.operation
            $worker = {
                param([string]$SavedGames, [string]$OperationJson)
                $ErrorActionPreference = 'Stop'
                $operation = ConvertFrom-Json -InputObject $OperationJson
                $id = [Guid]::ParseExact($operation.id, 'N').ToString('N')
                if (!$operation.profile -or $operation.profile -in '.', '..' -or
                    $operation.profile.IndexOfAny([IO.Path]::GetInvalidFileNameChars()) -ge 0 -or
                    !$operation.name -or $operation.name.IndexOfAny([IO.Path]::GetInvalidFileNameChars()) -ge 0 -or
                    [IO.Path]::GetExtension($operation.name) -ne '.miz') {
                    throw 'Invalid mission target.'
                }
                $root = Get-Item -LiteralPath $SavedGames
                $profile = Get-Item -LiteralPath (Join-Path $root.FullName $operation.profile)
                $missions = Get-Item -LiteralPath (Join-Path $profile.FullName 'Missions')
                foreach ($directory in @($root, $profile, $missions)) {
                    if (!$directory.PSIsContainer -or ($directory.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                        throw 'Expected a physical Missions directory.'
                    }
                }
                $stage = Join-Path $missions.FullName ('.foothold-transfer-' + $id + '.tmp')
                $destination = Join-Path $missions.FullName $operation.name
                if ($operation.mode -eq 'stage') {
                    if (Test-Path -LiteralPath $destination) { return @{ status = 'exists' } }
                    $stream = [IO.File]::Open($stage, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
                    $stream.Dispose()
                    return @{ status = 'ready'; stage = $stage }
                }
                if (Test-Path -LiteralPath $stage) {
                    $item = Get-Item -LiteralPath $stage
                    if ($item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                        throw 'Expected a regular staging file.'
                    }
                }
                switch ($operation.mode) {
                    'cleanup' {
                        [IO.File]::Delete($stage)
                        return @{ status = 'cleaned' }
                    }
                    'verify' {
                        if ((Get-FileHash -LiteralPath $stage -Algorithm SHA256).Hash -cne $operation.sha256) {
                            return @{ status = 'corrupt' }
                        }
                        return @{ status = 'verified' }
                    }
                    'commit' {
                        if (Test-Path -LiteralPath $destination) { return @{ status = 'exists' } }
                        $held = [IO.File]::Open($stage, [IO.FileMode]::Open, [IO.FileAccess]::Read, ([IO.FileShare]::Read -bor [IO.FileShare]::Delete))
                        try {
                            if ((Get-FileHash -InputStream $held -Algorithm SHA256).Hash -cne $operation.sha256) {
                                return @{ status = 'corrupt' }
                            }
                            try { [IO.File]::Move($stage, $destination) }
                            catch {
                                if (Test-Path -LiteralPath $destination) { return @{ status = 'exists' } }
                                throw
                            }
                            if ((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash -cne $operation.sha256) {
                                return @{ status = 'uncertain' }
                            }
                            return @{ status = 'installed'; sha256 = $operation.sha256 }
                        }
                        finally { $held.Dispose() }
                    }
                    default { throw 'Unknown mission operation.' }
                }
            }
            $remoteOperation = @{
                mode = $operation.mode; id = $operation.id; profile = $operation.profile
                name = $operation.name; sha256 = $operation.sha256
            }
            $json = ConvertTo-Json -InputObject $remoteOperation -Compress
            $result = Invoke-Command -Session $session -ArgumentList ([string]$request.savedGames), $json -ScriptBlock $worker
            if ($result.status -eq 'ready') {
                # PowerShell's session file transfer streams the archive instead of sending it as one remoting argument.
                Copy-Item -LiteralPath ([string]$operation.localPath) -Destination $result.stage -ToSession $session -Force
                $remoteOperation.mode = 'verify'
                $json = ConvertTo-Json -InputObject $remoteOperation -Compress
                $result = Invoke-Command -Session $session -ArgumentList ([string]$request.savedGames), $json -ScriptBlock $worker
            }
            [Console]::WriteLine((ConvertTo-Json -InputObject @{ status = $result.status; sha256 = $result.sha256 } -Depth 4 -Compress))
        }
        catch { exit 12 }
        finally { Remove-PSSession -Session $session -ErrorAction SilentlyContinue }
        """;
}
