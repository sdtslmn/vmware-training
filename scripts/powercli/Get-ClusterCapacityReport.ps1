<#
.SYNOPSIS
    Shows CPU, memory and VM density for each cluster.

.DESCRIPTION
    Read-only. Adds up host CPU and memory per cluster, shows current use, the vCPU to
    physical core ratio, and whether HA and DRS are on.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER OutputPath
    Optional folder. When set, the report is also saved there as a CSV file.

.EXAMPLE
    .\Get-ClusterCapacityReport.ps1 -Server vcsa01.lab.local
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [string] $OutputPath
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    $result = foreach ($c in (Get-Cluster -Server $Server)) {
        $hosts = @(Get-VMHost -Location $c)
        $vms = @(Get-VM -Location $c | Where-Object { $_.PowerState -eq 'PoweredOn' })
        $cores = ($hosts | Measure-Object -Property NumCpu -Sum).Sum
        $vcpu = ($vms | Measure-Object -Property NumCpu -Sum).Sum
        $cpuTotal = ($hosts | Measure-Object -Property CpuTotalMhz -Sum).Sum
        $cpuUsed = ($hosts | Measure-Object -Property CpuUsageMhz -Sum).Sum
        $memTotal = ($hosts | Measure-Object -Property MemoryTotalGB -Sum).Sum
        $memUsed = ($hosts | Measure-Object -Property MemoryUsageGB -Sum).Sum
        [pscustomobject]@{
            Cluster = $c.Name
            Hosts = $hosts.Count
            PoweredOnVMs = $vms.Count
            PhysicalCores = $cores
            VcpuAllocated = $vcpu
            VcpuPerCore = if ($cores) { [math]::Round($vcpu / $cores, 2) } else { 0 }
            CpuUsedPercent = if ($cpuTotal) { [math]::Round(100 * $cpuUsed / $cpuTotal, 1) } else { 0 }
            MemoryTotalGB = [math]::Round($memTotal, 0)
            MemoryUsedPercent = if ($memTotal) { [math]::Round(100 * $memUsed / $memTotal, 1) } else { 0 }
            HAEnabled = $c.HAEnabled
            DrsEnabled = $c.DrsEnabled
            DrsLevel = $c.DrsAutomationLevel
        }
    }

    if ($OutputPath -and $result) {
        New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
        $file = Join-Path $OutputPath ("Get-ClusterCapacityReport-{0:yyyyMMdd-HHmm}.csv" -f (Get-Date))
        $result | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Saved $file"
    }
    $result
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
