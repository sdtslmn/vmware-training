<#
.SYNOPSIS
    Lists DRS affinity and anti-affinity rules with the VMs they cover.

.DESCRIPTION
    Read-only. Shows whether each rule is enabled and which VMs it names.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER OutputPath
    Optional folder. When set, the report is also saved there as a CSV file.

.EXAMPLE
    .\Get-DrsRuleReport.ps1 -Server vcsa01.lab.local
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
        foreach ($r in (Get-DrsRule -Cluster $c)) {
            $names = if ($r.VMIds) { (Get-VM -Id $r.VMIds -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Name) -join ', ' } else { '' }
            [pscustomobject]@{
                Cluster = $c.Name
                Rule = $r.Name
                Type = $r.Type
                Enabled = $r.Enabled
                VMs = $names
            }
        }
    }
    if (-not $result) { Write-Host 'No DRS rules found.' }

    if ($OutputPath -and $result) {
        New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
        $file = Join-Path $OutputPath ("Get-DrsRuleReport-{0:yyyyMMdd-HHmm}.csv" -f (Get-Date))
        $result | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Saved $file"
    }
    $result
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
