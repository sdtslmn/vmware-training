# vSAN in depth

You know the basics from [vSAN basics](../vsan/basics.md). This page covers the points that decide whether a cluster is stable.

## Architectures

| Architecture | Idea |
|---|---|
| Original Storage Architecture (OSA) | Disk groups with a cache device and capacity devices |
| Express Storage Architecture (ESA) | Single pool of NVMe devices, better efficiency and performance, newer hardware only |

Check the current Broadcom guidance for hardware requirements before you choose.

## Policies and failure tolerance

| Policy | Hosts needed (typical) | Space used |
|---|---|---|
| RAID-1 (mirror), 1 failure | 3 | Twice the data |
| RAID-5, 1 failure | 4 | About 1.33 times |
| RAID-1, 2 failures | 5 | Three times |
| RAID-6, 2 failures | 6 | About 1.5 times |

Always check the documentation for the exact figures for your version and architecture.

## Operations

- **Maintenance mode**: choose "Ensure accessibility" for short work and "Full data migration" for long work, and know that full migration needs space and time.
- **Resync**: after a failure or policy change, vSAN copies data. Watch the resync view, and avoid piling more changes on top.
- **Health**: use the vSAN health checks and the proactive tests. Look at network, disk and cluster messages.
- **Capacity**: keep slack space free so that rebuilds can finish.

## Network

vSAN is sensitive to network faults. Use dedicated VMkernel adapters, a consistent MTU and enough bandwidth. Watch for packet loss and retransmits.

## Stretched and two-node

A stretched cluster spans two sites, with a witness at a third place. A two-node cluster uses a witness appliance. Latency and bandwidth limits apply, so read the current requirements before you design one.

## PowerCLI

```powershell
Get-VsanClusterConfiguration -Cluster Lab-Cluster
Get-VsanSpaceUsage -Cluster Lab-Cluster
Get-SpbmStoragePolicy | Where-Object Name -like '*vSAN*'
```

See [PowerCLI 17](../powercli/17-storage-policy-vsan-cmdlets.md).

## Exercise

In a lab, build a three-host vSAN cluster with a RAID-1 policy. Put a host into maintenance mode with "Ensure accessibility", then try "Full data migration". Compare the resync work.

## Official docs

Search Broadcom TechDocs for "vSAN Planning and Deployment" and "vSAN Monitoring and Troubleshooting".
