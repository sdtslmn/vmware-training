<#
.SYNOPSIS
    Lists resource pools with shares, reservations and limits.

.DESCRIPTION
    Read-only. Shows where reservations or limits are set, which are common causes of
    unexpected performance problems.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER OutputPath
    Optional folder. When set, the report is also saved there as a CSV file.

.EXAMPLE
    .\Get-ResourcePoolReport.ps1 -Server vcsa01.lab.local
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
    $result = foreach ($rp in (Get-ResourcePool -Server $Server)) {
        [pscustomobject]@{
            Pool = $rp.Name
            Parent = $rp.Parent.Name
            VMs = @(Get-VM -Location $rp -NoRecursion).Count
            CpuShares = $rp.CpuSharesLevel
            CpuReservationMHz = $rp.CpuReservationMHz
            CpuLimitMHz = $rp.CpuLimitMHz
            MemShares = $rp.MemSharesLevel
            MemReservationGB = [math]::Round($rp.MemReservationGB, 1)
            MemLimitGB = $rp.MemLimitGB
        }
    }

    if ($OutputPath -and $result) {
        New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
        $file = Join-Path $OutputPath ("Get-ResourcePoolReport-{0:yyyyMMdd-HHmm}.csv" -f (Get-Date))
        $result | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Saved $file"
    }
    $result
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
