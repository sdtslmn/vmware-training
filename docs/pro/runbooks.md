# Operations runbooks

A runbook is a short, step-by-step page for a repeated job, written so that a tired person can follow it at night.

## Format

Use the same layout every time:

1. **Purpose**: one sentence
2. **When**: trigger or schedule
3. **Prerequisites**: access, approvals, backups
4. **Steps**: numbered, one action each, with the expected result
5. **Rollback**: how to undo each risky step
6. **Verify**: how you know it worked
7. **Owner and last review date**

## Starter set

| Runbook | Scripts that help |
|---|---|
| Daily health check | `Invoke-WeeklyHealthCheck.ps1`, `Get-AlarmReport.ps1` |
| Patch a host | `Set-HostMaintenance.ps1`, `Get-HostHealthReport.ps1` |
| Add a VM from template | `New-VMFromTemplate.ps1` |
| Expand a datastore | `Get-DatastoreReport.ps1` |
| Clean up snapshots | `Get-OldSnapshots.ps1` |
| Before a change window | `New-VMSnapshotBulk.ps1` |
| Move VMs off a datastore | `Move-VMStorage.ps1` |
| Onboard a new admin | `Export-VCenterPermissions.ps1` |
| Decommission a VM | `Get-VMHygieneReport.ps1`, `Invoke-VMPowerAction.ps1` |

## Example: patch a host

1. Run `Get-HostHealthReport.ps1`. Expect no red items.
2. Run `Set-HostMaintenance.ps1 -HostName esx01 -WhatIf` and read the list.
3. Run it without `-WhatIf`. Wait for the host to enter maintenance mode.
4. Remediate with Lifecycle Manager.
5. Run `Set-HostMaintenance.ps1 -HostName esx01 -Exit`.
6. Run `Get-HostHealthReport.ps1` again. Compare.

## Review

Read each runbook after every use, and fix what was wrong the same day. Review all runbooks at least once a year.

## Exercise

Write the "patch a host" runbook for your lab, give it to a friend, and see where they get stuck.
