# Storage policies (SPBM)

Storage Policy Based Management (SPBM) lets you describe what a VM needs, for example "tolerate one failure" or "encrypted", and vSphere matches it to datastores that can deliver it.

## The idea

1. Storage advertises capabilities, or you tag datastores yourself.
2. You build a **VM storage policy** with rules.
3. You assign the policy to a VM or disk.
4. vSphere shows whether the VM is **compliant**.

## Where it matters most

- **vSAN**: the policy sets failures to tolerate, the RAID level and stripe width, per VM.
- **Tag-based placement** on other storage: tag datastores `Gold` and `Silver`, and create policies that select by tag.
- **Encryption** and other data services.

## Check compliance with PowerCLI

```powershell
Get-SpbmStoragePolicy
Get-VM web01 | Get-SpbmEntityConfiguration
Get-VM | Get-SpbmEntityConfiguration | Where-Object ComplianceStatus -ne 'compliant'
```

See [PowerCLI 17](../powercli/17-storage-policy-vsan-cmdlets.md) for more.

## Mistakes to avoid

- Changing a policy used by many VMs can start a lot of data movement on vSAN. Read the warning in the wizard, and schedule it.
- A VM can be non-compliant simply because a host is in maintenance mode. Check the cause before you act.

## Exercise

Tag two datastores, create two policies that match them, and assign one to a test VM. Then move the VM to the other policy and watch the compliance status.

## Official docs

Search Broadcom TechDocs for "vSphere Storage" and "storage policies".
