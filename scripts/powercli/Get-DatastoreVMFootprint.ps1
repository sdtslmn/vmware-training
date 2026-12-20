<#
.SYNOPSIS
    Shows how much space each VM uses on each datastore.

.DESCRIPTION
    Read-only. For one or all datastores, lists VMs with provisioned and used space, largest
    first.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER Datastore
    Optional datastore name or wildcard.

.PARAMETER OutputPath
    Optional folder. When set, the report is also saved there as a CSV file.

.EXAMPLE
    .\Get-DatastoreVMFootprint.ps1 -Server vcsa01.lab.local -Datastore 'ds-*'
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [string] $Datastore,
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
    $stores = if ($Datastore) { Get-Datastore -Name $Datastore -Server $Server } else { Get-Datastore -Server $Server }
    $result = foreach ($ds in $stores) {
        foreach ($vm in (Get-VM -Datastore $ds)) {
            [pscustomobject]@{
                Datastore = $ds.Name
                VM = $vm.Name
                ProvisionedGB = [math]::Round($vm.ProvisionedSpaceGB, 1)
                UsedGB = [math]::Round($vm.UsedSpaceGB, 1)
            }
        }
    }
    $result = $result | Sort-Object Datastore, @{ Expression = 'UsedGB'; Descending = $true }

    if ($OutputPath -and $result) {
        New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
        $file = Join-Path $OutputPath ("Get-DatastoreVMFootprint-{0:yyyyMMdd-HHmm}.csv" -f (Get-Date))
        $result | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Saved $file"
    }
    $result
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
