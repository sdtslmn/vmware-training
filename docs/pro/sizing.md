# Sizing

Sizing turns a workload list into a number of hosts. The method is the same in every case: measure, add headroom, and divide.

## Steps

1. **Measure** current use over a normal period, including month-end peaks. Use 95th percentile figures, not averages.
2. **Group** VMs into types: small, medium, large, and special (databases, GPU, licensed per core).
3. **Add growth**: pick a period, such as three years, and a rate.
4. **Add overhead**: hypervisor, vSAN or NSX services, and failure capacity.
5. **Divide** by what one host provides, and round up.

## Example

| Item | Value |
|---|---|
| VMs | 120 |
| Average vCPU per VM | 3 |
| Total vCPU | 360 |
| Target vCPU per core | 4 to 1 |
| Cores needed | 90 |
| Growth for three years | 30 percent, giving 117 cores |
| One failure tolerated | Add one host |
| Host with 48 cores | 117 / 48 = 2.4, so 3 hosts, plus 1 for failure = 4 hosts |

Memory is usually the limit. Do the same steps with memory, and use whichever number needs more hosts.

## Storage

- For vSAN, include the policy overhead (a mirror stores two or more copies) and keep free space for rebuilds. Search for the current "vSAN sizing" guidance for the slack space figure for your version.
- Add capacity for snapshots, swap files and content libraries.

## Check your numbers with PowerCLI

```powershell
.\Get-ClusterCapacityReport.ps1 -Server vcsa01.lab.local
.\Get-HostOvercommitReport.ps1 -Server vcsa01.lab.local
.\Get-DatastoreVMFootprint.ps1 -Server vcsa01.lab.local
```

!!! note
    Ratios such as 4 to 1 are starting points. The right ratio depends on the workload. Measure CPU ready after go-live and adjust.

## Exercise

Take the VM list from your lab, or a made-up list of 30 VMs, and size a cluster. Show the CPU, memory, storage and failure steps.
