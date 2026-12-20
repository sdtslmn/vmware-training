# Tags and custom attributes

Tags label objects so you can find and report on them. They are the best way to track owner, environment, backup policy and cost centre.

## Structure

| Item | Meaning |
|---|---|
| Category | A group of related tags, with a rule: one tag per object, or many |
| Tag | A label inside a category |
| Assignment | A tag on an object |

## Commands

```powershell
New-TagCategory -Name Owner -Cardinality Single -EntityType VirtualMachine
New-Tag -Name Platform -Category Owner
New-TagAssignment -Tag (Get-Tag -Name Platform) -Entity (Get-VM web01)

Get-VM -Tag (Get-Tag -Name Platform)
Get-TagAssignment -Entity (Get-VM web01)
```

Use `Add-VMTagBulk.ps1` to tag many VMs, and `Get-VMTagReport.ps1` to audit.

## Find untagged VMs

```powershell
$cat = Get-TagCategory -Name Owner
$tagged = Get-TagAssignment -Category $cat | ForEach-Object { $_.Entity.Name }
Get-VM | Where-Object { $_.Name -notin $tagged } | Select Name
```

## Custom attributes

Custom attributes are the older mechanism, simple name and value pairs. Prefer tags for new work, because tags work with policies and are searchable in the UI.

```powershell
New-CustomAttribute -Name 'Owner' -TargetType VirtualMachine
Get-VM web01 | Set-Annotation -CustomAttribute 'Owner' -Value 'Platform team'
Get-VM web01 | Get-Annotation
```

## Naming rules

Agree a short list: owner, environment, application, backup tier. Write it down. A tag scheme that nobody follows is worse than none.

## Exercise

Create `Environment` (Prod, Test, Dev) and `Backup` (Daily, Weekly, None) categories. Tag your lab VMs and produce a report grouped by environment.
