# Sample exam

Thirty original scenario questions. Allow **60 minutes**, and do it without notes. Mark your answers on paper, then check the [answer key](sample-exam-answers.md).

!!! note
    This is not a real exam and it is not made from real exam questions. It checks the skills in this guide. Use it to find weak spots, not to predict your result.

## Question 1

A cluster has four identical hosts and runs HA with the percentage admission control policy. You want to survive one host failure. What is the minimum percentage of CPU and memory to reserve?

- **A.** 10 percent
- **B.** 25 percent
- **C.** 40 percent
- **D.** 50 percent

## Question 2

A VM shows low CPU use but users say it is slow. CPU ready is 18 percent. What is the most likely fix?

- **A.** Add more vCPUs
- **B.** Reduce the vCPU count
- **C.** Increase the VM memory
- **D.** Disable DRS

## Question 3

Which setting guarantees a VM a fixed amount of memory even when the host is idle?

- **A.** Shares
- **B.** Limit
- **C.** Reservation
- **D.** Ballooning

## Question 4

You need two application VMs to always run on the same host for latency reasons. Which DRS rule fits?

- **A.** VM-VM anti-affinity
- **B.** VM-VM affinity
- **C.** VM-Host must not run on
- **D.** Resource pool reservation

## Question 5

After a host failure, HA does not restart one VM. The VM is in a VM-Host mandatory rule that names the failed host only. What is the cause?

- **A.** Insufficient Tools version
- **B.** HA cannot break a mandatory rule
- **C.** DRS is in manual mode
- **D.** The VM has a snapshot

## Question 6

Which statement about snapshots is correct?

- **A.** They are a good long-term backup
- **B.** They grow as the guest writes data
- **C.** They have no performance impact
- **D.** They protect against datastore failure

## Question 7

A vMotion fails. Ping over the management network works. What do you test next?

- **A.** Time sync on vCenter only
- **B.** vmkping on the vMotion VMkernel network with the correct MTU
- **C.** Reinstall VMware Tools
- **D.** Add more datastores

## Question 8

You must give a team the right to power VMs on and off in one folder and nothing else. What is the best approach?

- **A.** Assign Administrator at the vCenter root
- **B.** Create a custom role with power privileges and assign it on the folder
- **C.** Share the root account
- **D.** Assign Read-only at the data center

## Question 9

Which is true about vSphere Lifecycle Manager images?

- **A.** They are only used for VMs
- **B.** One image defines the desired software state for all hosts in a cluster
- **C.** They replace vCenter backups
- **D.** They cannot include vendor add-ons

## Question 10

A vSAN cluster has three hosts. Which storage policy can be satisfied?

- **A.** RAID-1, failures to tolerate 1
- **B.** RAID-5, failures to tolerate 1
- **C.** RAID-1, failures to tolerate 2
- **D.** RAID-6, failures to tolerate 2

## Question 11

What does 'ensure accessibility' do when a vSAN host enters maintenance mode?

- **A.** Moves all data off the host
- **B.** Keeps data accessible but may reduce redundancy
- **C.** Shuts down all VMs
- **D.** Skips the host health check

## Question 12

Which tool lets you safely preview the effect of a PowerCLI change command?

- **A.** -Force
- **B.** -WhatIf
- **C.** -PassThru
- **D.** -Verbose only

## Question 13

You must back up vCenter configuration. Which statement is best?

- **A.** Store the backup on a vCenter datastore
- **B.** Use the built-in file-based backup to a remote target and test the restore
- **C.** Take a VM snapshot weekly
- **D.** Export the inventory to a spreadsheet

## Question 14

An NSX overlay shows packet loss for large frames only. The underlay MTU is 1500. What is the fix?

- **A.** Lower the VM MTU to 1000
- **B.** Raise the underlay MTU to at least 1600, commonly 9000
- **C.** Disable the distributed firewall
- **D.** Add a Tier-1 gateway

## Question 15

Which is the best reason to use a distributed switch?

- **A.** It needs no vCenter
- **B.** One configuration is applied to all member hosts
- **C.** It removes the need for physical NICs
- **D.** It replaces VLANs

## Question 16

Which disk format saves the most space at creation?

- **A.** Thick eager zeroed
- **B.** Thick lazy zeroed
- **C.** Thin
- **D.** All use the same space

## Question 17

Which counter indicates the host swapped VM memory to disk?

- **A.** Ballooning
- **B.** Swapped
- **C.** Active
- **D.** Granted

## Question 18

Your RPO is 15 minutes and the sites are 400 km apart. Which approach fits?

- **A.** Stretched cluster with synchronous storage
- **B.** Asynchronous replication with recovery plans
- **C.** Daily backup only
- **D.** Snapshots

## Question 19

In a design document, what is an assumption?

- **A.** A fixed rule from the customer
- **B.** Something believed true but not yet confirmed
- **C.** A tested result
- **D.** A product limit

## Question 20

A host will not reconnect to vCenter after a DNS change. Which log is the first place to look on the host?

- **A.** vmware.log of a VM
- **B.** hostd.log and vpxa.log
- **C.** The array's log only
- **D.** The vSAN health service only

## Question 21

Which action is safest before upgrading VM hardware version?

- **A.** Do it while powered on
- **B.** Take a snapshot or backup and power the VM off
- **C.** Delete the VM Tools
- **D.** Disable HA

## Question 22

What does a content library subscription do?

- **A.** Replicates VMs live
- **B.** Pulls items from a published library
- **C.** Exports vCenter settings
- **D.** Syncs host profiles

## Question 23

Which PowerCLI pattern is faster for a large inventory?

- **A.** Call Get-VM inside a loop for each name
- **B.** Get all VMs once, then filter in memory
- **C.** Use Where-Object after every cmdlet
- **D.** Use Start-Sleep between calls

## Question 24

A script runs from Task Scheduler and fails with a credential prompt. What is the right fix?

- **A.** Hard-code the password in the script
- **B.** Use a secret store or saved credential for a limited service account
- **C.** Run it by hand
- **D.** Turn off authentication

## Question 25

DRS is fully automated and a host enters maintenance mode. What happens to powered-on VMs on it?

- **A.** They are shut down
- **B.** They are migrated to other hosts if possible
- **C.** They are deleted
- **D.** Nothing

## Question 26

Which is a good first step when a datastore is almost full because of snapshots?

- **A.** Delete files from the VM folder by hand
- **B.** Identify old snapshots and delete them through vCenter so they consolidate
- **C.** Format the datastore
- **D.** Power off all hosts

## Question 27

In NSX, where does the distributed firewall enforce rules?

- **A.** Only on the physical firewall
- **B.** At the VM virtual NIC in the host
- **C.** Only on edge nodes
- **D.** In vCenter

## Question 28

Which is the best design choice when a requirement is availability of 'no service stop for a single host failure'?

- **A.** A single host with fast disks
- **B.** A cluster with HA and enough spare capacity
- **C.** Daily backups
- **D.** Thin provisioning

## Question 29

You find that 6 hosts have SSH running. What is the best response?

- **A.** Leave it, SSH is always needed
- **B.** Stop it where not needed, set the policy to start manually, and report on it
- **C.** Delete the hosts
- **D.** Disable NTP

## Question 30

What is the main purpose of a runbook?

- **A.** To replace monitoring
- **B.** To let someone follow a repeated task step by step, with checks and rollback
- **C.** To store licence keys
- **D.** To list all VMs

## Scoring

| Score out of 30 | What it means |
|---|---|
| 26 to 30 | Strong. Do a timed review and book the exam |
| 21 to 25 | Close. Study the weak areas in the lab |
| Below 21 | Go back through the [study plan](study-plan.md) |
