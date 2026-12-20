# Reports

## Goal

Turn inventory and performance data into CSV and HTML reports you can send to colleagues.

## A simple VM report

```powershell
Get-VM | Select-Object Name, PowerState, NumCpu, MemoryGB,
    @{N='UsedGB';   E={[math]::Round($_.UsedSpaceGB, 1)}},
    @{N='Host';     E={$_.VMHost.Name}},
    @{N='ToolsStatus'; E={$_.ExtensionData.Guest.ToolsStatus}} |
    Export-Csv -Path .\vm-report.csv -NoTypeInformation
```

`ExtensionData` gives access to the full vSphere API object when a property is not shown by the cmdlet.

## HTML output

```powershell
Get-Datastore | Select Name, CapacityGB, FreeSpaceGB |
    ConvertTo-Html -Title 'Datastores' -PreContent '<h2>Datastores</h2>' |
    Out-File .\datastores.html
```

## Performance data

```powershell
$vm = Get-VM 'app01'
Get-Stat -Entity $vm -Stat 'cpu.usage.average', 'mem.usage.average' -Start (Get-Date).AddDays(-7) -IntervalMins 30 |
    Group-Object MetricId |
    ForEach-Object {
        [pscustomobject]@{
            Metric = $_.Name
            Avg    = [math]::Round(($_.Group | Measure-Object Value -Average).Average, 1)
            Max    = [math]::Round(($_.Group | Measure-Object Value -Maximum).Maximum, 1)
        }
    }
```

The data available depends on the statistics level and retention in vCenter.

## Useful reports to start with

| Report | Why |
|---|---|
| VMs without VMware Tools running | Cannot shut down cleanly or report an IP |
| Snapshots older than 3 days | Space and performance risk |
| Datastores below 20 percent free | Avoid stopped VMs |
| VMs with a CD or ISO connected | Blocks vMotion in some cases |
| Hosts on different builds | Update drift |

Scripts `Get-VMHygieneReport.ps1`, `Get-DatastoreReport.ps1`, `Get-HostHealthReport.ps1` and `Get-VMToolsStatus.ps1` cover these. See the [script library](../scripts/index.md).

## Good report habits

- Put the date and vCenter name in the file name.
- Keep reports read-only. A report script should not change anything.
- Do not email reports with sensitive details to wide lists.
