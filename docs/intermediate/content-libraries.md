# Content libraries

A content library stores VM templates, OVF/OVA files and ISO images, and can publish them to other vCenter Servers.

## Why use one

- One source for templates across clusters and sites
- Versioned templates. The current guidance is to keep one library per environment and name templates with a version
- ISO files are available in the VM console picker without uploading again

## Local and subscribed libraries

| Type | Meaning |
|---|---|
| Local | You own the content. You can publish it |
| Subscribed | Reads from a published library. Choose "download immediately" or "on demand" |

## Use from PowerCLI

```powershell
Get-ContentLibrary
Get-ContentLibraryItem -ContentLibrary 'Templates'
$item = Get-ContentLibraryItem -Name 'ubuntu-2204-v3'
New-VM -Name web10 -ContentLibraryItem $item -VMHost (Get-VMHost | Select -First 1) -Datastore ds01
```

## Good habits

- Patch a template, test it, then publish a new version. Do not edit a template in place and keep the name.
- Keep a short readme in the item notes: OS version, patch date, who built it.
- Store the library on storage with enough free space. Large libraries slow down on full datastores.

## Exercise

Create a local library, upload an ISO and convert one template into a library item. Deploy a VM from it with PowerCLI.

## Official docs

Search Broadcom TechDocs for "Using Content Libraries".
