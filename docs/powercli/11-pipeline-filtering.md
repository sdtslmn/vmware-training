# Pipeline and filtering

PowerShell passes objects, not text. PowerCLI cmdlets return objects with properties, and you filter, sort and shape them with a few cmdlets.

## The core five

| Cmdlet | Job |
|---|---|
| `Where-Object` | Keep objects that match a test |
| `Select-Object` | Pick properties, or the first or last few objects |
| `Sort-Object` | Order the objects |
| `Group-Object` | Count or group by a property |
| `Measure-Object` | Sum, average, min, max |

```powershell
Get-VM |
    Where-Object { $_.PowerState -eq 'PoweredOn' -and $_.NumCpu -ge 4 } |
    Sort-Object MemoryGB -Descending |
    Select-Object Name, NumCpu, MemoryGB, VMHost -First 10
```

## Filter early

Filter with the cmdlet's own parameters when you can. It is faster because vCenter does the work.

```powershell
# Better
Get-VM -Name 'web*' -Location (Get-Cluster Prod)

# Slower: reads every VM, then filters on your computer
Get-VM | Where-Object { $_.Name -like 'web*' }
```

## Calculated properties

```powershell
Get-VM | Select-Object Name,
    @{ Name = 'MemoryGB'; Expression = { [math]::Round($_.MemoryGB, 1) } },
    @{ Name = 'Cluster';  Expression = { $_.VMHost.Parent.Name } }
```

## Group and count

```powershell
Get-VM | Group-Object -Property PowerState | Select Name, Count
Get-VM | Group-Object { $_.VMHost.Name } | Sort Count -Descending
```

## Do not call Get-VM in a loop

```powershell
# Slow: one call per name
foreach ($n in $names) { Get-VM -Name $n }

# Fast: one call, then work in memory
$all = Get-VM
foreach ($n in $names) { $all | Where-Object Name -eq $n }
```

For many items, a hashtable lookup is faster still:

```powershell
$byName = @{}
Get-VM | ForEach-Object { $byName[$_.Name] = $_ }
$byName['web01']
```

## Exercise

List the ten VMs with the most memory, show their cluster, and export the result to CSV. Then rewrite it using a calculated property to show memory in GB with one decimal.
