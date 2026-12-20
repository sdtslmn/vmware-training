# Storage and datastores

## Goal

Know the datastore types and add one for VMs.

## Datastore types

| Type | What it is | Typical use |
|---|---|---|
| VMFS | Cluster file system on block storage (local disk, FC, iSCSI) | Most general use |
| NFS | A share from an NFS server | Simple shared storage, labs |
| vSAN | Pooled local disks in a cluster | Hyperconverged clusters, see [vSAN](../vsan/basics.md) |
| vVols | Array-managed storage objects per VM | Arrays with vVols support |

```mermaid
flowchart LR
    VM[VM disk .vmdk] --> DS[Datastore]
    DS --> VMFS[VMFS on LUN or local disk]
    DS --> NFS[NFS share]
    DS --> VSAN[vSAN pool]
```

## Thin and thick disks

| Format | Behaviour |
|---|---|
| Thin | Space is used as data is written. Saves space, can overcommit the datastore. |
| Thick lazy zeroed | Space is reserved up front, blocks zeroed on first write. |
| Thick eager zeroed | Space reserved and zeroed at creation. Needed by some clustering features. |

Thin is fine for most labs and many production VMs. Watch free space on the datastore, because a full datastore stops VMs.

## Steps: create a VMFS datastore

1. Select the host, **Configure → Storage → Storage Devices** and confirm the disk is visible.
2. Right-click the host, **Storage → New Datastore**.
3. Choose **VMFS**, name it, select the device, keep the default partition layout and finish.

## Steps: add an NFS datastore

1. **Storage → New Datastore → NFS**.
2. Choose the NFS version your server supports, enter the datastore name, the server and the share path.
3. Finish and check it shows as accessible.

## Same in PowerCLI

```powershell
Get-Datastore | Select Name, Type, CapacityGB, FreeSpaceGB
New-Datastore -Nfs -VMHost (Get-VMHost esx01.lab.local) -Name 'nfs01' -NfsHost 192.168.50.5 -Path '/export/vmware'
```

## Check

The datastore appears on every host that should see it, with free space shown.

## What the screens look like

These figures are schematic drawings made for this guide. They show the fields and values that matter, not the exact look of your version. The real screens differ a little between releases.

![Host, Configure, Storage Devices: A device must be visible here before you can build a VMFS datastore on it.](../assets/img/set04-01-storage-devices.svg)

*Host, Configure, Storage Devices. A device must be visible here before you can build a VMFS datastore on it.*

![New Datastore: type: VMFS for local and block devices, NFS for file shares.](../assets/img/set04-02-new-datastore-type.svg)

*New Datastore: type. VMFS for local and block devices, NFS for file shares.*

![New Datastore: NFS share details: Check the export allows the host IP, and the folder path matches the server.](../assets/img/set04-03-nfs-details.svg)

*New Datastore: NFS share details. Check the export allows the host IP, and the folder path matches the server.*

![Datastore summary: Watch Free. Keep at least 20 percent free for snapshots and growth.](../assets/img/set04-04-datastore-summary.svg)

*Datastore summary. Watch Free. Keep at least 20 percent free for snapshots and growth.*

![Datastore file browser: Each VM has a folder. ISO files are often kept in their own folder.](../assets/img/set04-05-datastore-files.svg)

*Datastore file browser. Each VM has a folder. ISO files are often kept in their own folder.*

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "vSphere Storage".

