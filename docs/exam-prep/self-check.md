# Self-check questions

These questions are original and made for this guide. They check understanding, in the style of scenario questions. Cover the answer, think, then compare. They are not exam questions.

??? question "1. A VM will not power on and shows an insufficient resources message, but the cluster looks half empty. What do you check first?"
    Check HA admission control and any reservations on the VM or its resource pool. A reservation, or a reserve kept for failover, can block power-on even when use looks low. Then check for a "must" VM-host rule and for missing network or datastore access on the remaining hosts.

??? question "2. Two domain controller VMs must never share a host. Which feature, and which kind of rule?"
    DRS with a VM-VM anti-affinity rule. HA respects it when restarting VMs. For a hard guarantee use the rule type that is mandatory for the pair, and accept that a restart may be blocked if no valid host exists.

??? question "3. Users report slow VMs. CPU use is 40 percent, but CPU ready is high on a 16-vCPU VM. What is the likely cause and the fix?"
    The VM has too many vCPUs and waits for scheduling slots, so ready time and co-stop rise even though use is low. Reduce the vCPU count to what the workload needs, and check host overcommit.

??? question "4. You need to patch four hosts without downtime. Describe the order."
    Check health and backups first. Then, one host at a time: enter maintenance mode, evacuate VMs, remediate with the cluster image, reboot, exit maintenance mode, and verify before the next host. Keep enough capacity for one host to be out.

??? question "5. A vSAN cluster uses RAID-1 with one failure to tolerate. You put a host into maintenance mode with 'no data migration'. What is the risk?"
    Data on that host is not rebuilt elsewhere, so objects have less redundancy until the host returns, and a second failure can cause data loss or inaccessibility. Use "ensure accessibility" at least, or full data migration for long work, if capacity allows.

??? question "6. After a snapshot was left for three weeks, the datastore is nearly full. Why, and what is the safe step?"
    The delta disk grows with every write after the snapshot. Free space first if you must, then delete the snapshot so it consolidates, and expect I/O load. Do not delete files by hand on the datastore.

??? question "7. vMotion fails between two hosts, but ping works on the management network. What do you test?"
    Test the vMotion network, not management. Use `vmkping` from the vMotion VMkernel adapter to the other host, with the correct MTU and the do-not-fragment flag. Check the VLAN, the VMkernel service tags and the port group on both hosts.

??? question "8. A junior admin needs to restart VMs in one folder only. How do you grant it?"
    Create a custom role with the power operations privileges only, assign it to a group on that folder, and let it propagate to the child objects. Do not use the Administrator role.

??? question "9. The business needs an RPO of 15 minutes and an RTO of 1 hour between two sites 400 km apart. Which family of solutions fits?"
    Asynchronous replication with an orchestrated recovery plan. A stretched cluster needs low latency between sites, which that distance cannot give. Test the plan to prove the RTO.

??? question "10. Why should a vCenter backup be stored away from the vCenter datastore?"
    If the storage fails, you lose both vCenter and its backup. Use a remote target, encrypt the backup, and test a restore.

??? question "11. A Tier-0 gateway is up but VMs in a new segment cannot reach another host's VMs. The underlay MTU is 1500. What is wrong?"
    Overlay traffic adds headers, so the transport network needs a larger MTU, at least 1600, and commonly 9000. Fix the MTU on the whole underlay path, then test again.

??? question "12. You must resize 40 VMs from a list. What is the safe PowerCLI approach?"
    Put the VMs in a CSV, write a script with `SupportsShouldProcess`, run it with `-WhatIf` and read the output, then run it for a small group, then for all. Log each change, and skip powered-on VMs unless hot add is enabled.

## Make your own

After each lab, write two questions about what went wrong or surprised you. Swap them with a study partner. Questions from your own mistakes are the most useful ones.
