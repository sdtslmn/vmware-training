# Hosts and clusters

## Goal

Inspect hosts, control maintenance mode, set NTP and manage cluster settings.

## Look at hosts

```powershell
Get-VMHost | Select Name, ConnectionState, PowerState, Version, Build, NumCpu, CpuUsageMhz, MemoryUsageGB, MemoryTotalGB
Get-VMHost 'esx01.lab.local' | Get-VMHostNetworkAdapter | Select Name, IP, PortGroupName, VMotionEnabled
```

## Maintenance mode

```powershell
Set-VMHost -VMHost 'esx01.lab.local' -State Maintenance -Evacuate:$true
# ... do the work ...
Set-VMHost -VMHost 'esx01.lab.local' -State Connected
```

`-Evacuate` moves powered-on VMs away when DRS is fully automated. Otherwise move them first, or the call waits.

## Services and time

Wrong time is a classic source of strange problems. Check and set NTP:

```powershell
$esx = Get-VMHost 'esx01.lab.local'
Get-VMHostNtpServer -VMHost $esx
Add-VMHostNtpServer -VMHost $esx -NtpServer 'pool.ntp.org'
Get-VMHostService -VMHost $esx | Where-Object Key -eq 'ntpd' | Set-VMHostService -Policy On
Get-VMHostService -VMHost $esx | Where-Object Key -eq 'ntpd' | Start-VMHostService
```

Use your own NTP servers in production. The script `Set-HostNtp.ps1` does this for all hosts in a cluster with `-WhatIf`.

## Cluster settings

```powershell
Get-Cluster 'Lab-Cluster' | Select Name, HAEnabled, DrsEnabled, DrsAutomationLevel, HAAdmissionControlEnabled
Set-Cluster -Cluster 'Lab-Cluster' -DrsEnabled:$true -DrsAutomationLevel PartiallyAutomated -Confirm:$false
```

## ESXCLI through PowerCLI

Some settings are only available through ESXCLI. PowerCLI can call it without an SSH login.

```powershell
$cli = Get-EsxCli -VMHost 'esx01.lab.local' -V2
$cli.system.version.get.Invoke()
```

## Back up host configuration

```powershell
Get-VMHostFirmware -VMHost 'esx01.lab.local' -BackupConfiguration -DestinationPath 'C:\backup\hosts'
```

`Backup-HostConfig.ps1` does this for every host.

## Check

Run `Get-VMHost | Select Name, ConnectionState, Version` and confirm every host is `Connected` and on the expected build.
