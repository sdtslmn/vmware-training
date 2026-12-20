# VMware Beginners Guide

This guide takes you from "what is a hypervisor" to managing a vSphere environment with PowerShell. It is written for people who are new to VMware, for example admins moving from physical servers or from another hypervisor, and for students building a home lab.

## How the guide is laid out

<div class="grid cards" markdown>

- **Start here**

    Learn how to use the guide, build a small lab and read the glossary.

    [:octicons-arrow-right-24: Start](start/how-to-use.md)

- **Concepts**

    What virtualization is and how the vSphere pieces fit together.

    [:octicons-arrow-right-24: Concepts](concepts/virtualization.md)

- **vSphere basics**

    Install ESXi, deploy vCenter, build networks and storage, create and protect VMs.

    [:octicons-arrow-right-24: vSphere](vsphere/install-esxi.md)

- **PowerCLI management**

    Manage everything from PowerShell, with scripts you can reuse.

    [:octicons-arrow-right-24: PowerCLI](powercli/01-install-connect.md)

- **vSAN and NSX**

    The ideas behind software-defined storage and networking, with first steps.

    [:octicons-arrow-right-24: vSAN](vsan/basics.md)

- **Script library**

    Ready-to-run PowerCLI scripts with safety switches.

    [:octicons-arrow-right-24: Scripts](scripts/index.md)

</div>

## Suggested path

1. Read [How to use this guide](start/how-to-use.md) and build the [lab](start/lab-setup.md).
2. Read the two concept pages.
3. Work through the vSphere pages in order, doing each task in the lab.
4. Start the PowerCLI pages once you can create a VM by hand. You will understand what each cmdlet does.
5. Pick vSAN or NSX when you have a working cluster.

!!! note "Versions"
    The steps are written for vSphere 8 and the current PowerCLI. VMware products have been renamed and repackaged under Broadcom, so always check the official documentation for your exact version. The [resources page](resources.md) lists the right places.
