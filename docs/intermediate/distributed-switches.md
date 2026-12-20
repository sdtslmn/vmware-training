# Distributed switches

A vSphere Distributed Switch (vDS) is one switch that spans all hosts in a data center. You configure it once in vCenter, and every host that joins gets the same port groups.

```mermaid
flowchart LR
    VC[vCenter: vDS configuration] --> H1[Host 1: uplink to physical switch]
    VC --> H2[Host 2: uplink to physical switch]
    VC --> H3[Host 3: uplink to physical switch]
```

## Why use it

- One place to change VLANs and policies
- Network I/O Control to protect vMotion and storage traffic
- Port mirroring, NetFlow and LACP support
- Required by some other features

## Parts

| Part | Meaning |
|---|---|
| Uplink port group | The physical NICs of all hosts, grouped into uplinks |
| Distributed port group | A network for VMs or VMkernel adapters, with a VLAN and policies |
| Teaming and failover | How traffic uses the uplinks |
| Network I/O Control | Shares and limits per traffic type |

## Create one with PowerCLI

```powershell
$dc = Get-Datacenter -Name Lab
$vds = New-VDSwitch -Name vds-lab -Location $dc -NumUplinkPorts 2 -Mtu 1500
New-VDPortgroup -VDSwitch $vds -Name pg-app -VlanId 20
Get-VMHost | ForEach-Object { Add-VDSwitchVMHost -VDSwitch $vds -VMHost $_ }
```

Adding physical NICs and moving VMkernel adapters is the risky part. Do it one host at a time, and keep one management path alive. See [PowerCLI 16](../powercli/16-distributed-switch-cmdlets.md).

## Safe migration order

1. Create the vDS and port groups with the same VLANs as the standard switch.
2. Add one host. Move a spare NIC to the vDS.
3. Move VMs to the new port group, and test.
4. Move the VMkernel adapters, then the last NIC.
5. Repeat for each host.

## Exercise

Build `vds-lab` in your lab, with port groups for VM traffic and vMotion, and move a test VM to it. Confirm with `Get-NetworkAdapter` that the VM uses the new port group.

## Official docs

Search Broadcom TechDocs for "vSphere Networking" and "vSphere Distributed Switch".
