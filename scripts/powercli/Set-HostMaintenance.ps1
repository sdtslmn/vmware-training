<#
.SYNOPSIS
    Puts hosts into or out of maintenance mode.

.DESCRIPTION
    Changes the environment. Entering maintenance mode evacuates VMs when DRS is fully
    automated. On vSAN clusters choose the data migration mode with -VsanMode. Supports
    -WhatIf.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER HostName
    Host names.

.PARAMETER Exit
    Take the hosts out of maintenance mode instead of entering it.

.PARAMETER VsanMode
    vSAN data migration: Full, EnsureAccessibility or NoDataMigration.

.EXAMPLE
    .\Set-HostMaintenance.ps1 -Server vcsa01.lab.local -HostName esx01.lab.local -WhatIf
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [string[]] $HostName,
    [switch] $Exit,
    [string] $VsanMode = 'EnsureAccessibility'
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    foreach ($h in (Get-VMHost -Name $HostName -Server $Server)) {
        try {
            if ($Exit) {
                if ($h.ConnectionState -ne 'Maintenance') { Write-Host "$($h.Name): not in maintenance mode, skipped"; continue }
                if ($PSCmdlet.ShouldProcess($h.Name, 'Exit maintenance mode')) {
                    Set-VMHost -VMHost $h -State Connected -Confirm:$false | Out-Null
                    Write-Host "$($h.Name): connected"
                }
            }
            else {
                if ($h.ConnectionState -eq 'Maintenance') { Write-Host "$($h.Name): already in maintenance mode"; continue }
                if ($PSCmdlet.ShouldProcess($h.Name, "Enter maintenance mode (vSAN mode $VsanMode)")) {
                    Set-VMHost -VMHost $h -State Maintenance -Evacuate -VsanDataMigrationMode $VsanMode -Confirm:$false | Out-Null
                    Write-Host "$($h.Name): in maintenance mode"
                }
            }
        }
        catch { Write-Warning "$($h.Name): $($_.Exception.Message)" }
    }
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
