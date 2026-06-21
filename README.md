# Microsoft Phone Link Connection Troubleshooter

PowerShell 5.1 diagnostics and guarded repair tooling created by **Dewald Pretorius**.

`Troubleshooter.ps1` collects pairing, Bluetooth, notification, permission, and connectivity evidence. `Repair.ps1` adds `Diagnose`, protected `ResetCache`, `RestartService`, and `FlushDns` actions.

```powershell
.\Repair.ps1 -Action Diagnose
.\Repair.ps1 -Action ResetCache -WhatIf
.\Repair.ps1 -Action RestartService -Confirm
```

Phone Link must be closed before cache reset. Existing cache data is moved to a timestamped backup. Service repair verifies that `PhoneSvc` returns to `Running` and normally requires elevation. Source-reviewed; not runtime-tested on every Phone Link or Android/iOS combination.
