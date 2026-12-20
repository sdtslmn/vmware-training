# Patching and upgrades

## Goal

Keep vCenter and ESXi up to date without downtime for your VMs.

## The order that matters

Always update vCenter first, then the hosts. A newer vCenter can manage older hosts within the supported range. The other way round is not supported.

```mermaid
flowchart LR
    A[Read release notes and compatibility] --> B[Back up vCenter]
    B --> C[Update vCenter]
    C --> D[Update hosts one at a time]
    D --> E[Check and update VMware Tools and VM hardware later]
```

## Before you start

- Read the release notes and the interoperability information for every product in your stack (backup tools, monitoring, storage plug-ins).
- Take a vCenter backup or snapshot of the appliance.
- Check that the cluster can lose one host, so that maintenance mode can move the VMs away.

## Host update, one by one

1. Put the host in **Maintenance mode**. DRS moves the VMs off if it is on, otherwise vMotion them by hand.
2. Apply the update with vSphere Lifecycle Manager, or your vendor's method.
3. Reboot, wait for it to reconnect, exit maintenance mode.
4. Check the host health and move on to the next one.

## After the update

Upgrade VMware Tools and VM compatibility on your own schedule. Both are optional steps that need VM reboots, so plan them in a maintenance window.

## Same in PowerCLI

```powershell
Set-VMHost -VMHost esx01.lab.local -State Maintenance -Evacuate:$true
Get-VMHost | Select Name, Version, Build, ConnectionState
```

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "vSphere Upgrade" and "Managing Host and Cluster Lifecycle". Release notes are on the Broadcom support portal.
