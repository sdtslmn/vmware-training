# Automation architecture

At small scale a script on a laptop is enough. As use grows, you need structure.

## Layers

```mermaid
flowchart TD
    G[Git repository: scripts, tests, docs] --> CI[CI pipeline: lint, test]
    CI --> R[Release: signed module or package]
    R --> RUN[Runner: scheduled task or pipeline agent]
    RUN --> VC[vCenter and other APIs]
    RUN --> LOG[Logs and reports]
```

## Principles

- **Source control** for every script, with review on changes.
- **Idempotent**: running a script twice gives the same result as running it once. Check the state before you change it.
- **Safe by default**: report first, `-WhatIf`, and clear output of what changed.
- **Small and composable**: scripts that output objects can be chained.
- **No secrets in code**: use a secret store, and a service account with a limited role.
- **Observability**: log to a file or central system, and alert on failures.

## Service accounts

Create a dedicated vCenter account with a custom role for each automation job. A report job needs read-only. A snapshot job needs only snapshot rights. Review them with `Export-VCenterPermissions.ps1`.

## Where to run jobs

| Place | Fit |
|---|---|
| Windows Task Scheduler | Small teams. See `Register-ReportTask.ps1` |
| A pipeline agent (for example GitHub Actions self-hosted runner, or similar) | Teams that already use pipelines |
| An orchestration product | Large, multi-step workflows with approvals |

## API choices

| API | Use |
|---|---|
| PowerCLI cmdlets | Most tasks |
| `Get-View` | Faster bulk reads, and rarely used properties |
| vSphere REST (automation) API | Integration with other languages and tools |
| Infrastructure as code (for example Terraform with a vSphere provider) | Declarative builds |

## Exercise

Move your scripts to a Git repository, add a Pester test for one function and a PSScriptAnalyzer run, and run both from a pipeline. See [PowerCLI 19](../powercli/19-modules-tests.md).
