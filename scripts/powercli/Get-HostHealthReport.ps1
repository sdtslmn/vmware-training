<#
.SYNOPSIS
    Reports the state, version and load of every ESXi host.

.DESCRIPTION
    Read-only. Shows connection state, ESXi version and build, CPU and memory use,
    uptime and the cluster of each host. Flags hosts whose build differs from the most
    common build in the environment.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential.

.PARAMETER OutputPath
    Optional folder for a CSV copy.

.EXAMPLE
    .\Get-HostHealthReport.ps1 -Server vcsa01.lab.local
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
    $hosts = Get-VMHost -Server $Server
    $commonBuild = ($hosts | Group-Object Build | Sort-Object Count -Descending | Select-Object -First 1).Name

    $report = foreach ($h in $hosts) {
        $boot = $h.ExtensionData.Runtime.BootTime
        $uptimeDays = if ($boot) { [math]::Round(((Get-Date).ToUniversalTime() - $boot.ToUniversalTime()).TotalDays, 1) } else { $null }
        $memPct = if ($h.MemoryTotalGB -gt 0) { [math]::Round(($h.MemoryUsageGB / $h.MemoryTotalGB) * 100, 1) } else { $null }
        $cpuPct = if ($h.CpuTotalMhz -gt 0) { [math]::Round(($h.CpuUsageMhz / $h.CpuTotalMhz) * 100, 1) } else { $null }
        [pscustomobject]@{
            Name       = $h.Name
            Cluster    = ($h | Get-Cluster -ErrorAction SilentlyContinue).Name
            State      = $h.ConnectionState
            PowerState = $h.PowerState
            Version    = $h.Version
            Build      = $h.Build
            BuildDrift = if ($h.Build -ne $commonBuild) { 'DIFFERENT' } else { '' }
            CpuPct     = $cpuPct
            MemPct     = $memPct
            UptimeDays = $uptimeDays
        }
    }

    if ($OutputPath) {
        if (-not (Test-Path $OutputPath)) { New-Item -ItemType Directory -Path $OutputPath | Out-Null }
        $file = Join-Path $OutputPath ("host-health-{0}.csv" -f (Get-Date -Format 'yyyyMMdd-HHmm'))
        $report | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Wrote $file"
    }
    $report | Sort-Object Cluster, Name
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
