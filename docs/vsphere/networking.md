# Virtual networking

## Goal

Understand how VMs reach the network and set up a standard switch with a port group for VMs.

## The model

```mermaid
flowchart LR
    VM1[VM NIC] --> PG[Port group: VM Network]
    VM2[VM NIC] --> PG
    PG --> VS[vSwitch0]
    VMK[VMkernel vmk0: management] --> VS
    VS --> UP[Uplink vmnic0]
    UP --> PSW[Physical switch]
```

- **Physical NIC (vmnic)**: the real network port on the host, used as an uplink.
- **vSwitch**: a software switch inside the host.
- **Port group**: where a VM adapter connects. Usually carries one VLAN.
- **VMkernel adapter (vmk)**: the host's own network interface for management, vMotion, vSAN or storage traffic.

## Standard and distributed switches

| | Standard switch | Distributed switch |
|---|---|---|
| Scope | One host | Many hosts, defined in vCenter |
| Configure | On every host | Once |
| Good for | Labs, small setups, management | Clusters, consistent networking |

## Steps: add a port group

1. In the vSphere Client select the host, then **Configure → Networking → Virtual switches**.
2. Choose **Add Networking → Virtual Machine Port Group for a Standard Switch**.
3. Select the existing standard switch, name the port group (for example `VM-Servers`), and set the VLAN ID (0 for none).
4. Finish.

## Steps: enable vMotion on a VMkernel adapter

1. **Add Networking → VMkernel Network Adapter**.
2. Pick the switch and port group, set an IP address on a separate subnet if you can.
3. Under **Enabled services** tick **vMotion**.

## Same in PowerCLI

```powershell
$esx = Get-VMHost -Name esx01.lab.local
$vs  = Get-VirtualSwitch -VMHost $esx -Name vSwitch0
New-VirtualPortGroup -VirtualSwitch $vs -Name 'VM-Servers' -VLanId 0
```

More in [PowerCLI storage and network](../powercli/05-storage-network.md).

## Common mistakes

- Wrong VLAN ID on the port group. The VM gets no IP.
- Only one uplink, so a cable pull cuts the host off. Add a second uplink where you can.
- VMkernel traffic types sharing one network in production.

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "vSphere Networking" for your version.
