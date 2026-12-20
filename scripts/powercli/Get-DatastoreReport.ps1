<#
.SYNOPSIS
    Reports datastore capacity and flags datastores with low free space.

.DESCRIPTION
    Read-only. Shows each datastore with capacity, free space, free percent and the
    number of VMs on it. Datastores below the threshold are marked LOW.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential.

.PARAMETER ThresholdPercent
    Free space percent below which a datastore is flagged. Default 20.

.PARAMETER OutputPath
    Optional folder for a CSV copy of the report.

.EXAMPLE
    .\Get-DatastoreReport.ps1 -Server vcsa01.lab.local -ThresholdPercent 25
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [ValidateRange(1, 99)] [int] $ThresholdPercent = 20,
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
    $report = foreach ($ds in Get-Datastore -Server $Server) {
        $freePct = if ($ds.CapacityGB -gt 0) { [math]::Round(($ds.FreeSpaceGB / $ds.CapacityGB) * 100, 1) } else { 0 }
        [pscustomobject]@{
            Name       = $ds.Name
            Type       = $ds.Type
            CapacityGB = [math]::Round($ds.CapacityGB, 1)
            FreeGB     = [math]::Round($ds.FreeSpaceGB, 1)
            FreePct    = $freePct
            VMCount    = @($ds | Get-VM).Count
            Status     = if ($freePct -lt $ThresholdPercent) { 'LOW' } else { 'OK' }
        }
    }

    $report = $report | Sort-Object FreePct
    if ($OutputPath) {
        if (-not (Test-Path $OutputPath)) { New-Item -ItemType Directory -Path $OutputPath | Out-Null }
        $file = Join-Path $OutputPath ("datastores-{0}.csv" -f (Get-Date -Format 'yyyyMMdd-HHmm'))
        $report | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Wrote $file"
    }
    $report
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
