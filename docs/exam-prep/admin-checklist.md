# Administrator checklist

Use this with the official exam guide. For each line, you should be able to do it in the lab and explain it briefly. The page column shows where this guide covers it.

## Architecture and concepts

- [ ] Explain ESXi, vCenter, clusters, datastores and networks and how they relate. ([Architecture](../concepts/vsphere-architecture.md))
- [ ] Explain what vMotion, DRS, HA and fault tolerance each do and need. ([vMotion, DRS, HA](../vsphere/vmotion-drs-ha.md))
- [ ] Describe the VCF building blocks. ([VCF overview](../pro/vcf-overview.md))

## Installation and configuration

- [ ] Install ESXi and configure management networking. ([Install ESXi](../vsphere/install-esxi.md))
- [ ] Deploy vCenter and create the inventory. ([Deploy vCenter](../vsphere/deploy-vcenter.md))
- [ ] Create standard and distributed switches, port groups and VMkernel adapters. ([Networking](../vsphere/networking.md), [Distributed switches](../intermediate/distributed-switches.md))
- [ ] Configure datastores and storage policies. ([Storage](../vsphere/storage.md), [Storage policies](../intermediate/storage-policies.md))
- [ ] Build and use a content library. ([Content libraries](../intermediate/content-libraries.md))

## VM management

- [ ] Create a VM, a template and a clone. ([Create a VM](../vsphere/create-vm.md), [Templates](../vsphere/templates-clones.md))
- [ ] Take, revert and delete snapshots, and say what they cost. ([Snapshots](../vsphere/snapshots.md))
- [ ] Change VM hardware safely. ([VM hardware](../intermediate/vm-hardware.md))

## Availability and resources

- [ ] Configure DRS, rules and HA admission control. ([DRS](../intermediate/drs-rules.md), [HA](../intermediate/ha-admission-control.md))
- [ ] Use resource pools, shares, reservations and limits correctly. ([Resource pools](../intermediate/resource-pools.md))

## Security

- [ ] Create roles and assign permissions with least privilege. ([Permissions](../vsphere/permissions.md))
- [ ] Harden a host and review sessions. ([Security hardening](../intermediate/security-hardening.md))
- [ ] Back up and restore vCenter. ([vCenter backup](../intermediate/vcenter-backup.md))

## Operations and lifecycle

- [ ] Patch hosts with a cluster image. ([Lifecycle](../intermediate/lifecycle-host-profiles.md), [Patching](../vsphere/patching-upgrades.md))
- [ ] Configure alarms, read events and logs. ([Monitoring](../intermediate/monitoring-logs.md))
- [ ] Read performance counters and name the likely cause. ([Performance](../intermediate/performance.md))

## Troubleshooting

- [ ] Diagnose a VM that will not start, a disconnected host and a failed vMotion. ([Troubleshooting](../pro/troubleshooting-deep-dive.md))

## vSAN and NSX

- [ ] Explain vSAN policies, failure tolerance and maintenance mode choices. ([vSAN basics](../vsan/basics.md), [vSAN in depth](../pro/vsan-advanced.md))
- [ ] Explain segments, gateways and the distributed firewall. ([NSX basics](../nsx/basics.md), [NSX in depth](../pro/nsx-advanced.md))

## Automation

- [ ] Connect with PowerCLI, list and filter objects, and run a change with `-WhatIf`. ([PowerCLI](../powercli/01-install-connect.md))
