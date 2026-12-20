# VMware Training: Beginner to Pro

Free training material for VMware vSphere, from first steps to pro-level design and automation. It covers core ideas, day-to-day administration, intermediate operations, design, sizing, disaster recovery and upgrades, PowerCLI from basics to REST and testing, and vSAN and NSX. 38 PowerCLI scripts come with it, for you to run and change in your own lab.

Site: https://sdtslmn.github.io/vmware-training/

## What is inside

| Folder | Content |
|---|---|
| `docs/` | The guide itself, written in Markdown and built into a site with MkDocs Material |
| `scripts/powercli/` | PowerShell and PowerCLI scripts that go with the guides |
| `.github/workflows/` | Builds and publishes the site to GitHub Pages on every push to `main` |

## Levels

1. **Beginner**: start pages, concepts, vSphere basics, PowerCLI 01 to 10, vSAN and NSX basics
2. **Intermediate**: resource pools, DRS and HA in depth, distributed switches, storage policies, content libraries, lifecycle, monitoring, performance, security, vCenter backup
3. **Pro**: design method, sizing, vSAN and NSX in depth, DR design, upgrades, VCF overview, deep troubleshooting, runbooks, automation architecture, PowerCLI 11 to 21 with capstone labs

See `docs/start/paths.md`.

## Guide parts (beginner list)

1. **Start here**: how to use the guide, build a home lab, glossary
2. **Concepts**: virtualization and vSphere architecture
3. **vSphere basics**: ESXi, vCenter, networking, storage, VMs, templates, snapshots, vMotion, patching, backup, troubleshooting
4. **PowerCLI management**: install, connect, inventory, VM lifecycle, hosts and clusters, storage and network, snapshots and templates, reports, credentials, scheduling
5. **vSAN and NSX basics**
6. **Script library**: ready-to-run scripts with `-WhatIf` on anything that changes the environment

## About the images

The guide does not copy screenshots from Broadcom or VMware documentation. Diagrams are drawn in Mermaid inside the pages. Where a real console screen helps, the page links to the official Broadcom page that shows it. You can add your own lab screenshots, see [docs/start/screenshots.md](docs/start/screenshots.md).

## Publish the site

1. Create the repository on GitHub, push this folder to the `main` branch.
2. In the repository go to **Settings → Pages** and set **Source** to **GitHub Actions**.
3. Push any change. The workflow in `.github/workflows/pages.yml` builds and deploys the site.
4. If your repository name or user differs, update `site_url` and `repo_url` in `mkdocs.yml`.

## Build locally

```bash
pip install -r requirements.txt
mkdocs serve
```

Then open http://127.0.0.1:8000.

## Scripts

All scripts need PowerShell 7 and the `VCF.PowerCLI` module (the current name of PowerCLI, formerly `VMware.PowerCLI`). They never store passwords. Anything that changes the environment supports `-WhatIf`. Read [docs/scripts/index.md](docs/scripts/index.md) before running them, and test in a lab first.

## Licence

Text and scripts are under the MIT licence, see `LICENSE`. VMware, vSphere, vSAN, NSX and related names belong to Broadcom. This project is independent and not endorsed by Broadcom.
