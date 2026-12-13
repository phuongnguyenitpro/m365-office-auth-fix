# Hướng dẫn xử lý tạm lỗi Office – PhuongIT Community Edition

**OP1589375 – 12/12/2026.** Microsoft xác nhận suy giảm dịch vụ. Triệu chứng: Unlicensed Product, đăng nhập lặp lại, Script Error 'Diag' is undefined (Line 232, Char 3), No Active Packages, HTTP 504. Không phải mọi lỗi trên đều được xử lý bằng Registry.

PhuongIT báo cáo đã thử thành công file REG của MTn. Chưa xác nhận nguyên nhân gốc hoặc liên hệ với Windows Update. IE11 Edge Mode là chế độ tài liệu MSHTML, không phải Edge Chromium.

## Thực hiện
1. Lưu tài liệu, đóng Office. Mở PowerShell bằng chính tài khoản bị lỗi.
2. Chạy lệnh backup và apply dưới đây (bỏ -WhatIf sau khi kiểm tra).
```powershell
.\scripts\Apply-OfficeAuthFix.ps1 -BackupPath "$env:LOCALAPPDATA\PhuongIT\OfficeAuth\original.json" -WhatIf
.\scripts\Apply-OfficeAuthFix.ps1 -BackupPath "$env:LOCALAPPDATA\PhuongIT\OfficeAuth\original.json"
.\scripts\Get-OfficeAuthStatus.ps1
```
3. Mở lại Office, đăng nhập, kiểm tra File > Account. Nếu không thành công, kiểm tra Service Health và liên hệ IT.
4. Hoàn tác khi cần bằng Restore-OfficeRegistry.ps1 với cùng BackupPath. Không ghi đè backup gốc.

Nếu dùng file REG trực tiếp, chạy Backup-OfficeRegistry.ps1 trước với tham số BackupPath như trên. Không chạy dưới SYSTEM. Không tắt WAM/MFA, không gỡ bản vá. Script mới chưa được chạy thử Windows. Chỉ triển khai pilot.

Nguồn: https://admin.microsoft.com/#/servicehealth (OP1589375). Xem thêm [README tiếng Anh](README.md).
