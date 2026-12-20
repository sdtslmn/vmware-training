<#
.SYNOPSIS
    Lists licences in vCenter with usage and expiry, keys masked.

.DESCRIPTION
    Read-only. Shows the licence name, how many units are assigned out of the total, and the
    expiry date if one is set. Only the last five characters of each key are shown.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER OutputPath
    Optional folder. When set, the report is also saved there as a CSV file.

.EXAMPLE
    .\Get-LicenseReport.ps1 -Server vcsa01.lab.local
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
    $si = Get-View -Id ServiceInstance -Server $Server
    $lm = Get-View -Id $si.Content.LicenseManager -Server $Server
    $result = foreach ($l in $lm.Licenses) {
        $exp = ($l.Properties | Where-Object Key -eq 'expirationDate' | Select-Object -First 1).Value
        $key = [string]$l.LicenseKey
        [pscustomobject]@{
            Name = $l.Name
            Key = if ($key.Length -gt 5) { '*****-' + $key.Substring($key.Length - 5) } else { $key }
            Edition = $l.EditionKey
            Total = $l.Total
            Used = $l.Used
            Unit = $l.CostUnit
            Expires = $exp
        }
    }

    if ($OutputPath -and $result) {
        New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
        $file = Join-Path $OutputPath ("Get-LicenseReport-{0:yyyyMMdd-HHmm}.csv" -f (Get-Date))
        $result | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Saved $file"
    }
    $result
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
