# Storage policy and vSAN cmdlets

## SPBM

```powershell
Get-SpbmStoragePolicy
Get-SpbmCapability | Select Name -First 20
Get-VM web01 | Get-SpbmEntityConfiguration
Get-HardDisk -VM web01 | Get-SpbmEntityConfiguration
```

Assign a policy to a VM and its disks:

```powershell
$policy = Get-SpbmStoragePolicy -Name 'vSAN Default Storage Policy'
Get-VM web01 | Get-SpbmEntityConfiguration | Set-SpbmEntityConfiguration -StoragePolicy $policy
Get-VM web01 | Get-HardDisk | Get-SpbmEntityConfiguration | Set-SpbmEntityConfiguration -StoragePolicy $policy
```

Find non-compliant objects:

```powershell
Get-VM | Get-SpbmEntityConfiguration |
    Where-Object ComplianceStatus -ne 'compliant' |
    Select Entity, StoragePolicy, ComplianceStatus
```

!!! warning
    Changing the policy on many VMs on vSAN starts resyncs. Do a few at a time, and check the resync view.

## vSAN

```powershell
Get-VsanClusterConfiguration -Cluster Lab-Cluster
Get-VsanSpaceUsage -Cluster Lab-Cluster
Get-VsanDiskGroup -Cluster Lab-Cluster
```

Cmdlet names and the options available depend on your PowerCLI and vSAN versions. Use `Get-Command *Vsan*` to see what you have.

## Datastore tags for tag-based policies

```powershell
New-TagCategory -Name Tier -Cardinality Single -EntityType Datastore
New-Tag -Name Gold -Category Tier
New-TagAssignment -Tag (Get-Tag Gold) -Entity (Get-Datastore ds-ssd)
```

## Exercise

Report every VM that is not compliant with its storage policy, and list the reason (for example a host in maintenance mode).
