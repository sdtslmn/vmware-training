# Study plan

A 10-week plan for the administrator exam, at about 6 to 8 hours a week. Stretch it to 14 weeks if you have less time. For the architect exam, add the pro pages after week 8 and plan 4 more weeks.

| Week | Topic | Read in this guide | Lab output |
|---|---|---|---|
| 1 | Concepts, lab setup, ESXi, vCenter | Concepts, install ESXi, deploy vCenter | Working vCenter with 2 hosts |
| 2 | Networking | Virtual networking, distributed switches | vSS and vDS with VLANs, tested |
| 3 | Storage | Storage, storage policies, content libraries | Datastores, a policy, a library |
| 4 | VMs, templates, snapshots | Create VM, templates, snapshots, VM hardware | Template and 3 deployed VMs |
| 5 | Availability and resources | vMotion, DRS, HA, resource pools | HA test with a host failure |
| 6 | Security and access | Permissions, security hardening, vCenter backup | Custom role, hardened host, backup and restore |
| 7 | Lifecycle and patching | Patching, lifecycle and host profiles | One cluster image and remediation |
| 8 | Monitoring and troubleshooting | Monitoring, performance, troubleshooting | Alarm with action, 3 fixed faults |
| 9 | vSAN and NSX basics, VCF overview | vSAN, NSX, VCF overview | vSAN lab or notes, one NSX segment |
| 10 | Review and timed practice | Self-check questions, checklist | Every checklist item ticked |

## Each week

- 2 sessions of reading, one at a time, with the official docs open for exact wording.
- 2 sessions of lab work. Do the exercise at the end of each page.
- 1 session of PowerCLI. Script one task from the week.
- 20 minutes at the end: write what you could not explain, and fix it next week.

## Notes file

Keep one file with three lists: commands, defaults and limits you had to look up, and mistakes you made. Read the third list before the exam.

## If you have no hardware

Use a nested lab on a strong PC, see [Build a home lab](../start/lab-setup.md). Check the current Broadcom guidance for trial or lab licences, because the terms change.

## Final two weeks

1. Redo every checklist item without notes.
2. Time yourself on the [self-check questions](self-check.md).
3. Read the official exam guide again, and tick each objective honestly.
4. Rest the day before.
