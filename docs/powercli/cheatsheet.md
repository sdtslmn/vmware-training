# PowerCLI cheat sheet

## Connect

```powershell
Connect-VIServer -Server <vcenter> -Credential (Get-Credential)
Disconnect-VIServer -Server * -Confirm:$false
```

## Read

```powershell
Get-VM | Select Name, PowerState, NumCpu, MemoryGB
Get-VMHost | Select Name, ConnectionState, Version, Build
Get-Datastore | Select Name, CapacityGB, FreeSpaceGB
Get-Cluster | Select Name, HAEnabled, DrsEnabled
Get-Template
Get-VM | Get-Snapshot
Get-VM | Get-NetworkAdapter | Select Parent, NetworkName
```

## Power

```powershell
Start-VM -VM <name>
Stop-VMGuest -VM <name> -Confirm:$false
Restart-VMGuest -VM <name> -Confirm:$false
Stop-VM -VM <name> -Confirm:$false        # hard
```

## Change

```powershell
Set-VM -VM <name> -NumCpu 4 -MemoryGB 8 -Confirm:$false
New-HardDisk -VM <name> -CapacityGB 50 -StorageFormat Thin
Move-VM -VM <name> -Destination <host or datastore>
New-Snapshot -VM <name> -Name <snap>
Get-Snapshot -VM <name> | Remove-Snapshot -Confirm:$false
```

## Host

```powershell
Set-VMHost -VMHost <host> -State Maintenance -Evacuate:$true
Set-VMHost -VMHost <host> -State Connected
Get-VMHost <host> | Get-VMHostService
```

## PowerShell habits

| Task | Syntax |
|---|---|
| Filter | `Where-Object { $_.PowerState -eq 'PoweredOn' }` |
| Choose columns | `Select-Object Name, MemoryGB` |
| Sort | `Sort-Object MemoryGB -Descending` |
| Group | `Group-Object PowerState` |
| Count | `Measure-Object` |
| Export | `Export-Csv .\file.csv -NoTypeInformation` |
| Dry run | `-WhatIf` |
| Help | `Get-Help <cmdlet> -Examples` |
