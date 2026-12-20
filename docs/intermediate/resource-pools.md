# Resource pools and shares

A resource pool is a named slice of the CPU and memory in a cluster or host. You use pools to give groups of VMs a fair or guaranteed share when the cluster is busy.

## The three controls

| Setting | Meaning | When it matters |
|---|---|---|
| Shares | Relative priority (Low, Normal, High, Custom) | Only when there is contention |
| Reservation | A guaranteed amount that no one else can take | Always, even when the pool is idle |
| Limit | A hard ceiling | Always. Use rarely |

Shares do nothing while there is spare capacity. They decide who gets what when demand is higher than supply.

```mermaid
flowchart TD
    C[Cluster: 100 percent of CPU and memory] --> P1[Pool Production: shares High]
    C --> P2[Pool Test: shares Low]
    P1 --> V1[VM app01]
    P1 --> V2[VM db01]
    P2 --> V3[VM test01]
```

## Common mistakes

- **Using pools as folders.** Pools split resources. Use VM folders to organise. A VM sitting next to a pool at the same level can get far more or less than expected, because shares are compared between siblings.
- **Setting limits.** A limit can cap a VM below what it needs even when the host is idle. The VM then shows high CPU "ready" or memory ballooning and swapping. Prefer reservations and shares.
- **Large reservations.** They reduce the capacity HA treats as available and can block VM power-on.

## Exercise

1. Create pools `Prod` (High) and `Test` (Low) in your lab cluster.
2. Move two VMs into each pool.
3. Run a CPU stress tool in all four and watch the CPU in the performance chart. Which VMs get more?
4. Run the [pool report script](../scripts/index.md) (`Get-ResourcePoolReport.ps1`) and find your settings.

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "vSphere Resource Management".
