param([Parameter(Mandatory=$true)][string]$BackupPath)
. "$PSScriptRoot/Common.ps1"
$BackupPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($BackupPath)
if (Test-Path -LiteralPath $BackupPath) { throw 'Backup already exists; never overwrite original.' }
$state = @(Get-State)
$parent = Split-Path -Parent $BackupPath
New-Item -ItemType Directory -Path $parent -Force | Out-Null
$data = [pscustomobject]@{Version=1; Sid=$Sid; Computer=$env:COMPUTERNAME; SubKey=$SubKey; Values=$state}
# CreateNew prevents accidental overwrite, including concurrent runs.
$stream = [IO.File]::Open($BackupPath,[IO.FileMode]::CreateNew)
try { $writer = New-Object IO.StreamWriter($stream); try { $writer.Write(($data | ConvertTo-Json -Depth 8)) } finally { $writer.Dispose() } } finally { $stream.Dispose() }
Write-Output "Backup: $BackupPath"
