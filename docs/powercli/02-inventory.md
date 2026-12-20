# Read the inventory

## Goal

List, filter and export what is in vCenter. Reading is safe, so start here.

## The core "Get" cmdlets

| Cmdlet | Returns |
|---|---|
| `Get-Datacenter` | Datacenters |
| `Get-Cluster` | Clusters |
| `Get-VMHost` | ESXi hosts |
| `Get-VM` | Virtual machines |
| `Get-Datastore` | Datastores |
| `Get-Folder` | Folders |
| `Get-ResourcePool` | Resource pools |
| `Get-Template` | Templates |
| `Get-VirtualPortGroup` | Standard port groups |

## The pipeline

PowerShell passes objects from one cmdlet to the next. This is the main idea to learn.

```mermaid
flowchart LR
    A[Get-Cluster] --> B[Get-VMHost]
    B --> C[Get-VM]
    C --> D[Where-Object]
    D --> E[Select-Object]
    E --> F[Export-Csv]
```

```powershell
Get-Cluster 'Lab-Cluster' | Get-VM |
    Where-Object { $_.PowerState -eq 'PoweredOn' } |
    Select-Object Name, NumCpu, MemoryGB, VMHost |
    Sort-Object Name
```

## Filter early

Many cmdlets have their own filters. They are faster than getting everything and filtering afterwards.

```powershell
Get-VM -Name 'web*'            # wildcard on name
Get-VM -Location 'Web VMs'     # only in this folder
Get-VMHost -State Connected
```

## Useful properties

```powershell
Get-VM | Select-Object Name, PowerState, NumCpu, MemoryGB, ProvisionedSpaceGB, UsedSpaceGB, VMHost, Folder
Get-VMHost | Select-Object Name, Version, Build, ConnectionState, NumCpu, MemoryTotalGB, MemoryUsageGB
Get-Datastore | Select-Object Name, Type, CapacityGB, FreeSpaceGB
```

## Export

```powershell
Get-VM | Select-Object Name, PowerState, NumCpu, MemoryGB, UsedSpaceGB |
    Export-Csv -Path .\vm-inventory.csv -NoTypeInformation
```

## Counting and grouping

```powershell
Get-VM | Group-Object PowerState | Select Name, Count
Get-VM | Measure-Object -Property MemoryGB -Sum
```

## Look inside an object

```powershell
Get-VM 'test01' | Format-List *
Get-VM 'test01' | Get-Member
```

## Script

The script `Get-VMInventory.ps1` in the [script library](../scripts/index.md) exports a full VM inventory with host, folder and Tools status.

## Check

You can answer "how many VMs are powered on in cluster X, and how much memory do they have assigned" in one line.
