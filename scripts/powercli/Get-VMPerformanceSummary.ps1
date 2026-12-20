<#
.SYNOPSIS
    Summarises CPU and memory use per VM over the last N days.

.DESCRIPTION
    Read-only. Reads historical statistics from vCenter and reports the average and peak
    CPU and memory use for each powered-on VM. The data you get depends on the vCenter
    statistics level and retention. Large environments take a while, so use -Name or
    -Cluster to limit the scope.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential.

.PARAMETER Days
    How many days back to look. Default 7.

.PARAMETER Name
    Optional VM name filter, wildcards allowed.

.PARAMETER Cluster
    Optional cluster name to limit the report.

.EXAMPLE
    .\Get-VMPerformanceSummary.ps1 -Server vcsa01.lab.local -Days 14 -Cluster 'Lab-Cluster'
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [ValidateRange(1, 30)] [int] $Days = 7,
    [string] $Name = '*',
    [string] $Cluster
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    $vms = if ($Cluster) { Get-Cluster -Name $Cluster -Server $Server | Get-VM -Name $Name } else { Get-VM -Name $Name -Server $Server }
    $vms = $vms | Where-Object PowerState -eq 'PoweredOn'

    $start = (Get-Date).AddDays(-$Days)
    $stats = Get-Stat -Entity $vms -Stat 'cpu.usage.average', 'mem.usage.average' -Start $start -IntervalMins 30 -ErrorAction SilentlyContinue

    $byVm = $stats | Group-Object { $_.Entity.Name }
    $report = foreach ($g in $byVm) {
        $cpu = $g.Group | Where-Object MetricId -eq 'cpu.usage.average' | Measure-Object Value -Average -Maximum
        $mem = $g.Group | Where-Object MetricId -eq 'mem.usage.average' | Measure-Object Value -Average -Maximum
        [pscustomobject]@{
            VM         = $g.Name
            CpuAvgPct  = [math]::Round($cpu.Average, 1)
            CpuMaxPct  = [math]::Round($cpu.Maximum, 1)
            MemAvgPct  = [math]::Round($mem.Average, 1)
            MemMaxPct  = [math]::Round($mem.Maximum, 1)
        }
    }

    $report | Sort-Object CpuAvgPct -Descending
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
