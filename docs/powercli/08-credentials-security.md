# Credentials and security

## Goal

Use PowerCLI without leaving passwords in scripts, and with the least access you need.

## Never do this

```powershell
# Wrong: a password in a script ends up in Git, logs and shell history
Connect-VIServer -Server vcsa01 -User administrator@vsphere.local -Password 'MyPassword'
```

Anything saved in a script or a repository should be treated as public.

## Interactive use

```powershell
$cred = Get-Credential
Connect-VIServer -Server vcsa01.lab.local -Credential $cred
```

## Unattended use

Scheduled scripts need a stored secret. Choose one:

| Method | Notes |
|---|---|
| PowerShell SecretManagement with SecretStore | Cross-platform, secrets in an encrypted local vault |
| A secrets vault (Key Vault, HashiCorp Vault, a PAM tool) | Best for teams |
| `Export-Clixml` of a credential | On Windows, protected by DPAPI and only readable by the same user on the same machine. On Linux and macOS it is not encrypted the same way, so do not use it there. |

SecretManagement example:

```powershell
Install-Module Microsoft.PowerShell.SecretManagement, Microsoft.PowerShell.SecretStore -Scope CurrentUser
Register-SecretVault -Name LabVault -ModuleName Microsoft.PowerShell.SecretStore
Set-Secret -Name 'vcenter-svc' -Secret (Get-Credential)

$cred = Get-Secret -Name 'vcenter-svc'
Connect-VIServer -Server vcsa01.lab.local -Credential $cred
```

## Least privilege

- Create a service account for each job, for example `svc-vm-report`.
- Give reporting accounts the **Read-only** role.
- Build a custom role for jobs that change things, with only the privileges they need.
- Assign on the smallest object that works, for example one folder.

## Certificates

Keep certificate checking on in production. `Set-PowerCLIConfiguration -InvalidCertificateAction Ignore` hides man-in-the-middle problems.

## Logging

Write what a change script did, who ran it and when, to a log. vCenter also records tasks and events under the account used.

```powershell
Start-Transcript -Path ".\logs\run-$(Get-Date -Format yyyyMMdd-HHmm).log"
# ... script ...
Stop-Transcript
```

## Checklist

- [ ] No passwords or tokens in scripts, CSV files or the repository
- [ ] A separate account per job, with a limited role
- [ ] Certificate checking on in production
- [ ] Changes support `-WhatIf` and are logged
- [ ] Credentials rotated on a schedule
