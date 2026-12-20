<#
.SYNOPSIS
    Finds common housekeeping problems on VMs.

.DESCRIPTION
    Read-only. For each VM, checks for: a connected CD or ISO, snapshots older than a
    limit, VMware Tools not running on a powered-on VM, and VMs that have been powered
    off for longer than a limit (based on the latest power-off event if still in the
    event history). Outputs one row per finding.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential.

.PARAMETER SnapshotDays
    Snapshot age limit in days. Default 3.

.PARAMETER PoweredOffDays
    Powered-off limit in days. Default 90.

.EXAMPLE
    .\Get-VMHygieneReport.ps1 -Server vcsa01.lab.local
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [int] $SnapshotDays = 3,
    [int] $PoweredOffDays = 90
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

function New-Finding {
    param($VM, $Issue, $Detail)
    [pscustomobject]@{ VM = $VM; Issue = $Issue; Detail = $Detail }
}

try {
    $vms = Get-VM -Server $Server
    $snapCutoff = (Get-Date).AddDays(-$SnapshotDays)
    $offCutoff = (Get-Date).AddDays(-$PoweredOffDays)

    $findings = foreach ($vm in $vms) {
        # Connected CD or ISO
        foreach ($cd in (Get-CDDrive -VM $vm)) {
            if ($cd.ConnectionState.Connected -or $cd.IsoPath) {
                New-Finding $vm.Name 'CD or ISO attached' ($(if ($cd.IsoPath) { $cd.IsoPath } else { 'host device' }))
            }
        }

        # Old snapshots
        foreach ($s in (Get-Snapshot -VM $vm | Where-Object { $_.Created -lt $snapCutoff })) {
            New-Finding $vm.Name 'Old snapshot' "$($s.Name), created $($s.Created.ToString('yyyy-MM-dd')), $([math]::Round($s.SizeGB, 1)) GB"
        }

        # Tools not running on powered-on VMs
        if ($vm.PowerState -eq 'PoweredOn' -and $vm.ExtensionData.Guest.ToolsRunningStatus -ne 'guestToolsRunning') {
            New-Finding $vm.Name 'VMware Tools not running' $vm.ExtensionData.Guest.ToolsRunningStatus
        }

        # Long powered off
        if ($vm.PowerState -eq 'PoweredOff') {
            $evt = Get-VIEvent -Entity $vm -MaxSamples 200 -ErrorAction SilentlyContinue |
                Where-Object { $_ -is [VMware.Vim.VmPoweredOffEvent] } |
                Sort-Object CreatedTime -Descending | Select-Object -First 1
            if ($evt -and $evt.CreatedTime -lt $offCutoff) {
                New-Finding $vm.Name 'Powered off for a long time' "since $($evt.CreatedTime.ToString('yyyy-MM-dd'))"
            }
        }
    }

    $findings | Sort-Object Issue, VM
    Write-Host ("{0} findings on {1} VMs" -f @($findings).Count, @($vms).Count)
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
