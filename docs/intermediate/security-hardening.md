# Security hardening

Start from the vendor's security configuration guidance for your vSphere version, and apply the items that fit your environment. Search the Broadcom site for the "vSphere Security Configuration Guide" or the current hardening documentation.

## Host basics

| Area | Good practice |
|---|---|
| Access | SSH and the ESXi Shell off, except during work. Lockdown mode on where possible |
| Time | NTP on every host and vCenter |
| Logging | Remote syslog on every host |
| Accounts | Use vCenter roles and directory accounts, not local root |
| Firewall | Only the services you need, with allowed IP lists where supported |
| Boot | Secure Boot and TPM where the hardware supports them |

## vCenter and identity

- Connect to a directory service, and use groups, not named users, for roles.
- Use the least privilege rule. Create custom roles instead of using Administrator for daily work.
- Enable MFA or a modern identity provider, if your version supports it.
- Replace default certificates with ones from your CA, and watch expiry dates.

## VM

- Remove unused devices (floppy, CD, serial ports).
- Keep VMware Tools up to date.
- Use encryption where data needs it. Plan key management first.

## Check it with scripts

```powershell
.\Get-HostSecurityReport.ps1 -Server vcsa01.lab.local
.\Set-HostSyslog.ps1 -Server vcsa01.lab.local -SyslogHost udp://loghost.lab.local:514 -WhatIf
.\Get-VCenterSessionReport.ps1 -Server vcsa01.lab.local
.\Export-VCenterPermissions.ps1 -Server vcsa01.lab.local -OutputPath C:\Reports
```

Run these on a schedule, and keep each report so you can show changes over time.

## Exercise

Run the host security report, fix every item it flags in your lab, and run it again.

## Official docs

Search Broadcom TechDocs for "vSphere Security".
