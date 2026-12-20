# VM lifecycle

## Goal

Create, change, power control and remove VMs from PowerShell.

!!! warning "These commands change things"
    Practise in a lab. Add `-WhatIf` where the cmdlet supports it.

## Create

```powershell
New-VM -Name 'app01' -VMHost (Get-VMHost 'esx01.lab.local') -Datastore (Get-Datastore 'nfs01') `
       -NumCpu 2 -MemoryGB 4 -DiskGB 40 -DiskStorageFormat Thin `
       -NetworkName 'VM-Servers' -GuestId 'ubuntu64Guest' -CD
```

Find valid `-GuestId` values in the cmdlet reference. For repeatable deployments use a template, see [snapshots and templates](06-snapshots-templates.md).

## Power control

| Task | Cmdlet | Note |
|---|---|---|
| Start | `Start-VM` | |
| Clean shutdown | `Stop-VMGuest` | Needs VMware Tools. Prefer this. |
| Clean reboot | `Restart-VMGuest` | Needs VMware Tools |
| Hard power off | `Stop-VM` | Like pulling the plug. Last resort. |
| Hard reset | `Restart-VM` | Same warning |

```powershell
Start-VM -VM 'app01'
Stop-VMGuest -VM 'app01' -Confirm:$false
```

## Change hardware

```powershell
Set-VM -VM 'app01' -NumCpu 4 -MemoryGB 8 -Confirm:$false    # VM usually must be powered off
Get-HardDisk -VM 'app01' | Set-HardDisk -CapacityGB 60 -Confirm:$false   # disks can only grow
New-HardDisk -VM 'app01' -CapacityGB 100 -StorageFormat Thin
Get-NetworkAdapter -VM 'app01' | Set-NetworkAdapter -NetworkName 'VM-DMZ' -Confirm:$false
```

Growing a disk in vSphere does not grow the file system. Extend the partition inside the guest as well.

## Move

```powershell
Move-VM -VM 'app01' -Destination (Get-VMHost 'esx02.lab.local')          # vMotion
Move-VM -VM 'app01' -Datastore (Get-Datastore 'nfs02')                    # Storage vMotion
Move-VM -VM 'app01' -InventoryLocation (Get-Folder 'App VMs')             # folder only
```

## Run a command inside the guest

```powershell
Invoke-VMScript -VM 'app01' -ScriptText 'hostname' -GuestCredential (Get-Credential)
```

This needs VMware Tools running and guest credentials.

## Remove

```powershell
Stop-VMGuest -VM 'app01' -Confirm:$false
Remove-VM -VM 'app01' -DeletePermanently -WhatIf     # look first
Remove-VM -VM 'app01' -DeletePermanently -Confirm
```

`Remove-VM` without `-DeletePermanently` only takes the VM out of inventory and leaves its files on the datastore.

## Script

`Invoke-VMPowerAction.ps1` in the [script library](../scripts/index.md) starts, shuts down or restarts VMs from a name list or a CSV with `-WhatIf` support.

## Check

After each change, run `Get-VM 'app01' | Select Name, PowerState, NumCpu, MemoryGB` and confirm.
