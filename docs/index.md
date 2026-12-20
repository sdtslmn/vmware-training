# VMware Training: Beginner to Pro

This is free training material for VMware vSphere. It starts at "what is a hypervisor", moves through day-to-day administration, and ends with design, sizing, upgrades and automation. Every level comes with PowerShell and PowerCLI scripts you can run against your own lab. It suits admins who move from physical servers or another hypervisor, students with a home lab, and working admins who want to go deeper.

Not sure where to begin? Read [Learning paths](start/paths.md).

## How the guide is laid out

<div class="grid cards" markdown>

- **Start here**

    Learn how to use the guide, build a small lab and read the glossary.

    [:octicons-arrow-right-24: Start](start/how-to-use.md)

- **Levels 2 and 3**

    Intermediate operations and pro-level design, sizing, DR, upgrades and automation.

    [:octicons-arrow-right-24: Intermediate](intermediate/resource-pools.md) · [:octicons-arrow-right-24: Pro](pro/design-method.md)

- **Exam preparation**

    Study plan, checklists and self-check questions for the VCP exams.

    [:octicons-arrow-right-24: Exam prep](exam-prep/index.md)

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

    38 PowerCLI scripts with safety switches.

    [:octicons-arrow-right-24: Scripts](scripts/index.md)

</div>

## Suggested path

The full plan is on the [learning paths](start/paths.md) page. In short:

1. Read [How to use this guide](start/how-to-use.md) and build the [lab](start/lab-setup.md).
2. Read the two concept pages.
3. Work through the vSphere pages in order, doing each task in the lab.
4. Start the PowerCLI pages once you can create a VM by hand. You will understand what each cmdlet does.
5. Pick vSAN or NSX when you have a working cluster.
6. Move on to the intermediate pages, then the pro pages and the capstone labs.

!!! note "Versions"
    The steps are written for vSphere 8 and the current PowerCLI. VMware products have been renamed and repackaged under Broadcom, so always check the official documentation for your exact version. The [resources page](resources.md) lists the right places.
