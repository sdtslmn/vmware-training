# Script library

Ready-to-run PowerCLI scripts for the tasks in the guide. They live in the `scripts/powercli/` folder of the repository.

## Before you run anything

- Use PowerShell 7 and the `VCF.PowerCLI` module (formerly `VMware.PowerCLI`). See [Install PowerCLI](../powercli/01-install-connect.md).
- Test in a lab. Read the script first.
- Scripts that change things support `-WhatIf` and `-Confirm`. Run with `-WhatIf` first.
- No script stores a password. Each one connects with `-Server` and asks for credentials, or reuses an existing connection.
- Reports write to a folder you choose with `-OutputPath`. They do not change vCenter.

!!! note "Tested status"
    These scripts have not been run against a live vCenter yet, and they have not been through an automated PowerShell syntax check. Run each one in your lab first, starting with `-WhatIf`, and open an issue if something does not behave as described. Treat the library as a draft. A good first step is `Invoke-ScriptAnalyzer`, see [PowerCLI 19](../powercli/19-modules-tests.md).

There are 38 scripts. Each one has comment-based help, so `Get-Help .\ScriptName.ps1 -Full` shows its parameters and an example.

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
| `Get-VMNetworkReport.ps1` | Every VM network adapter with network, MAC and guest IP |
| `Get-VMDiskReport.ps1` | Every virtual disk with size, format and file |
| `Get-ClusterCapacityReport.ps1` | Cluster CPU, memory, vCPU per core, HA and DRS state |
| `Get-HostNetworkReport.ps1` | VMkernel adapters and the services on each |
| `Get-VMTagReport.ps1` | All tag assignments |
| `Get-VCenterEventReport.ps1` | Recent events, filtered by type |
| `Get-AlarmReport.ps1` | Triggered alarms on hosts, clusters, datastores and VMs |
| `Get-DatastoreVMFootprint.ps1` | Space used per VM on each datastore |
| `Get-HostSecurityReport.ps1` | SSH, shell, NTP, lockdown and syslog per host |
| `Get-VCenterSessionReport.ps1` | Open vCenter sessions, with user, address and idle time |
| `Get-ResourcePoolReport.ps1` | Resource pools with shares, reservations and limits |
| `Get-DrsRuleReport.ps1` | DRS rules and the VMs they cover |
| `Get-HostOvercommitReport.ps1` | vCPU and memory allocated against host capacity |
| `Get-LicenseReport.ps1` | Licences with usage and expiry, keys masked |
| `Export-VMConfigToJson.ps1` | One JSON file per VM with the key settings, for reference or rebuild |
| `Invoke-WeeklyHealthCheck.ps1` | Runs five reports and writes one HTML page, optional e-mail |

## Changes (use `-WhatIf` first)

| Script | What it does |
|---|---|
| `Invoke-VMPowerAction.ps1` | Start, shut down or restart VMs from a list or CSV |
| `New-VMFromTemplate.ps1` | Deploy one or many VMs from a template using a CSV |
| `Set-HostNtp.ps1` | Set NTP servers and start the NTP service on every host in a cluster |
| `Backup-HostConfig.ps1` | Save each host's configuration bundle to a folder |
| `Set-VMResources.ps1` | Change vCPU and memory on powered-off VMs |
| `Move-VMStorage.ps1` | Storage vMotion with a free-space reserve check |
| `Set-HostMaintenance.ps1` | Enter or exit maintenance mode, with the vSAN data mode |
| `Set-VMNetworkBulk.ps1` | Move VM adapters to another port group from a CSV |
| `Add-VMTagBulk.ps1` | Assign a tag to many VMs |
| `New-VMSnapshotBulk.ps1` | Snapshot a list of VMs before a change |
| `New-AntiAffinityRule.ps1` | Create a DRS anti-affinity rule |
| `Set-HostSyslog.ps1` | Set the syslog target and open the firewall rule |
| `Set-VMToolsUpgradePolicy.ps1` | Upgrade VMware Tools at the next power cycle |
| `Register-ReportTask.ps1` | Create a Windows scheduled task for a script |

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
