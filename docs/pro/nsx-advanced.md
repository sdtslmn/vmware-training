# NSX in depth

Read [NSX basics](../nsx/basics.md) first. This page covers the design ideas that matter once you run NSX for real.

## Planes

| Plane | Role |
|---|---|
| Management | NSX Manager cluster: API, UI, configuration |
| Control | Computes and distributes the network state |
| Data | Hosts and edge nodes forward the traffic |

## Logical networking

- **Segments** are logical L2 networks, carried over an overlay (Geneve) between transport nodes.
- **Tier-1 and Tier-0 gateways** route between segments and to the physical network. A Tier-1 usually belongs to a tenant or an application. A Tier-0 connects to the outside by static routes or BGP.
- **Edge nodes** host the gateway services that need a centralised point: NAT, load balancing, VPN and the north-south path.
- **MTU**: the underlay must carry the overlay. Use at least 1700, and common practice is 9000 for the transport network. Mismatched MTU is the most common first failure.

## Distributed firewall

The distributed firewall (DFW) filters traffic at the VM's virtual NIC, in the host, for east-west traffic.

| Practice | Why |
|---|---|
| Group by tags, not IPs | Rules follow the workload |
| Start with allow-all and logging, then tighten | Avoids outages |
| Use categories (Infrastructure, Environment, Application) | Clear order of evaluation |
| Add a default deny last | Zero-trust end state |

## Operations

- Back up NSX Manager on a schedule to a remote target.
- Upgrade in the documented order: Manager first, then edges, then hosts. Read the upgrade checklist.
- Use Traceflow to test a path and see where a packet is dropped.

## Exercise

In a lab, create two segments, a Tier-1 gateway and two VMs. Use Traceflow to test a path. Then add a DFW rule that blocks one VM from the other, and test again.

## Official docs

Search Broadcom TechDocs for "NSX Administration Guide" and "NSX Installation Guide".
