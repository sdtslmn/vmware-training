# Templates and clones

## Goal

Deploy new VMs in minutes from a prepared master copy.

## Clone, template and content library

| Item | Use |
|---|---|
| Clone | A one-off copy of a VM |
| Template | A VM converted so it cannot be powered on, used as a master |
| Content library | A shared catalog of templates and ISOs, can sync between vCenters |

```mermaid
flowchart LR
    GOLD[Prepared VM] --> TPL[Template]
    TPL --> D1[New VM 1]
    TPL --> D2[New VM 2]
    TPL --> D3[New VM 3]
```

## Prepare a good master

1. Install the OS and VMware Tools.
2. Apply updates.
3. Remove anything unique to this machine (logs, machine-specific keys, cloud-init state on Linux).
4. Power it off.
5. Right-click the VM and choose **Template → Convert to Template**.

## Deploy from a template

1. Right-click the template, **New VM from This Template**.
2. Name the VM, choose location, compute resource and datastore.
3. Optionally choose a **customization specification** so the guest gets its own name and IP.
4. Finish and power on.

## Keep templates fresh

Patch the template every month. Convert it back to a VM, update it, convert again. Old templates produce unpatched servers.

## Same in PowerCLI

```powershell
New-VM -Name 'web02' -Template (Get-Template 'tpl-ubuntu-2204') -VMHost (Get-VMHost esx01.lab.local) -Datastore (Get-Datastore 'nfs01')
```

The script [`New-VMFromTemplate.ps1`](../scripts/index.md) adds checks and bulk deployment.

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "Deploy a virtual machine from a template" and "Using content libraries".
