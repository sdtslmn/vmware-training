# HA in depth and admission control

vSphere HA restarts VMs on other hosts after a host fails. It also reacts to isolation, to datastore problems (VMCP) and, with VM monitoring, to guest freezes.

## How HA decides

- One host in the cluster is the primary. The others are secondary. Hosts send heartbeats over the management network and, as a second check, through datastores.
- If a host stops responding, the primary checks the datastore heartbeats before it decides the host has failed.
- VMs are restarted in priority order: you can set restart priority per VM.

## Admission control

Admission control keeps spare capacity so that VMs can restart after a failure. If the reserve would be broken, vSphere refuses to power on another VM.

| Policy | Idea |
|---|---|
| Cluster resource percentage | Keep a percentage of CPU and memory free, for example 25 percent in a four-host cluster |
| Slot policy | Uses the largest reservation in the cluster as the unit |
| Dedicated failover hosts | Named hosts stay empty |

The percentage policy is the easiest to reason about. Work out how many host failures you want to survive, and set the percentage to at least that share of the cluster.

!!! warning
    Do not turn admission control off to power on one more VM. You lose the guarantee that HA can restart your VMs.

## When a VM was not restarted

Work through these in order:

1. Was the VM protected, and was the failure a host failure (not a guest crash)?
2. Was there enough capacity under the admission control policy?
3. Did a "must" rule or a missing network or datastore block every remaining host?
4. Check the events on the cluster for "vSphere HA restarted" or "failed to restart".

## Exercise

1. Calculate how much memory your lab cluster must keep free to survive one host failure.
2. Set the percentage policy to match and power on VMs until vSphere refuses.
3. Read the cluster events and find the refusal message.

## Official docs

Search Broadcom TechDocs for "vSphere Availability".
