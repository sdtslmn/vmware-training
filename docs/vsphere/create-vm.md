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

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "vSphere Virtual Machine Administration".
