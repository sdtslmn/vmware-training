# Glossary

| Term | Meaning |
|---|---|
| Hypervisor | Software that runs virtual machines on physical hardware. ESXi is VMware's hypervisor. |
| ESXi | The hypervisor you install on a server. It has a small management interface of its own. |
| vCenter Server | The management server for many ESXi hosts. Most features need it. Usually deployed as an appliance (VCSA). |
| vSphere Client | The web interface used to manage vCenter and ESXi. |
| VM | Virtual machine: virtual CPU, memory, disks and network adapters, stored as files. |
| VMDK | A virtual disk file. |
| VMX | The VM configuration file. |
| VMware Tools | Drivers and services installed in the guest OS for better performance and clean shutdown. |
| Datastore | A storage location for VM files. Can be VMFS, NFS, vSAN or vVols. |
| VMFS | VMware's cluster file system for block storage. |
| Cluster | A group of hosts managed together for HA, DRS and vSAN. |
| vMotion | Move a running VM from one host to another without downtime. |
| Storage vMotion | Move a running VM's files from one datastore to another. |
| HA | High Availability. Restarts VMs on other hosts after a host failure. |
| DRS | Distributed Resource Scheduler. Balances VM load across hosts in a cluster. |
| vSwitch | Virtual switch. A standard switch lives on one host, a distributed switch spans hosts. |
| Port group | A named group of ports on a virtual switch, normally one VLAN. |
| VMkernel adapter | A host network interface used for management, vMotion, storage or vSAN traffic. |
| Snapshot | A point-in-time state of a VM's disks, and optionally memory. Not a backup. |
| Template | A VM turned into a master copy used to deploy new VMs. |
| Content library | A store for templates, ISOs and OVF files shared across vCenters. |
| vSAN | VMware's software-defined storage that pools local disks in cluster hosts. |
| NSX | VMware's software-defined networking and security platform. |
| PowerCLI | A PowerShell module for managing vSphere and related products. |
| SSO | Single Sign-On. The vCenter identity service, default domain `vsphere.local`. |
| VCF | VMware Cloud Foundation, the full-stack bundle that includes vSphere, vSAN and NSX. |
