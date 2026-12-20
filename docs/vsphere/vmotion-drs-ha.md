# vMotion, DRS and HA

## Goal

Understand the three features that make a cluster more than a pile of hosts.

## What each one does

| Feature | Plain description | Needs |
|---|---|---|
| vMotion | Moves a running VM between hosts with no downtime | vCenter, a VMkernel adapter with vMotion enabled, compatible CPUs, network access to the same VM networks |
| Storage vMotion | Moves a running VM's disks between datastores | vCenter |
| DRS | Places VMs and balances load across hosts | Cluster with DRS on, vMotion working |
| HA | Restarts VMs on other hosts when a host fails | Cluster with HA on, shared datastore or vSAN, spare capacity |

```mermaid
flowchart LR
    subgraph Before
        A1[Host A: busy] --- VMx[VM]
        B1[Host B: idle]
    end
    subgraph After[After vMotion or DRS]
        A2[Host A]
        B2[Host B] --- VMy[VM]
    end
    Before --> After
```

## Steps: vMotion by hand

1. Check both hosts have a VMkernel adapter with vMotion enabled and can reach each other.
2. Right-click the VM, **Migrate**.
3. Choose **Change compute resource only**, select the target host and finish.

## Steps: turn on HA and DRS

1. Select the cluster, **Configure → Services**.
2. Edit **vSphere HA**, switch it on, keep host monitoring on, and set admission control to reserve spare capacity.
3. Edit **vSphere DRS**, switch it on and start with **Partially automated**, then move to **Fully automated** when you trust it.

## Important points

- HA is a restart, so VMs have a short outage. It is not the same as vMotion.
- Admission control reserves capacity so a failed host's VMs can restart. Without it, HA may have nowhere to restart them.
- Mixed CPU generations may need Enhanced vMotion Compatibility (EVC) set on the cluster.

## Same in PowerCLI

```powershell
Move-VM -VM 'test01' -Destination (Get-VMHost esx02.lab.local)
Set-Cluster -Cluster 'Lab-Cluster' -HAEnabled:$true -DrsEnabled:$true -DrsAutomationLevel PartiallyAutomated -Confirm:$false
```

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "vSphere Availability" and "vSphere Resource Management".
