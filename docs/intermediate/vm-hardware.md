# VM hardware in depth

## Version (compatibility)

Each VM has a hardware version. A newer version gives more features, but the VM can only run on hosts that support it. Upgrade the version after all hosts in the cluster are upgraded, and take a snapshot first. A VM must be powered off for an upgrade.

## CPU and memory

- Size to what the workload uses, not to what the vendor asks for. Check real use for a few weeks.
- Enable CPU and memory hot add only if you need it. Hot add can disable some features such as vNUMA.
- Keep the vCPU count inside one physical NUMA node when you can.

## Disks and controllers

| Option | Notes |
|---|---|
| Thin, thick lazy, thick eager | Thin saves space. Eager zeroed thick is for the strictest cases |
| Controller | Use the paravirtual SCSI controller (PVSCSI) for busy disks. NVMe controllers exist for fast storage |
| Multiple controllers | Spreading disks over controllers can raise queue depth for busy databases |

## Network

Use VMXNET3 in modern guests. It is faster and uses less CPU than older adapter types, and it needs VMware Tools.

## Other

- **Snapshots**: delta files grow. Keep them short.
- **Tools**: needed for graceful shutdown, IP reporting, quiescing and drivers.
- **Advanced settings**: change only what a guide or support asks.

## Resize safely with PowerCLI

```powershell
.\Get-VMDiskReport.ps1 -Server vcsa01.lab.local
.\Set-VMResources.ps1 -Server vcsa01.lab.local -Name web01 -NumCpu 2 -MemoryGB 4 -WhatIf
```

## Exercise

Pick a lab VM, record its CPU, memory and disks, and shrink it to half. Watch the guest for a day. Did anything change?

## Official docs

Search Broadcom TechDocs for "vSphere Virtual Machine Administration".
