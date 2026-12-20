# Deploy vCenter Server

## Goal

A vCenter Server Appliance (VCSA) managing your ESXi hosts.

## Before you start

- At least one ESXi host that is reachable and has free storage.
- Forward and reverse DNS for the vCenter name. This is the number one cause of failed installs.
- The VCSA installer ISO from the Broadcom support portal.
- Time in sync on the host and your PC. A few minutes of drift can break the deployment.

## The two stages

```mermaid
flowchart LR
    A[Stage 1: deploy the appliance onto an ESXi host] --> B[Stage 2: configure SSO, time and network settings]
    B --> C[vSphere Client ready]
```

## Steps

1. Mount the ISO on your PC and run the installer from the `vcsa-ui-installer` folder for your OS.
2. Choose **Install**.
3. **Stage 1**: enter the target ESXi host and its `root` login, set the appliance VM name and root password, pick a deployment size (Tiny is fine for a small lab), pick a datastore, then the network, IP, DNS name and gateway.
4. Finish stage 1. The installer copies the appliance onto the host.
5. **Stage 2**: set time sync (use NTP) and SSO. Create a new SSO domain, normally `vsphere.local`, and set the SSO administrator password.
6. Finish and wait for the install to complete.
7. Browse to `https://<vcenter-fqdn>/ui` and sign in as `administrator@vsphere.local`.

## First tasks in vCenter

1. Right-click the vCenter name, choose **New Datacenter**.
2. Right-click the datacenter, choose **New Cluster**. Leave HA and DRS off for now.
3. Right-click the cluster, **Add Host**, and enter the ESXi host name and its `root` login.

## Check

- The vSphere Client loads without errors.
- Every host shows as **Connected** in **Hosts and Clusters**.
- Time on host and vCenter match.

## Same in PowerCLI

```powershell
Connect-VIServer -Server vcsa01.lab.local
New-Datacenter -Name 'Lab' -Location (Get-Folder -NoRecursion)
New-Cluster -Name 'Lab-Cluster' -Location (Get-Datacenter -Name 'Lab')
Add-VMHost -Name esx01.lab.local -Location (Get-Cluster -Name 'Lab-Cluster') -User root -Force
```

You will be asked for the password. Details in [PowerCLI inventory](../powercli/02-inventory.md).

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "vCenter Server Installation and Setup" for your version, which lists sizing and requirements.
