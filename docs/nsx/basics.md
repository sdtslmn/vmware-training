# NSX basics

## Goal

Understand the problem NSX solves and the main building blocks, before you try a lab.

## The idea

With vSphere networking, the physical network still does most of the work. NSX moves networking and security into software. You can create switches, routers and firewalls as objects, without touching the physical network each time.

```mermaid
flowchart TB
    subgraph Management plane
        NM[NSX Manager]
    end
    subgraph Data plane
        T1[Segment A] --- R[Tier-1 gateway]
        T2[Segment B] --- R
        R --- T0[Tier-0 gateway]
    end
    NM -. configures .-> Data
    T0 --> PHY[Physical network]
```

## Main building blocks

| Term | Meaning |
|---|---|
| NSX Manager | The management and control component, normally a small cluster of appliances |
| Transport node | A host or edge that takes part in NSX networking |
| Segment | A virtual Layer 2 network, like a port group |
| Tier-1 gateway | Routes between segments of one tenant or app |
| Tier-0 gateway | Connects NSX to the physical network |
| Edge node | Runs gateway services such as routing, NAT and load balancing |
| Distributed firewall | A firewall applied at each VM network card, not at a network choke point |
| Overlay | Layer 2 networks carried over the physical network with encapsulation (Geneve) |

## Why people use it

- **Micro-segmentation**: firewall rules between VMs on the same network.
- **Faster delivery**: new networks and rules as code, no physical change.
- **Consistent policy**: rules follow the VM when it moves.

## What it needs

- Hosts on a supported vSphere version, with enough MTU on the physical network for the overlay (the usual guidance is a larger MTU than 1500, check the documentation for your version).
- NSX Manager appliances sized for your environment.
- IP pools for tunnel endpoints.
- A licence that includes NSX, for example through VCF.

## A first lab path

1. Read the NSX installation overview for your version.
2. Deploy NSX Manager.
3. Prepare the hosts as transport nodes.
4. Create an overlay transport zone and two segments.
5. Attach two test VMs, one per segment, and connect them through a Tier-1 gateway.
6. Add a distributed firewall rule that blocks traffic between them, then allow it again.

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "NSX Installation Guide" and "NSX Administration Guide" for your version. There is also an NSX community on the [Broadcom Community](https://community.broadcom.com/vmware-cloud-foundation).
