[CmdletBinding(SupportsShouldProcess)]
param([Parameter(Mandatory=$true)][string]$BackupPath)
. "$PSScriptRoot/Common.ps1"
Assert-OfficeClosed
$b = Get-Content -LiteralPath $BackupPath -Raw | ConvertFrom-Json
if ($b.Version -ne 1 -or $b.Sid -ne $Sid -or $b.Computer -ne $env:COMPUTERNAME -or $b.SubKey -ne $SubKey -or @($b.Values).Count -ne $Names.Count) { throw 'Backup does not match this user/computer/key.' }
foreach ($n in $Names) {
 $v = @($b.Values | Where-Object Name -eq $n)
 if ($v.Count -ne 1 -or $v[0].Exists -isnot [bool]) { throw 'Invalid backup.' }
 if ($v[0].Exists -and $v[0].Kind -notin @('DWord','QWord','String','ExpandString','MultiString','Binary')) { throw 'Invalid type.' }
}
if ($PSCmdlet.ShouldProcess('Current user Office browser emulation','Restore saved values')) {
 $k = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($SubKey)
 try { foreach ($n in $Names) {
  $v = $b.Values | Where-Object Name -eq $n
  if (-not $v.Exists) { $k.DeleteValue($n,$false) } else {
   $value = switch ($v.Kind) {
    DWord { [int]$v.Value }; QWord { [long]$v.Value }; Binary { ,([byte[]]$v.Value) }; MultiString { ,([string[]]$v.Value) }; default { [string]$v.Value }
   }
   $k.SetValue($n,$value,[Microsoft.Win32.RegistryValueKind]$v.Kind)
  }
  Write-Output "Restored: $n"
 } } finally { $k.Dispose() }
 Get-State
}
