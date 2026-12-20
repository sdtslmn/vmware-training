# Build a home lab

## Goal

A small lab where you can break things safely: one or more ESXi hosts, one vCenter and a few test VMs.

## Option 1: nested lab on one PC

Run ESXi inside VMware Workstation (Windows or Linux) or Fusion (macOS). Check the current Broadcom documentation for the Workstation and Fusion editions available to you.

| Item | Suggested minimum |
|---|---|
| CPU | 8 cores with hardware virtualization on |
| RAM | 32 GB (vCenter alone needs 14 GB or more, depending on size) |
| Disk | 300 GB SSD |
| Network | One NAT or host-only network with a fixed IP range |

Steps in short:

1. Create a VM for ESXi. Choose the ESXi guest OS type and expose hardware virtualization to the guest.
2. Give it 2 or more CPUs, 16 GB RAM and a 40 GB disk for the first host.
3. Boot from the ESXi installer ISO and follow [Install ESXi](../vsphere/install-esxi.md).
4. Repeat for a second host if you want vMotion and HA.

## Option 2: physical mini PCs

Two or three small PCs with 32 GB RAM each work well. Check that the network card is supported by your ESXi version before you buy. Broadcom publishes a compatibility guide, see [resources](../resources.md).

## Name and address plan

Write this down before you install anything. DNS mistakes cause most vCenter install problems.

| Name | Role | Example IP |
|---|---|---|
| dns01 | DNS server for the lab | 192.168.50.10 |
| esx01 | First ESXi host | 192.168.50.21 |
| esx02 | Second ESXi host | 192.168.50.22 |
| vcsa01 | vCenter appliance | 192.168.50.30 |

Create forward and reverse DNS records for every name.

```mermaid
flowchart LR
    PC[Your PC] --> NET[Lab network 192.168.50.0/24]
    NET --> DNS[dns01]
    NET --> ESX1[esx01]
    NET --> ESX2[esx02]
    NET --> VC[vcsa01 vCenter]
    VC -. manages .-> ESX1
    VC -. manages .-> ESX2
```

## Licences

Check the current Broadcom licensing and download options for lab use. They have changed over time, so do not rely on older blog posts. Official starting point: [Broadcom support portal](https://support.broadcom.com).

## Check

You can reach every name by ping and by DNS name, forward and reverse, from your PC.
