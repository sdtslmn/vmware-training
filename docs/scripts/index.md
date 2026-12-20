# Script library

Ready-to-run PowerCLI scripts for the tasks in the guide. They live in the `scripts/powercli/` folder of the repository.

## Before you run anything

- Use PowerShell 7 and the `VCF.PowerCLI` module (formerly `VMware.PowerCLI`). See [Install PowerCLI](../powercli/01-install-connect.md).
- Test in a lab. Read the script first.
- Scripts that change things support `-WhatIf` and `-Confirm`. Run with `-WhatIf` first.
- No script stores a password. Each one connects with `-Server` and asks for credentials, or reuses an existing connection.
- Reports write to a folder you choose with `-OutputPath`. They do not change vCenter.

!!! note "Tested status"
    These scripts have not been run against a live vCenter yet, and they have not been through an automated PowerShell syntax check. Run each one in your lab first, starting with `-WhatIf`, and open an issue if something does not behave as described. Treat the first release as a draft.

## Reports (read only)

| Script | What it does |
|---|---|
| `Get-VMInventory.ps1` | Full VM inventory to CSV: host, folder, CPU, memory, disk, Tools status |
| `Get-DatastoreReport.ps1` | Datastore capacity and free space, flags those below a threshold |
| `Get-HostHealthReport.ps1` | Host state, version and build, CPU and memory use, uptime |
| `Get-VMToolsStatus.ps1` | VMware Tools status and version for every VM |
| `Get-OldSnapshots.ps1` | Snapshots older than N days, with an optional guarded removal |
| `Get-VMHygieneReport.ps1` | VMs with a connected CD, old snapshots, Tools problems, or powered off for long |
| `Get-VMPerformanceSummary.ps1` | Average and peak CPU and memory per VM over N days |
| `Export-VCenterPermissions.ps1` | Who has which role on which object |

## Changes (use `-WhatIf` first)

| Script | What it does |
|---|---|
| `Invoke-VMPowerAction.ps1` | Start, shut down or restart VMs from a list or CSV |
| `New-VMFromTemplate.ps1` | Deploy one or many VMs from a template using a CSV |
| `Set-HostNtp.ps1` | Set NTP servers and start the NTP service on every host in a cluster |
| `Backup-HostConfig.ps1` | Save each host's configuration bundle to a folder |

## How the scripts are built

Every script follows the same pattern, so you can read one and understand the rest:

1. Comment-based help at the top. Run `Get-Help .\Script.ps1 -Full`.
2. A `param` block with `-Server` and optional `-Credential`.
3. Connect only if there is no matching session. Disconnect only if the script connected.
4. Errors stop the script, with a clear message.
5. Output is objects, so you can pipe it or export it.

```mermaid
flowchart LR
    P[Parameters] --> C[Connect if needed]
    C --> W[Do the work or report]
    W --> O[Output or CSV]
    W --> D[Disconnect if we connected]
```

## Sample CSV for bulk deployment

The file `scripts/powercli/samples/new-vms.csv` shows the columns used by `New-VMFromTemplate.ps1`.
