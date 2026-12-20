# Users, roles and permissions

## Goal

Give people the access they need and nothing more.

## The model

A permission is three things together: a **user or group**, a **role** and an **object** in the inventory. Permissions can be inherited by child objects.

```mermaid
flowchart LR
    U[User or group] --> P{Permission}
    R[Role] --> P
    O[Inventory object] --> P
```

## Built-in roles to know

| Role | What it allows |
|---|---|
| Administrator | Everything on the object and below |
| Read-only | View only |
| No Access | Blocks inherited access |
| Virtual machine power user | Manage VMs without reconfiguring infrastructure |

Create your own roles for repeatable jobs, for example a "VM operator" that can power VMs on and off and open the console but cannot delete them.

## Good practice

- Use groups from your directory (Active Directory or LDAP), not named users.
- Use a named admin account for each admin, not a shared `administrator@vsphere.local`.
- Keep `administrator@vsphere.local` as a break-glass account with its password stored safely.
- Assign at folder or cluster level, not on every VM.

## Steps

1. Add your directory as an identity source under **Administration → Single Sign On → Configuration**.
2. Select the object (for example a VM folder), open **Permissions** and choose **Add**.
3. Pick the domain and group, pick the role, tick **Propagate to children** if needed.

## Same in PowerCLI

```powershell
New-VIPermission -Entity (Get-Folder 'Web VMs') -Principal 'LAB\vm-operators' -Role 'Virtual machine power user' -Propagate:$true
Get-VIPermission -Entity (Get-Folder 'Web VMs')
```

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "vSphere Authentication" and "vSphere Security".
