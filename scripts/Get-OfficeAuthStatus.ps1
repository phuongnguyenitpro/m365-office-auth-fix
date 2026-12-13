. "$PSScriptRoot/Common.ps1"
Get-State | Format-Table -AutoSize
Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Office\ClickToRun\Configuration' -ErrorAction SilentlyContinue | Select-Object VersionToReport,ProductReleaseIds,Platform,UpdateChannel
Get-AppxPackage Microsoft.AAD.BrokerPlugin | Select-Object Name,Version,Status
