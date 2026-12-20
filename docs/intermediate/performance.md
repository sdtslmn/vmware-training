# Performance basics

Most performance problems in a vSphere environment come from four resources: CPU, memory, storage and network. Check them in that order of habit, and always compare with a normal baseline.

## CPU

| Counter | What it tells you | Worry when |
|---|---|---|
| Usage | How busy | Consistently very high |
| Ready | VM waited for a physical CPU | Roughly above 5 percent per vCPU |
| Co-stop | Multi-vCPU VM waited for all vCPUs | Above a few percent |

A VM with many vCPUs can be slower than one with fewer, because it must wait for more cores at the same time. Start small and add.

## Memory

| Counter | Meaning |
|---|---|
| Consumed, Active | How much the VM holds and uses |
| Ballooning | The host asked the guest to give memory back |
| Swapping | The host swapped VM memory to disk. This hurts performance |

Ballooning without swapping is an early warning. Swapping is a problem.

## Storage

Look at latency, not only throughput. For a datastore, read and write latency over about 20 to 30 ms for a sustained period usually means users notice. Check the device latency and the kernel latency to see whether the delay is in the array or in the host queue.

## Network

Check dropped packets and the link speed. A NIC that fell back to a lower speed or a wrong MTU somewhere in the path are common causes.

## esxtop in a few lines

Open an SSH session to the host and run `esxtop`. Press:

- `c` for CPU (watch `%RDY`, `%CSTP`)
- `m` for memory (watch `MCTLSZ`, `SWCUR`)
- `d` for disk adapters, `u` for devices, `v` for VM disks (watch `DAVG`, `KAVG`, `GAVG`)
- `n` for network

Use `esxtop -b -n 60 -d 5 > capture.csv` to save a batch capture for later.

## From PowerCLI

```powershell
.\Get-VMPerformanceSummary.ps1 -Server vcsa01.lab.local
.\Get-HostOvercommitReport.ps1 -Server vcsa01.lab.local
Get-Stat -Entity (Get-VM web01) -Stat cpu.ready.summation -Realtime -MaxSamples 15
```

## Exercise

Create CPU load in one VM with two vCPUs on a small host, watch `%RDY`, and then reduce the vCPUs to one. Compare the results.

## Official docs

Search Broadcom TechDocs for "vSphere Monitoring and Performance" and "esxtop".
