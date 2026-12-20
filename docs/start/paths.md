# Learning paths

The guide has three levels. Each level has vSphere pages, PowerCLI pages and scripts. Move on when you can do the exercises at the end of a page without looking at the text.

```mermaid
flowchart LR
    B[Level 1: Beginner] --> I[Level 2: Intermediate] --> P[Level 3: Pro]
```

## Level 1: Beginner

Goal: build a lab, run a small cluster and manage it from PowerShell.

- [vSphere basics](../vsphere/install-esxi.md): ESXi, vCenter, networking, storage, VMs, snapshots, vMotion, patching, backup, troubleshooting
- [PowerCLI 01 to 10](../powercli/01-install-connect.md): install, inventory, VM lifecycle, reports, credentials, scheduling
- [vSAN and NSX basics](../vsan/basics.md)
- Scripts: the first 12 in the [script library](../scripts/index.md)

You are done when you can: install ESXi, deploy vCenter, create a VM from a template, move it with vMotion, and produce a CSV report of all VMs with PowerCLI.

## Level 2: Intermediate

Goal: run a cluster the way a production team does, and write scripts other people can trust.

- [Resource pools and shares](../intermediate/resource-pools.md)
- [DRS in depth](../intermediate/drs-rules.md) and [HA in depth](../intermediate/ha-admission-control.md)
- [Distributed switches](../intermediate/distributed-switches.md)
- [Storage policies](../intermediate/storage-policies.md) and [content libraries](../intermediate/content-libraries.md)
- [Lifecycle and host profiles](../intermediate/lifecycle-host-profiles.md)
- [Monitoring, alarms and logs](../intermediate/monitoring-logs.md) and [performance](../intermediate/performance.md)
- [Security hardening](../intermediate/security-hardening.md) and [vCenter backup](../intermediate/vcenter-backup.md)
- [VM hardware in depth](../intermediate/vm-hardware.md)
- PowerCLI 11 to 15: pipeline, errors and logging, `Get-View`, guest operations, tags

You are done when you can: explain why a VM was not restarted by HA, find a CPU ready problem, harden a host, and write a script with error handling and logging.

## Level 3: Pro

Goal: design, size, upgrade and automate at scale, and troubleshoot from logs.

- [Design method](../pro/design-method.md) and [sizing](../pro/sizing.md)
- [vSAN in depth](../pro/vsan-advanced.md) and [NSX in depth](../pro/nsx-advanced.md)
- [Disaster recovery design](../pro/disaster-recovery.md)
- [Upgrade planning](../pro/upgrade-planning.md) and [VCF overview](../pro/vcf-overview.md)
- [Troubleshooting deep dive](../pro/troubleshooting-deep-dive.md) and [operations runbooks](../pro/runbooks.md)
- [Automation architecture](../pro/automation-architecture.md)
- PowerCLI 16 to 20: distributed switch and storage policy cmdlets, REST API, modules and tests, pipelines
- [Capstone labs](../powercli/21-capstone-labs.md)

You are done when you can: write a design document for a three-site environment, size a cluster from a workload list, plan an upgrade with a rollback, and keep your scripts in Git with automated checks.

## How long it takes

Plan on a few evenings per level if you already work with servers, and longer if you are new to IT. A home lab and regular practice matter more than reading speed.

## Next

[Certification pointers](certification.md) and [Exam preparation](../exam-prep/index.md)
