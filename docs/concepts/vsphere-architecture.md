# vSphere architecture

## The main pieces

```mermaid
flowchart TB
    ADMIN[Administrator] -->|vSphere Client, PowerCLI, API| VC[vCenter Server]
    VC --> SSO[SSO and permissions]
    VC --> DB[(Inventory and performance data)]
    VC --> C1
    subgraph C1[Cluster]
        H1[ESXi host 1]
        H2[ESXi host 2]
        H3[ESXi host 3]
    end
    H1 --- DS[(Shared datastore or vSAN)]
    H2 --- DS
    H3 --- DS
    H1 --- NET{{Virtual and physical network}}
    H2 --- NET
    H3 --- NET
```

## ESXi and vCenter

- **ESXi** runs the VMs. You can manage one host directly through its own web page, the Host Client.
- **vCenter Server** manages many hosts. It adds clusters, vMotion, HA, DRS, templates, permissions, alarms and performance history.

Without vCenter you have a hypervisor. With vCenter you have a platform.

## The inventory tree

vCenter organises objects like this:

```mermaid
flowchart TD
    VC[vCenter] --> DC[Datacenter]
    DC --> CL[Cluster]
    DC --> FOLD[VM folders]
    CL --> HOST[Hosts]
    CL --> RP[Resource pools]
    RP --> VM[VMs]
    DC --> DS[Datastores]
    DC --> NW[Networks]
```

## Services you will meet

| Service | What it does |
|---|---|
| vCenter SSO | Logins and identity sources, default domain `vsphere.local` |
| Permissions | Roles assigned to users or groups on inventory objects |
| Tags and categories | Labels for grouping and automation |
| Content library | Shared store of templates and ISOs |
| Lifecycle management | Patching and upgrading hosts at scale |

## Networks you will meet

Every host usually has separate traffic types: management, vMotion, storage (iSCSI, NFS or vSAN) and VM traffic. In a lab they can share one network. In production they are normally separated by VLAN.

## Official docs

- [Broadcom TechDocs](https://techdocs.broadcom.com): search for "vSphere" and your version for the architecture overview.
