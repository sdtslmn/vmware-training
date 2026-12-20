# Monitoring, alarms and logs

## Alarms

vCenter ships with alarm definitions for hosts, datastores, VMs and services. Alarms turn yellow or red, and can send e-mail, SNMP traps or run a script.

- Review the default alarms once. Disable the ones you do not act on, and add actions to the ones you do.
- Set alarm actions at the top of the inventory so they apply everywhere.
- Acknowledge an alarm to say someone is looking at it. Reset it only after the cause is fixed.

```powershell
.\Get-AlarmReport.ps1 -Server vcsa01.lab.local
.\Get-VCenterEventReport.ps1 -Server vcsa01.lab.local -Hours 24 -Type Error,Warning
```

## Events and tasks

Every action creates a task and events. When someone asks "who powered off that VM", the events for the VM have the answer, with user name and time.

## Logs

| Source | Location |
|---|---|
| ESXi | `/var/log/vmkernel.log`, `hostd.log`, `vpxa.log`, `vobd.log` |
| vCenter appliance | `/var/log/vmware/` with one folder per service |
| VM | `vmware.log` in the VM folder |

Send host logs to a syslog server so they survive a reboot or failure. Use `Set-HostSyslog.ps1` and the [security report](security-hardening.md) to check that every host has a target.

## What to watch daily and weekly

| Interval | Check |
|---|---|
| Daily | Alarms, host connection state, datastore free space, failed tasks |
| Weekly | Snapshots older than 3 days, Tools status, capacity trend, backup success |
| Monthly | Patches, licence expiry, certificate expiry, unused VMs |

`Invoke-WeeklyHealthCheck.ps1` collects most of the weekly list into one HTML report.

## Exercise

Change one alarm to send an e-mail to you, trigger it in the lab (for example by filling a small datastore past the threshold), and check that the message arrives.

## Official docs

Search Broadcom TechDocs for "vSphere Monitoring and Performance".
