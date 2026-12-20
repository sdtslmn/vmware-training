# What virtualization is

## The idea

Without virtualization, one operating system owns one physical server. Most servers sit mostly idle. A hypervisor lets many operating systems share the same hardware, each in its own virtual machine.

```mermaid
flowchart TB
    subgraph Physical[Physical server]
        HW[CPU, memory, disks, network cards]
        HV[ESXi hypervisor]
        HW --> HV
        HV --> VM1[VM 1: Windows]
        HV --> VM2[VM 2: Linux]
        HV --> VM3[VM 3: Linux]
    end
```

## What you gain

- **Consolidation**: fewer physical servers for the same workloads.
- **Isolation**: a crash in one VM does not take down another.
- **Mobility**: VMs are files. They can be copied, moved and restored.
- **Speed**: a new server is a clone away, not a purchase order.
- **Protection**: snapshots, replication and automatic restart after host failure.

## What a VM really is

A VM is a set of files in a folder on a datastore. The main ones:

| File | Purpose |
|---|---|
| `.vmx` | Configuration |
| `.vmdk` | Virtual disk |
| `.nvram` | BIOS or UEFI settings |
| `.vmsd` and `-delta.vmdk` | Snapshot information and data |
| `.vswp` | Swap file created when the VM runs |
| `vmware.log` | VM log |

## Resources you hand out

You assign each VM virtual CPUs, memory, disk and network adapters. The hypervisor schedules these on real hardware. If you assign more than the host has, the host is overcommitted. Some overcommit is normal for CPU, but memory and storage need more care.

## Type 1 and type 2

ESXi is a type 1 hypervisor: it runs directly on the hardware. VMware Workstation and Fusion are type 2: they run as an application on a normal desktop OS. Use type 2 for labs on a PC and type 1 for servers.

## Check yourself

- Why is a snapshot not a backup?
- What is the difference between ESXi and vCenter?

You will find the answers in the next pages.
