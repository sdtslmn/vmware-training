# How to use this guide

## Who it is for

You know basic Windows or Linux administration and networking (IP addresses, subnets, DNS). You do not need any VMware experience.

## How each page works

Every task page follows the same pattern:

- **Goal**: what you will have at the end.
- **Before you start**: what must already exist.
- **Steps**: the console steps, then the same task in PowerCLI where it makes sense.
- **Check**: how to confirm it worked.
- **Official docs**: a link to the Broadcom page that has the screens and the full option list.

## Use a lab, not production

Everything here can be done in a lab. Several steps delete or change VMs. Run them against a lab vCenter or a nested ESXi first. The scripts support `-WhatIf` so you can see what they would do.

## Conventions

| Notation | Meaning |
|---|---|
| `Get-VM` | A PowerShell or PowerCLI command you type |
| **Hosts and Clusters** | A name on a screen in the vSphere Client |
| `<vcenter-fqdn>` | A value you replace with your own |

!!! warning "Commands change things"
    Cmdlets starting with `New-`, `Set-`, `Remove-`, `Move-`, `Stop-` and `Restart-` change the environment. Add `-WhatIf` first when the cmdlet supports it.

## Reporting a mistake

Open an issue or a pull request on the repository. See `CONTRIBUTING.md`.
