# Disaster recovery design

High availability protects against a failed component inside a site. Disaster recovery (DR) protects against losing the site.

## Terms

| Term | Meaning |
|---|---|
| RPO | The most data you can lose, as time |
| RTO | The longest time to be running again |
| Failover | Starting workloads at the recovery site |
| Failback | Returning to the original site |

## Options

| Approach | RPO | RTO | Notes |
|---|---|---|---|
| Backup and restore | Hours to a day | Hours to days | Cheapest. Needs a tested restore |
| Asynchronous replication (vSphere Replication) | Minutes to hours | Minutes to hours | Per-VM, no array needed |
| Array replication with an orchestrator | Minutes | Minutes | Needs a compatible array |
| Stretched cluster | Near zero | Near zero | Needs a low-latency link, and a witness |

## Orchestration

A tool such as a VMware site recovery product can run **recovery plans**: start order, IP changes, scripts, and test runs that do not touch production. Check the Broadcom site for the current product names and supported versions.

## What a plan must cover

1. Which VMs, in which order, with which dependencies (identity, DNS, database first)
2. Network at the recovery site: IP addressing, DNS, firewall rules, and external access
3. Licences, capacity and staff at the recovery site
4. How you test, how often, and how you record the result
5. Failback steps

## Test it

An untested plan is a guess. Test in a bubble network, with real timings. Put the results in the document, with the RPO and RTO you actually reached.

## PowerCLI helpers

```powershell
Get-VM | Where-Object { $_.ExtensionData.Config.ExtraConfig.Key -contains 'hbr_filter.configured' }
.\Export-VMConfigToJson.ps1 -Server vcsa01.lab.local -OutputPath C:\DR\config
```

Exporting VM configuration regularly gives you a reference if you need to rebuild.

## Exercise

Write a one-page DR plan for a three-tier application (web, app, database). State RPO and RTO, the start order, and the test method.

## Official docs

Search Broadcom TechDocs for "vSphere Replication" and the current site recovery documentation.
