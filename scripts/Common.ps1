$ErrorActionPreference = 'Stop'
$SubKey = 'Software\Microsoft\Internet Explorer\Main\FeatureControl\FEATURE_BROWSER_EMULATION'
$Names = @('WINWORD.EXE','EXCEL.EXE','POWERPNT.EXE','OUTLOOK.EXE','ONENOTE.EXE','MSACCESS.EXE','MSOSYNC.EXE','OfficeClickToRun.exe')
$Sid = [Security.Principal.WindowsIdentity]::GetCurrent().User.Value
if ($Sid -eq 'S-1-5-18') { throw 'Run as affected interactive user, not SYSTEM.' }
function Get-State {
 $k = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey($SubKey)
 try {
 foreach ($n in $Names) {
  $exists = $null -ne $k -and $k.GetValueNames() -contains $n
  $kind = $null; $value = $null
  if ($exists) {
   $kind = $k.GetValueKind($n).ToString()
   if ($kind -notin @('DWord','QWord','String','ExpandString','MultiString','Binary')) { throw "Unsupported registry type: $kind" }
   $value = $k.GetValue($n,$null,[Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)
  }
  [pscustomobject]@{Name=$n; Exists=$exists; Kind=$kind; Value=$value}
 }
 } finally { if ($k) { $k.Dispose() } }
}
function Assert-OfficeClosed {
 if (Get-Process -Name WINWORD,EXCEL,POWERPNT,OUTLOOK,ONENOTE,MSACCESS,MSOSYNC -ErrorAction SilentlyContinue | Where-Object SessionId -eq (Get-Process -Id $PID).SessionId) { throw 'Save work and close Office applications first.' }
}
