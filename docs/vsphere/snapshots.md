# Snapshots

## Goal

Use snapshots safely for short-term rollback, and know why they are not backups.

## What a snapshot does

A snapshot freezes the VM's disk state. New writes go to a separate delta disk. Reverting throws the delta away. Deleting the snapshot merges the delta back into the base disk.

```mermaid
flowchart LR
    BASE[Base disk, read only] --> D1[Delta disk, new writes]
    D1 --> VM[Running VM]
```

## Why they are not backups

- The snapshot lives on the same datastore as the VM. If the datastore is lost, both are lost.
- Long chains slow the VM down and grow without limit.
- Deleting a large snapshot can take a long time and a lot of space.

## Good practice

- Take one before a change, delete it as soon as the change is verified. Hours or days, not weeks.
- Keep at most a few per VM.
- Name them with a date and a reason.
- Do not include memory unless you need to return to the running state.
- Check free datastore space before you take or delete one.

## Steps

1. Right-click the VM, **Snapshots → Take Snapshot**.
2. Name it, add a description, choose whether to include memory and quiesce the guest file system.
3. To go back: **Snapshots → Manage Snapshots**, select one and choose **Revert**.
4. When done: **Delete** the snapshot, or **Delete All Snapshots**.

## Same in PowerCLI

```powershell
New-Snapshot -VM 'test01' -Name 'before-patch-2026-12-20' -Description 'Before monthly patching'
Get-VM 'test01' | Get-Snapshot
Get-VM 'test01' | Get-Snapshot -Name 'before-patch-2026-12-20' | Remove-Snapshot -Confirm:$false
```

The script [`Get-OldSnapshots.ps1`](../scripts/index.md) reports snapshots older than a number of days. See [PowerCLI snapshots and templates](../powercli/06-snapshots-templates.md).

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "Using Snapshots To Manage Virtual Machines".
