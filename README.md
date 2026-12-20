# VMware Beginners Guide

A free, step-by-step guide to VMware for people who are new to it. It covers the core ideas, vSphere day-to-day tasks, PowerCLI management with PowerShell, and first steps with vSAN and NSX. Every PowerCLI guide comes with scripts you can run against your own lab.

Site: https://sdtslmn.github.io/vmware-beginners/ (after you enable GitHub Pages, see below)

## What is inside

| Folder | Content |
|---|---|
| `docs/` | The guide itself, written in Markdown and built into a site with MkDocs Material |
| `scripts/powercli/` | PowerShell and PowerCLI scripts that go with the guides |
| `.github/workflows/` | Builds and publishes the site to GitHub Pages on every push to `main` |

## Guide parts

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
