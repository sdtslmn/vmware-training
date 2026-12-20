# Sample exam: answer key

Do the [sample exam](sample-exam.md) first.

| Question | Answer |
|---|---|
| 1 | D |
| 2 | C |
| 3 | A |
| 4 | D |
| 5 | B |
| 6 | A |
| 7 | C |
| 8 | B |
| 9 | C |
| 10 | A |
| 11 | A |
| 12 | B |
| 13 | B |
| 14 | A |
| 15 | C |
| 16 | C |
| 17 | A |
| 18 | B |
| 19 | A |
| 20 | D |
| 21 | C |
| 22 | D |
| 23 | B |
| 24 | D |
| 25 | A |
| 26 | B |
| 27 | D |
| 28 | B |
| 29 | C |
| 30 | D |

## Explanations

**1. D.** One of four equal hosts is 25 percent of the cluster. Reserving less than that cannot cover a full host failure.

**2. C.** High ready time with low use points to too many vCPUs waiting for scheduling. Reduce vCPUs and check host overcommit.

**3. A.** A reservation is a guarantee that is always held. Shares only matter under contention, and a limit is a ceiling.

**4. D.** VM-VM affinity keeps the listed VMs together.

**5. B.** HA does not violate mandatory VM-Host rules, so the VM stays down. Use a 'should' rule unless a mandatory one is really required.

**6. A.** Snapshots hold changes in delta files, which grow with writes. They are not a backup.

**7. C.** vMotion uses its own VMkernel network, so test that path with the right interface and MTU.

**8. B.** Least privilege: a custom role with only the needed privileges, assigned on the folder and propagated.

**9. C.** An image sets the desired ESXi version and add-ons for a cluster, and hosts are checked for drift against it.

**10. A.** RAID-1 with one failure needs three hosts. RAID-5 needs four, and the double-failure options need five or six.

**11. A.** It keeps objects accessible, with possibly lower redundancy, and does not fully evacuate the data.

**12. B.** -WhatIf shows what would happen without making the change, for cmdlets and scripts that support ShouldProcess.

**13. B.** Use the appliance backup to a separate location, and prove it with a restore test.

**14. A.** The overlay adds headers, so the whole transport path needs a larger MTU.

**15. C.** A vDS is managed centrally in vCenter and applied to all hosts that join it.

**16. C.** Thin disks allocate space as data is written.

**17. A.** Host swapping is the serious state. Ballooning is an earlier warning.

**18. B.** Asynchronous replication can meet a short RPO over distance. A stretched design needs low latency.

**19. A.** Assumptions are unproven beliefs that need an owner to confirm them. Constraints are fixed.

**20. D.** hostd and vpxa handle the host agent and vCenter connection.

**21. C.** The upgrade needs the VM off, and a restore point protects you if the guest does not like it.

**22. D.** A subscribed library reads from a published library, either downloading immediately or on demand.

**23. B.** One call plus in-memory filtering avoids many round trips.

**24. D.** A scheduled job cannot answer a prompt. Use a secret store and a service account with a custom, minimal role.

**25. A.** With DRS, maintenance mode triggers vMotion of the powered-on VMs where they can move.

**26. B.** Deleting through vCenter lets the delta disks consolidate correctly. Never delete files by hand.

**27. D.** The DFW filters at the vNIC, which is why it can control east-west traffic.

**28. B.** A cluster with HA, and admission control to hold spare capacity, covers a single host failure.

**29. C.** Keep SSH off except during work, and check with a security report.

**30. D.** A runbook is a short, tested, step-by-step procedure.

## Next

For every wrong answer, find the topic in the [administrator checklist](admin-checklist.md), redo the lab task, and try again in a week.