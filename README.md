# Microsoft 365 Office Auth Fix | PhuongIT Community Edition
[Tiếng Việt](README.vi.md) · v1.0.0 (candidate)

Community workaround for incident OP1589375 (12 December 2026). Microsoft Service Health reported repeated sign-in prompts and script errors, No Active Packages and possible HTTP 504. A local test reported by PhuongIT showed recovery after applying the supplied REG file. This is not an official fix or proof of root cause; recovery may have coincided with service restoration.

## Option 1 – Direct REG import (quick method)

1. Save your work and close all Office applications.
2. **Back up the Registry before importing.** Open PowerShell in the source directory as the affected user:
   ```powershell
   .\scripts\Backup-OfficeRegistry.ps1 -BackupPath "$env:LOCALAPPDATA\PhuongIT\OfficeAuth\original.json"
   ```
   Verify the backup succeeded; never overwrite the original backup. Stop if backup fails.
3. Open the `registry` folder, double-click [Fix_Office_SignIn_IE11.reg](registry/Fix_Office_SignIn_IE11.reg), and confirm Yes to import under the affected user account.
4. **Reboot the computer.**
5. Reopen Office, sign in again and verify File > Account.

This is a temporary workaround, not an official fix. Use the original backup for rollback.

## Option 2 – PowerShell method
Save work, close Office, and run Windows PowerShell as the affected user (not SYSTEM or another administrator). Prefer the backup-aware script:
```powershell
.\scripts\Apply-OfficeAuthFix.ps1 -BackupPath "$env:LOCALAPPDATA\PhuongIT\OfficeAuth\original.json" -WhatIf
.\scripts\Apply-OfficeAuthFix.ps1 -BackupPath "$env:LOCALAPPDATA\PhuongIT\OfficeAuth\original.json"
.\scripts\Get-OfficeAuthStatus.ps1
```
Reopen Office, sign in and check File > Account. Keep the original backup; do not overwrite it. For manual REG import, run Backup-OfficeRegistry.ps1 with the same BackupPath first. The included REG is generated from the documented settings; credit MTn for the original workaround.

## Rollback
Close Office, then run:
```powershell
.\scripts\Restore-OfficeRegistry.ps1 -BackupPath "$env:LOCALAPPDATA\PhuongIT\OfficeAuth\original.json"
```
Restores the eight values and removes those previously absent; an empty key may remain. Do not use an unconditional removal file because it can destroy prior settings. If other changes were made since backup, review before restoring.

## Scope and safety
HKCU, eight executable names, DWORD 11001 (0x2AF9), IE11 document mode, not Chromium Edge. No licensing bypass, WAM/MFA disabling or update removal. Scripts are unsigned and have not been executed on Windows. Pilot before broad use. See [test status](docs/TEST-RESULTS.md).

Source: [Microsoft 365 Service Health](https://admin.microsoft.com/#/servicehealth), incident OP1589375 (tenant access required). [Browser emulation documentation](https://learn.microsoft.com/en-us/previous-versions/windows/internet-explorer/ie-developer/general-info/ee330730(v=vs.85)).
