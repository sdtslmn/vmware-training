# Sample exam

Thirty original scenario questions. Allow **60 minutes**, and do it without notes. Mark your answers on paper, then check the [answer key](sample-exam-answers.md).

!!! note
    This is not a real exam and it is not made from real exam questions. It checks the skills in this guide. Use it to find weak spots, not to predict your result.

## Question 1

A cluster has four identical hosts and runs HA with the percentage admission control policy. You want to survive one host failure. What is the minimum percentage of CPU and memory to reserve?

- **A.** 40 percent
- **B.** 50 percent
- **C.** 10 percent
- **D.** 25 percent

## Question 2

A VM shows low CPU use but users say it is slow. CPU ready is 18 percent. What is the most likely fix?

- **A.** Increase the VM memory
- **B.** Disable DRS
- **C.** Reduce the vCPU count
- **D.** Add more vCPUs

## Question 3

Which setting guarantees a VM a fixed amount of memory even when the host is idle?

- **A.** Reservation
- **B.** Shares
- **C.** Ballooning
- **D.** Limit

## Question 4

You need two application VMs to always run on the same host for latency reasons. Which DRS rule fits?

- **A.** VM-Host must not run on
- **B.** Resource pool reservation
- **C.** VM-VM anti-affinity
- **D.** VM-VM affinity

## Question 5

After a host failure, HA does not restart one VM. The VM is in a VM-Host mandatory rule that names the failed host only. What is the cause?

- **A.** DRS is in manual mode
- **B.** HA cannot break a mandatory rule
- **C.** The VM has a snapshot
- **D.** Insufficient Tools version

## Question 6

Which statement about snapshots is correct?

- **A.** They grow as the guest writes data
- **B.** They protect against datastore failure
- **C.** They are a good long-term backup
- **D.** They have no performance impact

## Question 7

A vMotion fails. Ping over the management network works. What do you test next?

- **A.** Time sync on vCenter only
- **B.** Add more datastores
- **C.** vmkping on the vMotion VMkernel network with the correct MTU
- **D.** Reinstall VMware Tools

## Question 8

You must give a team the right to power VMs on and off in one folder and nothing else. What is the best approach?

- **A.** Assign Read-only at the data center
- **B.** Create a custom role with power privileges and assign it on the folder
- **C.** Share the root account
- **D.** Assign Administrator at the vCenter root

## Question 9

Which is true about vSphere Lifecycle Manager images?

- **A.** They cannot include vendor add-ons
- **B.** They replace vCenter backups
- **C.** One image defines the desired software state for all hosts in a cluster
- **D.** They are only used for VMs

## Question 10

A vSAN cluster has three hosts. Which storage policy can be satisfied?

- **A.** RAID-1, failures to tolerate 1
- **B.** RAID-6, failures to tolerate 2
- **C.** RAID-1, failures to tolerate 2
- **D.** RAID-5, failures to tolerate 1

## Question 11

What does 'ensure accessibility' do when a vSAN host enters maintenance mode?

- **A.** Keeps data accessible but may reduce redundancy
- **B.** Shuts down all VMs
- **C.** Moves all data off the host
- **D.** Skips the host health check

## Question 12

Which tool lets you safely preview the effect of a PowerCLI change command?

- **A.** -Verbose only
- **B.** -WhatIf
- **C.** -Force
- **D.** -PassThru

## Question 13

You must back up vCenter configuration. Which statement is best?

- **A.** Export the inventory to a spreadsheet
- **B.** Use the built-in file-based backup to a remote target and test the restore
- **C.** Take a VM snapshot weekly
- **D.** Store the backup on a vCenter datastore

## Question 14

An NSX overlay shows packet loss for large frames only. The underlay MTU is 1500. What is the fix?

- **A.** Raise the underlay MTU to at least 1600, commonly 9000
- **B.** Disable the distributed firewall
- **C.** Add a Tier-1 gateway
- **D.** Lower the VM MTU to 1000

## Question 15

Which is the best reason to use a distributed switch?

- **A.** It needs no vCenter
- **B.** It replaces VLANs
- **C.** One configuration is applied to all member hosts
- **D.** It removes the need for physical NICs

## Question 16

Which disk format saves the most space at creation?

- **A.** Thick eager zeroed
- **B.** All use the same space
- **C.** Thin
- **D.** Thick lazy zeroed

## Question 17

Which counter indicates the host swapped VM memory to disk?

- **A.** Swapped
- **B.** Active
- **C.** Granted
- **D.** Ballooning

## Question 18

Your RPO is 15 minutes and the sites are 400 km apart. Which approach fits?

- **A.** Snapshots
- **B.** Asynchronous replication with recovery plans
- **C.** Stretched cluster with synchronous storage
- **D.** Daily backup only

## Question 19

In a design document, what is an assumption?

- **A.** Something believed true but not yet confirmed
- **B.** A fixed rule from the customer
- **C.** A tested result
- **D.** A product limit

## Question 20

A host will not reconnect to vCenter after a DNS change. Which log is the first place to look on the host?

- **A.** The vSAN health service only
- **B.** vmware.log of a VM
- **C.** The array's log only
- **D.** hostd.log and vpxa.log

## Question 21

Which action is safest before upgrading VM hardware version?

- **A.** Disable HA
- **B.** Do it while powered on
- **C.** Take a snapshot or backup and power the VM off
- **D.** Delete the VM Tools

## Question 22

What does a content library subscription do?

- **A.** Exports vCenter settings
- **B.** Replicates VMs live
- **C.** Syncs host profiles
- **D.** Pulls items from a published library

## Question 23

Which PowerCLI pattern is faster for a large inventory?

- **A.** Use Start-Sleep between calls
- **B.** Get all VMs once, then filter in memory
- **C.** Call Get-VM inside a loop for each name
- **D.** Use Where-Object after every cmdlet

## Question 24

A script runs from Task Scheduler and fails with a credential prompt. What is the right fix?

- **A.** Run it by hand
- **B.** Turn off authentication
- **C.** Hard-code the password in the script
- **D.** Use a secret store or saved credential for a limited service account

## Question 25

DRS is fully automated and a host enters maintenance mode. What happens to powered-on VMs on it?

- **A.** They are migrated to other hosts if possible
- **B.** They are deleted
- **C.** Nothing
- **D.** They are shut down

## Question 26

Which is a good first step when a datastore is almost full because of snapshots?

- **A.** Format the datastore
- **B.** Identify old snapshots and delete them through vCenter so they consolidate
- **C.** Delete files from the VM folder by hand
- **D.** Power off all hosts

## Question 27

In NSX, where does the distributed firewall enforce rules?

- **A.** In vCenter
- **B.** Only on the physical firewall
- **C.** Only on edge nodes
- **D.** At the VM virtual NIC in the host

## Question 28

Which is the best design choice when a requirement is availability of 'no service stop for a single host failure'?

- **A.** Thin provisioning
- **B.** A cluster with HA and enough spare capacity
- **C.** Daily backups
- **D.** A single host with fast disks

## Question 29

You find that 6 hosts have SSH running. What is the best response?

- **A.** Delete the hosts
- **B.** Disable NTP
- **C.** Stop it where not needed, set the policy to start manually, and report on it
- **D.** Leave it, SSH is always needed

## Question 30

What is the main purpose of a runbook?

- **A.** To replace monitoring
- **B.** To store licence keys
- **C.** To list all VMs
- **D.** To let someone follow a repeated task step by step, with checks and rollback

## Scoring

| Score out of 30 | What it means |
|---|---|
| 26 to 30 | Strong. Do a timed review and book the exam |
| 21 to 25 | Close. Study the weak areas in the lab |
| Below 21 | Go back through the [study plan](study-plan.md) |
