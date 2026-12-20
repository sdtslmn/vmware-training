# Contributing

Fixes and additions are welcome, especially from people who are still learning VMware and can tell where a page lost them.

## Ground rules

- Keep pages short and in plain English. One task per page.
- Test every command and script in a lab before you send it. Say which version you tested on.
- Do not paste screenshots or text from Broadcom or VMware documentation. Link to the official page instead.
- Your own lab screenshots are fine. Remove host names, IP ranges and licence keys first.
- Scripts must support `-WhatIf` when they change anything, must not contain passwords, and must have comment-based help.

## How to send a change

1. Fork the repository and make a branch.
2. Run `mkdocs build --strict` and fix any warning.
3. Open a pull request and describe what you tested.

## Version notes

VMware product names and versions have changed a lot. When a step depends on a version, say so on the page, for example "vSphere 8" or "VCF 9".
