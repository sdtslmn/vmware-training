<#
.SYNOPSIS
    Reports snapshots older than a number of days, and can remove them with confirmation.

.DESCRIPTION
    By default read-only. With -Remove the script deletes the snapshots it found.
    Removal supports -WhatIf and -Confirm. Run with -WhatIf first. Deleting a large
    snapshot can take time and needs free datastore space.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential.

.PARAMETER OlderThanDays
    Age in days. Default 3.

.PARAMETER Remove
    Remove the snapshots found. Without this switch nothing is changed.

.EXAMPLE
    .\Get-OldSnapshots.ps1 -Server vcsa01.lab.local -OlderThanDays 7

.EXAMPLE
    .\Get-OldSnapshots.ps1 -Server vcsa01.lab.local -OlderThanDays 14 -Remove -WhatIf
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [ValidateRange(1, 3650)] [int] $OlderThanDays = 3,
    [switch] $Remove
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    $cutoff = (Get-Date).AddDays(-$OlderThanDays)
    $old = Get-VM -Server $Server | Get-Snapshot | Where-Object { $_.Created -lt $cutoff }

    $report = $old | ForEach-Object {
        [pscustomobject]@{
            VM          = $_.VM.Name
            Snapshot    = $_.Name
            Created     = $_.Created
            AgeDays     = [math]::Round(((Get-Date) - $_.Created).TotalDays, 1)
            SizeGB      = [math]::Round($_.SizeGB, 2)
            Description = $_.Description
        }
    }
    $report | Sort-Object AgeDays -Descending

    if ($Remove) {
        foreach ($snap in $old) {
            if ($PSCmdlet.ShouldProcess("$($snap.VM.Name) / $($snap.Name)", 'Remove snapshot')) {
                try {
                    Remove-Snapshot -Snapshot $snap -Confirm:$false
                    Write-Host "Removed $($snap.VM.Name) / $($snap.Name)"
                }
                catch {
                    Write-Warning "Could not remove $($snap.VM.Name) / $($snap.Name): $($_.Exception.Message)"
                }
            }
        }
    }
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
