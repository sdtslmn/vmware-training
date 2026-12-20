# Upgrade planning

Upgrades fail from missing checks, not from clicking the wrong button. Use the same routine each time.

## Order of work

```mermaid
flowchart TD
    A[Read release notes and the interoperability matrix] --> B[Check hardware and driver compatibility]
    B --> C[Back up: vCenter, hosts, VMs, NSX]
    C --> D[Upgrade vCenter first]
    D --> E[Upgrade hosts, one at a time]
    E --> F[Upgrade VM Tools and VM hardware later]
    F --> G[Verify and document]
```

vCenter must be at the same or a newer version than the hosts it manages. Other products (NSX, vSAN witness, backup tools) have their own order and version limits, so read each product's matrix.

## Before the change

| Check | How |
|---|---|
| Compatibility | Broadcom compatibility guide for hosts, controllers and NICs |
| Third-party drivers | Include the vendor add-on in the cluster image |
| Backups | A recent vCenter backup, and a host config export |
| Health | No red alarms, no stuck tasks, vSAN healthy |
| Capacity | One host can be out of service |

```powershell
.\Get-HostHealthReport.ps1 -Server vcsa01.lab.local
.\Get-AlarmReport.ps1 -Server vcsa01.lab.local
.\Backup-HostConfig.ps1 -Server vcsa01.lab.local -OutputPath C:\Backups
```

## The change

- Use a change window and a written rollback. The rollback for vCenter is the backup and the old appliance. For hosts it is the previous image, kept on the boot device where supported.
- Do the first host, wait, and check before the rest.
- Do not upgrade VM hardware versions and Tools in the same window unless you must.

## After

Re-run the health reports, compare with the earlier ones, and note the lessons for the next time.

## Exercise

Write the upgrade plan for your lab with a rollback for each step, and rehearse the vCenter backup and restore.

## Official docs

Search Broadcom TechDocs for "vSphere Upgrade" and the Broadcom interoperability matrix.
