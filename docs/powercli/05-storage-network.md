# Storage and network

## Goal

Report on datastores, and create standard and distributed networking objects.

## Datastores

```powershell
Get-Datastore | Select Name, Type, CapacityGB, FreeSpaceGB,
    @{N='FreePct'; E={[math]::Round(($_.FreeSpaceGB / $_.CapacityGB) * 100, 1)}} |
    Sort-Object FreePct
```

Create an NFS datastore on a host:

```powershell
New-Datastore -Nfs -VMHost (Get-VMHost 'esx01.lab.local') -Name 'nfs01' -NfsHost '192.168.50.5' -Path '/export/vmware'
```

Rename one:

```powershell
Set-Datastore -Datastore 'datastore1' -Name 'esx01-local'
```

Which VMs sit on a datastore:

```powershell
Get-Datastore 'nfs01' | Get-VM | Select Name, UsedSpaceGB
```

## Standard switches

```powershell
$esx = Get-VMHost 'esx01.lab.local'
Get-VirtualSwitch -VMHost $esx -Standard
$vs = New-VirtualSwitch -VMHost $esx -Name 'vSwitch1' -Nic 'vmnic1'
New-VirtualPortGroup -VirtualSwitch $vs -Name 'VM-DMZ' -VLanId 20
```

Add a VMkernel adapter for vMotion:

```powershell
New-VMHostNetworkAdapter -VMHost $esx -VirtualSwitch $vs -PortGroup 'vMotion' -IP '192.168.60.21' -SubnetMask '255.255.255.0' -VMotionEnabled:$true
```

## Distributed switches

Distributed switch cmdlets are in the VMware.VimAutomation.Vds module, which is part of PowerCLI.

```powershell
Get-VDSwitch
Get-VDPortgroup | Select Name, VlanConfiguration
New-VDPortgroup -VDSwitch (Get-VDSwitch 'dvs-lab') -Name 'dvpg-web' -VlanId 30
```

## VM network checks

```powershell
Get-VM | Get-NetworkAdapter | Select @{N='VM';E={$_.Parent.Name}}, Name, NetworkName, Type, MacAddress
```

## Check

Compare the PowerCLI output with what the vSphere Client shows for the same host or switch.

## Official docs

Cmdlet details for each command are on [developer.broadcom.com/powercli](https://developer.broadcom.com/powercli).
