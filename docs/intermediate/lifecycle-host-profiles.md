# Lifecycle Manager and host profiles

Two tools keep hosts consistent: **vSphere Lifecycle Manager** (patching and images) and **host profiles** (configuration).

## Lifecycle Manager

Modern clusters use **images**. An image has a base ESXi version, vendor add-on, firmware and driver pieces, and optional components. All hosts in the cluster should match the image.

| Step | What you do |
|---|---|
| Define | Choose ESXi version and vendor add-on for the cluster |
| Check | vLCM shows hosts that do not match (drift) |
| Remediate | One host at a time: maintenance mode, patch, reboot, exit |
| Verify | Check the compliance again and read the task log |

Older baselines still exist, but images are the direction. Pick one method per cluster, and do not mix them.

## Host profiles

A host profile captures the settings of a reference host: networking, storage, security, NTP, and more. You attach it to a cluster and check compliance.

- Take the profile from a clean, correct host.
- Expect to edit it. Some values, such as IP addresses, are host-specific and are asked for when you remediate.
- If you use a distributed switch or vSAN, test remediation on one host first.

## Pre-checks before remediation

```powershell
.\Get-HostHealthReport.ps1 -Server vcsa01.lab.local
.\Get-AlarmReport.ps1 -Server vcsa01.lab.local
.\Set-HostMaintenance.ps1 -Server vcsa01.lab.local -HostName esx01.lab.local -WhatIf
```

Run the first two, fix what they show, and only then start.

## Exercise

Create a cluster image, check compliance, and remediate one lab host. Time how long it takes and note what blocked it.

## Official docs

Search Broadcom TechDocs for "Managing Host and Cluster Lifecycle" and "Host Profiles".
