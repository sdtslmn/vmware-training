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

## What the screens look like

These figures are schematic drawings made for this guide. They show the fields and values that matter, not the exact look of your version. The real screens differ a little between releases.

![VCSA installer: start page: Run the installer from a laptop on the same network as the host.](../assets/img/set02-01-installer-menu.svg)

*VCSA installer: start page. Run the installer from a laptop on the same network as the host.*

![VCSA stage 1: deployment target: Stage 1 deploys the appliance VM onto this ESXi host.](../assets/img/set02-02-target-host.svg)

*VCSA stage 1: deployment target. Stage 1 deploys the appliance VM onto this ESXi host.*

![VCSA stage 1: deployment size: A lab uses Tiny. Check the exact sizes in the Broadcom sizing guide.](../assets/img/set02-03-deployment-size.svg)

*VCSA stage 1: deployment size. A lab uses Tiny. Check the exact sizes in the Broadcom sizing guide.*

![VCSA stage 1: network settings: Create the DNS A and PTR records for the FQDN before you run this step.](../assets/img/set02-04-network-settings.svg)

*VCSA stage 1: network settings. Create the DNS A and PTR records for the FQDN before you run this step.*

![VCSA stage 2: SSO configuration: Stage 2 configures the appliance. Keep the SSO domain name simple.](../assets/img/set02-05-stage2-sso.svg)

*VCSA stage 2: SSO configuration. Stage 2 configures the appliance. Keep the SSO domain name simple.*

![vSphere Client: sign in: Open https://vcsa01.lab.local/ in a browser.](../assets/img/set02-06-client-login.svg)

*vSphere Client: sign in. Open https://vcsa01.lab.local/ in a browser.*

![Add Host wizard: Use the FQDN so the host name stays valid if the IP changes.](../assets/img/set02-07-add-host.svg)

*Add Host wizard. Use the FQDN so the host name stays valid if the IP changes.*

![vSphere Client: Hosts and Clusters: Order: vCenter, datacenter, cluster, hosts. VMs live under the hosts.](../assets/img/set02-08-inventory-tree.svg)

*vSphere Client: Hosts and Clusters. Order: vCenter, datacenter, cluster, hosts. VMs live under the hosts.*

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "vCenter Server Installation and Setup" for your version, which lists sizing and requirements.

