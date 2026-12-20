# Install PowerCLI and connect

## Goal

PowerCLI installed, configured and connected to your vCenter.

## What PowerCLI is

PowerCLI is a set of PowerShell modules for VMware products. You type cmdlets such as `Get-VM`, and PowerShell sends the request to the vCenter API. Anything you can do in the vSphere Client, and a lot more, can be scripted.

```mermaid
flowchart LR
    PS[PowerShell 7 and PowerCLI] -->|HTTPS API| VC[vCenter Server]
    VC --> H[ESXi hosts and VMs]
```

## Before you start

- PowerShell 7 on Windows, Linux or macOS. Check with `$PSVersionTable.PSVersion`.
- Network access from your PC to vCenter on port 443.
- A vCenter account. For learning, use your lab admin. For real work, see [credentials and security](08-credentials-security.md).

## Install

!!! note "The module name changed"
    Starting with version 9, Broadcom renamed PowerCLI to **VCF PowerCLI**, and the PowerShell module is now `VCF.PowerCLI`. It continues the old `VMware.PowerCLI` module, which is now marked deprecated on the PowerShell Gallery. Broadcom states that existing cmdlets and scripts keep working. Older tutorials still say `VMware.PowerCLI`. Use the new name, and do not install both modules on one machine.

```powershell
Install-Module -Name VCF.PowerCLI -Scope CurrentUser
```

Accept the prompt about the PowerShell Gallery repository. Then confirm:

```powershell
Get-Module -Name VCF.PowerCLI -ListAvailable | Select Name, Version
```

To update later:

```powershell
Update-Module -Name VCF.PowerCLI
```

If you already have the old module, remove it first:

```powershell
Uninstall-Module -Name VMware.PowerCLI -AllVersions -Force
```

Offline installation is described in the [official installation guide](https://developer.broadcom.com/powercli/installation-guide).

## First-time configuration

```powershell
# Do not send usage data (you can choose either way)
Set-PowerCLIConfiguration -Scope User -ParticipateInCEIP $false -Confirm:$false

# Lab only: accept the self-signed vCenter certificate
Set-PowerCLIConfiguration -Scope User -InvalidCertificateAction Ignore -Confirm:$false
```

!!! warning "Certificates"
    `Ignore` is fine in a lab. In production install your CA certificate and keep the default of `Unset`/`Warn`, so you notice a fake vCenter.

## Connect

```powershell
$cred = Get-Credential
Connect-VIServer -Server vcsa01.lab.local -Credential $cred
```

The cmdlet output shows the server and your user. Your connection is stored in `$global:DefaultVIServers`.

## Check

```powershell
Get-VM | Select -First 5
$global:DefaultVIServer | Select Name, Version, Build
```

## Disconnect

```powershell
Disconnect-VIServer -Server * -Confirm:$false
```

## Learn the cmdlets

```powershell
Get-Command -Module VMware.VimAutomation.Core | Measure-Object
Get-Command *-VM
Get-Help Get-VM -Examples
```

## Official docs

The cmdlet reference lives on [developer.broadcom.com/powercli](https://developer.broadcom.com/powercli). The module is on the [PowerShell Gallery](https://www.powershellgallery.com/packages/VCF.PowerCLI).
