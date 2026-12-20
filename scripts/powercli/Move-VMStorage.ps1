<#
.SYNOPSIS
    Moves VMs between datastores with Storage vMotion, with a space check.

.DESCRIPTION
    Changes the environment. Moves up to -MaxVMs VMs from the source datastore to the
    target, largest first, and stops when the target would drop below the free-space
    reserve. Supports -WhatIf.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER SourceDatastore
    Datastore to empty.

.PARAMETER TargetDatastore
    Datastore to fill.

.PARAMETER MaxVMs
    Maximum VMs to move in one run.

.PARAMETER ReservePercent
    Free space to keep on the target.

.EXAMPLE
    .\Move-VMStorage.ps1 -Server vcsa01.lab.local -SourceDatastore ds-old -TargetDatastore ds-new -MaxVMs 3 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [string] $SourceDatastore,
    [Parameter(Mandatory)] [string] $TargetDatastore,
    [int] $MaxVMs = 5,
    [int] $ReservePercent = 20
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    $src = Get-Datastore -Name $SourceDatastore -Server $Server
    $dst = Get-Datastore -Name $TargetDatastore -Server $Server
    $vms = Get-VM -Datastore $src | Sort-Object UsedSpaceGB -Descending | Select-Object -First $MaxVMs
    $freeGB = $dst.FreeSpaceGB
    $keepGB = $dst.CapacityGB * $ReservePercent / 100

    foreach ($vm in $vms) {
        try {
            $need = $vm.ProvisionedSpaceGB
            if (($freeGB - $need) -lt $keepGB) {
                Write-Warning "$($vm.Name): needs up to $([math]::Round($need,0)) GB, target would drop below the $ReservePercent percent reserve. Stopping."
                break
            }
            if ($PSCmdlet.ShouldProcess($vm.Name, "Storage vMotion $($src.Name) -> $($dst.Name)")) {
                Move-VM -VM $vm -Datastore $dst -DiskStorageFormat Thin -Confirm:$false | Out-Null
                $freeGB -= $vm.UsedSpaceGB
                Write-Host "$($vm.Name): moved"
            }
        }
        catch { Write-Warning "$($vm.Name): $($_.Exception.Message)" }
    }
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
