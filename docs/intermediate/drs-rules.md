# DRS in depth

DRS (Distributed Resource Scheduler) places VMs at power-on and moves running VMs between hosts to balance load, using vMotion. You met the basics in [vMotion, DRS and HA](../vsphere/vmotion-drs-ha.md).

## Automation level

| Level | Behaviour |
|---|---|
| Manual | DRS only gives advice |
| Partially automated | Automatic initial placement, advice for moves |
| Fully automated | Placement and moves are automatic |

The migration threshold decides how large an imbalance must be before DRS acts. A middle setting is a good start. Very aggressive settings cause many small moves.

## Rules

| Rule | Use |
|---|---|
| VM-VM affinity | Keep VMs together, for example an app and its cache |
| VM-VM anti-affinity | Keep VMs apart, for example two domain controllers |
| VM-Host rule (must or should) | Pin VMs to a host group, often for licensing or hardware reasons |

Use "should" rules unless you really need "must". A "must" rule can stop HA from restarting a VM, because HA is not allowed to break it.

## Check the cluster

```powershell
Get-Cluster Lab-Cluster | Select Name, DrsEnabled, DrsAutomationLevel
.\Get-DrsRuleReport.ps1 -Server vcsa01.lab.local
```

To create a rule with a safety switch, use `New-AntiAffinityRule.ps1 -WhatIf` from the [script library](../scripts/index.md).

## Exercise

1. Create an anti-affinity rule for two VMs.
2. Power both on and confirm they are on different hosts.
3. Put one host into maintenance mode. What happens when only one host remains?

## Official docs

Search Broadcom TechDocs for "vSphere Resource Management" and "DRS".
