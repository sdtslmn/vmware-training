# Troubleshooting deep dive

The basics are in [troubleshooting](../vsphere/troubleshooting.md). This page adds a method and the log paths.

## Method

1. **Define** the problem: what, since when, how many objects, what changed.
2. **Scope**: one VM, one host, one datastore, one network, or all?
3. **Check the obvious**: alarms, events, time sync, DNS, free space.
4. **Compare** with a working object.
5. **Change one thing**, and record it.
6. **Confirm** the fix, and write down the cause.

## Where to look

| Symptom | First places |
|---|---|
| VM will not power on | VM events, `vmware.log`, datastore free space, locks, admission control |
| Host disconnected | `hostd.log`, `vpxa.log`, management network, DNS, time |
| vMotion fails | `vmkernel.log`, `vmkping` on the vMotion network with the same MTU |
| Slow storage | `vmkernel.log`, esxtop `d`/`u`/`v`, array latency |
| Network drop | `esxcli network nic list`, switch port, VLAN and MTU |
| vCenter slow | Disk space on the appliance, service status, database size |

## Useful commands on a host

```text
esxcli network ip interface list
esxcli network nic list
esxcli storage core device list
esxcli software vib list
vmkping -I vmk1 -d -s 8972 10.0.0.12
esxcli system time get
```

`vmkping -d -s 8972` tests a 9000 MTU path without fragmentation.

## On the vCenter appliance

Use the VAMI for service health and disk use. In the appliance shell, `service-control --status --all` lists services, and the logs are under `/var/log/vmware/`.

## Support bundles

When you open a case, collect a log bundle from the host or vCenter, and note the time of the problem with the time zone. Check that clocks are in sync first, or the log times will not line up.

## Habits that save time

- Keep a short change log. Most incidents follow a change.
- Keep reports from good days to compare with.
- Test your monitoring, not only your systems.

## Exercise

Break something safely in the lab: set a wrong VLAN on a vMotion port group. Use only the logs and `vmkping` to find the cause, then fix it.

## Official docs

Search the Broadcom Knowledge Base for the specific error text. Some articles need an account.
