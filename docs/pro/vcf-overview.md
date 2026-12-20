# VMware Cloud Foundation overview

VMware Cloud Foundation (VCF) is the packaged platform from Broadcom that combines compute (vSphere), storage (vSAN), networking (NSX) and management and operations tools, with lifecycle management for the whole stack.

!!! note
    Broadcom changes product packaging and names often. Treat this page as a map, and confirm current names and contents on the Broadcom site.

## Why it exists

Running vSphere, vSAN and NSX as separate products means separate upgrade orders and compatibility checks. VCF defines a tested set of versions, and its tooling upgrades them as a set.

## Key ideas

| Idea | Meaning |
|---|---|
| Management domain | The first cluster. Holds the management VMs |
| Workload domain | A set of clusters for applications, with its own vCenter and NSX |
| Fleet-level management | Tools to deploy, upgrade and monitor the domains |
| Bill of materials | The tested version list for one release |

## What changes for your daily work

- You still use vSphere, PowerCLI and the same operations skills.
- Upgrades and some changes go through the VCF tooling, not by hand.
- Some manual changes (for example patching a host outside the lifecycle tool) can break the supported state.

## Learning path

1. Master vSphere, vSAN and NSX on their own first.
2. Read the VCF architecture and planning documents.
3. Build a nested lab if you have the capacity, or use an official lab environment if one is offered.
4. Read the current exam guides under [certification pointers](../start/certification.md).

## Official docs

Search the Broadcom TechDocs for "VMware Cloud Foundation".
