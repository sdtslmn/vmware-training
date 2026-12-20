# Snapshots and templates

## Goal

Manage snapshots, build templates and deploy from them in bulk.

## Snapshots

```powershell
# Take
New-Snapshot -VM 'app01' -Name "before-change-$(Get-Date -Format yyyy-MM-dd)" -Description 'Before change' -Memory:$false -Quiesce:$false

# List
Get-VM 'app01' | Get-Snapshot | Select Name, Created, SizeGB

# Revert
Set-VM -VM 'app01' -Snapshot (Get-Snapshot -VM 'app01' -Name 'before-change-2026-12-20') -Confirm:$false

# Remove
Get-Snapshot -VM 'app01' -Name 'before-change-2026-12-20' | Remove-Snapshot -Confirm:$false
```

Find the old ones across the whole environment:

```powershell
Get-VM | Get-Snapshot | Where-Object { $_.Created -lt (Get-Date).AddDays(-3) } |
    Select VM, Name, Created, SizeGB
```

The script `Get-OldSnapshots.ps1` reports them and can remove them with confirmation.

## Templates

Turn a prepared VM into a template:

```powershell
Stop-VMGuest -VM 'tpl-ubuntu-2204' -Confirm:$false
Set-VM -VM 'tpl-ubuntu-2204' -ToTemplate -Confirm:$false
Get-Template
```

Turn it back into a VM for patching:

```powershell
Set-Template -Template 'tpl-ubuntu-2204' -ToVM
```

## Deploy from a template

```powershell
New-VM -Name 'web03' -Template (Get-Template 'tpl-ubuntu-2204') `
       -VMHost (Get-VMHost 'esx01.lab.local') -Datastore (Get-Datastore 'nfs01') `
       -OSCustomizationSpec (Get-OSCustomizationSpec 'linux-lab')
```

Without a customization spec the clone keeps the template's name and network identity.

## Bulk deployment

`New-VMFromTemplate.ps1` reads a CSV (name, host, datastore, network, optional CPU and memory), checks that each name is free, and deploys with `-WhatIf` support. A sample CSV is in the repository.

## Check

`Get-VM 'web03' | Select Name, PowerState, NumCpu, MemoryGB` and confirm the guest has the expected name and IP.
