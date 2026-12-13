[CmdletBinding(SupportsShouldProcess)]
param([Parameter(Mandatory=$true)][string]$BackupPath)
. "$PSScriptRoot/Common.ps1"
Assert-OfficeClosed
if ($PSCmdlet.ShouldProcess('Current user Office browser emulation','Backup and set eight DWORD values to 11001')) {
 & "$PSScriptRoot/Backup-OfficeRegistry.ps1" -BackupPath $BackupPath
 $k = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($SubKey)
 try { foreach ($n in $Names) { $k.SetValue($n,11001,[Microsoft.Win32.RegistryValueKind]::DWord); Write-Output "Applied: $n" } } finally { $k.Dispose() }
 Get-State
}
