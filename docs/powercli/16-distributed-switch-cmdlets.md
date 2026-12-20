# Distributed switch cmdlets

Read [distributed switches](../intermediate/distributed-switches.md) first. These are the cmdlets you will use.

## Inspect

```powershell
Get-VDSwitch
Get-VDSwitch -Name vds-lab | Select Name, Version, Mtu, NumPorts
Get-VDPortgroup -VDSwitch vds-lab | Select Name, VlanConfiguration, NumPorts
Get-VDSwitch -Name vds-lab | Get-VMHost
```

## Create

```powershell
$dc  = Get-Datacenter Lab
$vds = New-VDSwitch -Name vds-lab -Location $dc -NumUplinkPorts 2 -Mtu 1500
New-VDPortgroup -VDSwitch $vds -Name pg-app -VlanId 20
New-VDPortgroup -VDSwitch $vds -Name pg-vmotion -VlanId 30
```

## Add hosts and NICs

```powershell
$h = Get-VMHost esx01.lab.local
Add-VDSwitchVMHost -VDSwitch $vds -VMHost $h
$nic = Get-VMHostNetworkAdapter -VMHost $h -Physical -Name vmnic1
Add-VDSwitchPhysicalNetworkAdapter -DistributedSwitch $vds -VMHostPhysicalNic $nic -Confirm:$false
```

## Move VMs

```powershell
Get-VM web01 | Get-NetworkAdapter | Set-NetworkAdapter -Portgroup (Get-VDPortgroup pg-app) -Confirm:$false
```

For many VMs use `Set-VMNetworkBulk.ps1` with a CSV and `-WhatIf`.

## Backup the configuration

```powershell
Export-VDSwitch -VDSwitch $vds -Destination .\vds-lab.zip
```

Do this before any change.

## Cautions

- Moving the NIC that carries management traffic can cut you off. Move one NIC first, keep the other on the old switch, and test.
- Use `-WhatIf` where a cmdlet supports it, and test on one host.

## Exercise

Build a vDS with two port groups in your lab, add one host, and migrate one test VM. Export the switch configuration.
