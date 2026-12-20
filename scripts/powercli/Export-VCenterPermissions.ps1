<#
.SYNOPSIS
    Exports who has which role on which vCenter object.

.DESCRIPTION
    Read-only. Lists every permission with the entity, entity type, user or group, role
    and whether it propagates. Useful for access reviews.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential.

.PARAMETER OutputPath
    Optional folder for a CSV copy.

.EXAMPLE
    .\Export-VCenterPermissions.ps1 -Server vcsa01.lab.local -OutputPath C:\reports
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
    $report = Get-VIPermission -Server $Server | ForEach-Object {
        [pscustomobject]@{
            Entity     = $_.Entity.Name
            EntityType = $_.EntityId -replace '-.*$', ''
            Principal  = $_.Principal
            IsGroup    = $_.IsGroup
            Role       = $_.Role
            Propagate  = $_.Propagate
        }
    }

    if ($OutputPath) {
        if (-not (Test-Path $OutputPath)) { New-Item -ItemType Directory -Path $OutputPath | Out-Null }
        $file = Join-Path $OutputPath ("permissions-{0}-{1}.csv" -f $Server, (Get-Date -Format 'yyyyMMdd-HHmm'))
        $report | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Wrote $file"
    }
    $report | Sort-Object Entity, Principal
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
