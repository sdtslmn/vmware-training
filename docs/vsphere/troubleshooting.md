# Troubleshooting basics

## Work from the outside in

```mermaid
flowchart TD
    A[Symptom] --> B{Can you reach it?}
    B -- No --> N[Network, DNS, firewall, host or VM powered off]
    B -- Yes --> C{Is the object healthy in vCenter?}
    C -- No --> D[Check events, alarms, host connection state]
    C -- Yes --> E[Check guest OS, VMware Tools, resources]
```

## Common problems

| Symptom | First checks |
|---|---|
| Cannot add host to vCenter | DNS in both directions, time, firewall on ports to the host, correct `root` password |
| VM has no network | Port group VLAN, the VM adapter is connected, the uplink is up, guest IP settings |
| vMotion fails | VMkernel adapter vMotion enabled on both hosts, can ping between vMotion adapters, same VM networks on both hosts, CPU compatibility |
| Datastore full | Snapshots, thin disks that grew, old ISOs, orphaned files |
| VM slow | CPU ready time, memory ballooning or swapping, datastore latency, an old snapshot chain |
| Host shows "not responding" | Management network, the management agents, host crashed or powered off |
| VM will not power on | Datastore space, a missing ISO or device, locked disk files, resource reservations |
| Certificate warnings | Self-signed certificates, replace with your own CA in production |

## Where to look

- **Events and Tasks** in vCenter for what happened and who did it.
- **Monitor → Performance** charts for CPU, memory, disk and network.
- Logs: `/var/log/hostd.log`, `/var/log/vpxa.log` and `/var/log/vmkernel.log` on ESXi, and the VM's `vmware.log` in its folder.

## PowerCLI helpers

```powershell
Get-VIEvent -Entity (Get-VM 'test01') -MaxSamples 50 | Select CreatedTime, UserName, FullFormattedMessage
Get-Stat -Entity (Get-VM 'test01') -Stat 'cpu.usage.average' -Realtime -MaxSamples 20
```

## Getting help

- Search the [Broadcom Community](https://community.broadcom.com/vmware-cloud-foundation) and public knowledge base articles first.
- When you post a question, include the exact version and build, what you changed, the exact error text, and what you already tried.
- For a support case, collect a support bundle for the affected host or vCenter.
