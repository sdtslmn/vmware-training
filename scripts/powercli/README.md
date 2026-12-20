# PowerCLI scripts

38 scripts for the training site, listed with descriptions in `docs/scripts/index.md`. Read that page first.

Requirements: PowerShell 7 and `Install-Module VCF.PowerCLI -Scope CurrentUser`. VCF.PowerCLI is the current name of PowerCLI. The old `VMware.PowerCLI` module is deprecated, and installing both can cause conflicts.

Quick start:

```powershell
Get-Help .\Get-OldSnapshots.ps1 -Full
.\Get-OldSnapshots.ps1 -Server vcsa01.lab.local -OlderThanDays 7
.\Get-OldSnapshots.ps1 -Server vcsa01.lab.local -OlderThanDays 14 -Remove -WhatIf
```

Rules every script follows:

- No passwords in files. Credentials come from `-Credential`, a prompt, or an existing session.
- Anything that changes the environment supports `-WhatIf` and `-Confirm`.
- Reports are read-only.
- Test in a lab first.
