# Create a virtual machine

## Goal

A working VM with an operating system and VMware Tools.

## Before you start

- A datastore with free space and an ISO you can reach, either uploaded to a datastore or in a content library.
- A port group for the VM.

## Steps

1. In the vSphere Client choose **New Virtual Machine** on the cluster or host.
2. Select **Create a new virtual machine**, give it a name and a folder.
3. Pick the compute resource, then the datastore.
4. Compatibility: leave the default unless you need to move the VM to older hosts.
5. Choose the guest OS family and version. This sets sensible defaults.
6. Customise hardware:
    - CPU: start with 2.
    - Memory: start small, you can raise it later.
    - Disk: thin provisioned, size for the OS and data.
    - Network: your VM port group.
    - CD/DVD: datastore ISO, tick **Connect at power on**.
7. Finish, power the VM on and open the console.
8. Install the guest OS.
9. Install VMware Tools (or open-vm-tools on most Linux distributions).

!!! tip "Do not oversize"
    More virtual CPUs does not make a VM faster. A VM with too many vCPUs can wait longer for CPU time. Start small and raise it if monitoring shows a need.

## Same in PowerCLI

```powershell
New-VM -Name 'test01' -VMHost (Get-VMHost esx01.lab.local) -Datastore (Get-Datastore 'nfs01') `
       -NumCpu 2 -MemoryGB 4 -DiskGB 40 -DiskStorageFormat Thin -NetworkName 'VM-Servers' -GuestId 'ubuntu64Guest'
Start-VM -VM 'test01'
```

See [VM lifecycle with PowerCLI](../powercli/03-vm-lifecycle.md).

## Check

- The VM is powered on and shows an IP address.
- The VMware Tools status is **Running** in the summary tab.

## What the screens look like

These figures are schematic drawings made for this guide. They show the fields and values that matter, not the exact look of your version. The real screens differ a little between releases.

![New Virtual Machine: creation type: Start with a new VM. Templates come later.](../assets/img/set05-01-new-vm-start.svg)

*New Virtual Machine: creation type. Start with a new VM. Templates come later.*

![New VM: compute resource: With DRS on, choose the cluster and let DRS place the VM.](../assets/img/set05-02-compute-resource.svg)

*New VM: compute resource. With DRS on, choose the cluster and let DRS place the VM.*

![New VM: guest OS: Pick the closest match. It sets virtual hardware defaults.](../assets/img/set05-03-guest-os.svg)

*New VM: guest OS. Pick the closest match. It sets virtual hardware defaults.*

![New VM: customize hardware: Start small. You can add CPU and memory later.](../assets/img/set05-04-customize-hardware.svg)

*New VM: customize hardware. Start small. You can add CPU and memory later.*

![New VM: CD/DVD drive: Tick Connect at power on, or the VM will not boot from the ISO.](../assets/img/set05-05-cd-datastore-iso.svg)

*New VM: CD/DVD drive. Tick Connect at power on, or the VM will not boot from the ISO.*

![VM summary: web01: VMware Tools running means the guest reports its IP and can shut down cleanly.](../assets/img/set05-06-vm-summary.svg)

*VM summary: web01. VMware Tools running means the guest reports its IP and can shut down cleanly.*

![VM web console: guest OS install: The console shows the guest installer. Press Ctrl+Alt to release the mouse.](../assets/img/set05-07-vm-console.svg)

*VM web console: guest OS install. The console shows the guest installer. Press Ctrl+Alt to release the mouse.*

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "vSphere Virtual Machine Administration".

