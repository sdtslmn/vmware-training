# vCenter backup and recovery

vCenter holds your inventory, permissions and configuration. If you lose it, the hosts and VMs keep running, but you lose management, and rebuilding it by hand is slow.

## File-based backup

The vCenter Server Appliance Management Interface (VAMI) has a built-in **file-based backup**. It writes to a remote location over a protocol you choose, for example SFTP, HTTPS, NFS or SMB. You schedule it in the VAMI, and you can include or skip statistics, events and tasks.

| Step | Detail |
|---|---|
| Choose target | A server that is not on the same storage as vCenter |
| Encrypt | Set a backup password, and store it safely |
| Schedule | Daily is common. Keep several versions |
| Test | Restore into a lab at least once |

## Restore

You restore by deploying a new appliance with the same version (or newer, as the installer allows), and choosing **Restore** in the installer. Plan for DNS, IP address and certificates to match the old appliance.

## What backup does not cover

- VM data. Use a VM backup product for that. See [backup basics](../vsphere/backup-basics.md).
- The ESXi host settings. Export them with `Backup-HostConfig.ps1`.
- Items outside vCenter such as NSX Manager and vSAN-related services. They have their own backups.

## Exercise

Set up a file-based backup to an SFTP target in the lab. Then deploy a second appliance and restore from it.

## Official docs

Search Broadcom TechDocs for "vCenter Server backup and restore".
