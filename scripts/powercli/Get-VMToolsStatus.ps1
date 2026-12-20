<#
.SYNOPSIS
    Lists the VMware Tools status and version of every VM.

.DESCRIPTION
    Read-only. Shows the Tools running status, the version status (current, old, not
    installed) and the Tools version string for each VM. Use -OnlyProblems to hide VMs
    whose Tools are running and current.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential.

.PARAMETER OnlyProblems
    Show only VMs with Tools not running, not installed or out of date.

.EXAMPLE
    .\Get-VMToolsStatus.ps1 -Server vcsa01.lab.local -OnlyProblems
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [switch] $OnlyProblems
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    $report = Get-VM -Server $Server | ForEach-Object {
        $g = $_.ExtensionData.Guest
        [pscustomobject]@{
            Name           = $_.Name
            PowerState     = $_.PowerState
            ToolsRunning   = $g.ToolsRunningStatus
            ToolsVersionSt = $g.ToolsVersionStatus2
            ToolsVersion   = $g.ToolsVersion
            GuestOS        = $_.Guest.OSFullName
        }
    }

    if ($OnlyProblems) {
        $report = $report | Where-Object {
            $_.PowerState -eq 'PoweredOn' -and (
                $_.ToolsRunning -ne 'guestToolsRunning' -or
                $_.ToolsVersionSt -in @('guestToolsNotInstalled', 'guestToolsNeedUpgrade', 'guestToolsTooOld', 'guestToolsUnmanaged'))
        }
    }
    $report | Sort-Object Name
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
