# Get-View and the vSphere API

PowerCLI cmdlets wrap the vSphere API. `Get-View` gives you the raw API objects. They are faster for large reads and expose properties the cmdlets do not.

## Every object has ExtensionData

```powershell
$vm = Get-VM web01
$vm.ExtensionData.Config.Hardware.NumCPU
$vm.ExtensionData.Runtime.BootTime
$vm.ExtensionData.Guest.ToolsRunningStatus
```

## Get-View for bulk reads

```powershell
Get-View -ViewType VirtualMachine -Property Name, Runtime.PowerState, Config.Hardware.MemoryMB |
    Select-Object Name, @{N='State';E={$_.Runtime.PowerState}}, @{N='MemMB';E={$_.Config.Hardware.MemoryMB}}
```

The `-Property` list is the important part. It tells vCenter to return only those fields, so the call is much faster on large environments.

## Common view types

`VirtualMachine`, `HostSystem`, `ClusterComputeResource`, `Datastore`, `Network`, `ResourcePool`, `Folder`.

## Calling methods

Some tasks only exist in the API, for example reconfiguring with a spec:

```powershell
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
$spec.Tools = New-Object VMware.Vim.ToolsConfigInfo
$spec.Tools.ToolsUpgradePolicy = 'upgradeAtPowerCycle'
$vm.ExtensionData.ReconfigVM($spec)
```

`Set-VMToolsUpgradePolicy.ps1` in the script library uses this exact pattern, with a `-WhatIf` guard.

## Refresh the view

A view is a snapshot. Call `$view.UpdateViewData()` to refresh it, or get it again.

## Compare the speed

```powershell
Measure-Command { Get-VM | Select Name } | Select TotalSeconds
Measure-Command { Get-View -ViewType VirtualMachine -Property Name | Select Name } | Select TotalSeconds
```

On a big vCenter the second call can be many times faster.

## Rules of thumb

- Use cmdlets for changes, so you get friendly errors and `-WhatIf`.
- Use `Get-View` with `-Property` for large reports.
- Look up property names in the API reference on the Broadcom developer site.

## Exercise

Write a report of all VMs with name, power state and Tools version using only `Get-View`, and compare the time with the cmdlet version.
