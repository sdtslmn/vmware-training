# vSAN basics

## Goal

Understand what vSAN is, what it needs, and how to check it from PowerCLI.

## The idea

vSAN pools the local disks of the hosts in a cluster into one shared datastore. VMs on that datastore survive the loss of a disk or a host, because data is stored in more than one place.

```mermaid
flowchart LR
    subgraph Cluster
        H1[Host 1: cache + capacity disks]
        H2[Host 2: cache + capacity disks]
        H3[Host 3: cache + capacity disks]
    end
    H1 --- NET{{vSAN network}}
    H2 --- NET
    H3 --- NET
    NET --> DS[(vSAN datastore)]
    DS --> VM[VMs]
```

## What you need

| Item | Notes |
|---|---|
| Hosts | At least three for a standard cluster. Two hosts and a witness is possible for small sites |
| Disks | Hardware on the vSAN compatibility list. Check the Broadcom compatibility guide before you buy |
| Network | A VMkernel adapter with vSAN enabled. Fast and dedicated links are strongly recommended |
| Licence | A licence that includes vSAN, for example through VCF or a vSAN edition. Check what applies to your version |

## Storage policies

A storage policy tells vSAN how to protect each VM disk. The most important setting is **failures to tolerate** and the protection method.

| Policy idea | Meaning |
|---|---|
| Mirroring (RAID-1) | Full copies on different hosts. Simple, uses more space |
| Erasure coding (RAID-5 or 6) | Less space, needs more hosts and a suitable architecture |

Different VMs can use different policies on the same datastore.

## Steps: turn on vSAN in a lab cluster

1. Prepare a VMkernel adapter on each host with **vSAN** enabled.
2. Select the cluster, **Configure → vSAN → Services**, and choose to configure vSAN.
3. Pick the deployment type, claim the cache and capacity disks, and finish.
4. Wait for the datastore to appear and the health check to turn green.

## Check health

Run the vSAN health checks: **Monitor → vSAN → Skyline Health** in the vSphere Client. Fix any red or yellow item before you put real VMs on it.

## PowerCLI

```powershell
Get-Cluster 'Lab-Cluster' | Get-VsanClusterConfiguration
Get-VsanDiskGroup -Cluster 'Lab-Cluster'
Get-VsanSpaceUsage -Cluster 'Lab-Cluster'
```

These cmdlets come with PowerCLI's storage module. Check the cmdlet reference for the options in your version.

## Habits that prevent trouble

- Put one host in maintenance mode at a time, and choose the data migration option on purpose.
- Keep free space above the recommended margin so vSAN can rebuild after a failure.
- Update firmware and drivers to the versions on the compatibility list.

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "vSAN Planning and Deployment" and "Administering VMware vSAN".
