# Screenshots and images

## What this guide does

This project does not copy screenshots or figures from Broadcom or VMware documentation. They are copyrighted, and they change with every release.

Instead:

- Concepts and flows are drawn as diagrams in Mermaid, inside the page source.
- Wizard screens are shown as schematic figures drawn for this guide, listed on the [Figures](screenshot-sets.md) page.
- Each task page links to the official Broadcom page that shows the real screens.

## Adding your own screenshots

Screenshots of your own lab are welcome.

1. Take the screenshot in a lab. Crop out host names, IP ranges, licence keys and user names.
2. Save it as PNG in `docs/assets/img/` with a descriptive name, for example `create-vm-wizard-compute.png`.
3. Reference it in the page:

```markdown
![Create VM wizard, Select a compute resource step](../assets/img/create-vm-wizard-compute.png)
```

4. Add alt text that describes what the screen shows.

Please do not upload screenshots taken from Broadcom documents or training material.
