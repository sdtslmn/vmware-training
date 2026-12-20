<#
.SYNOPSIS
    Creates the same snapshot on a list of VMs before a change window.

.DESCRIPTION
    Changes the environment. Adds the date and your user name to the description. Supports
    -WhatIf.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER VMName
    VM names.

.PARAMETER Name
    Snapshot name.

.PARAMETER Description
    Snapshot description.

.PARAMETER Memory
    Include VM memory.

.PARAMETER Quiesce
    Quiesce the guest file system (needs VMware Tools).

.EXAMPLE
    .\New-VMSnapshotBulk.ps1 -Server vcsa01.lab.local -VMName app01,app02 -Name 'Before patch' -WhatIf
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [string[]] $VMName,
    [Parameter(Mandatory)] [string] $Name,
    [string] $Description = 'Before change',
    [switch] $Memory,
    [switch] $Quiesce
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    $desc = '{0} ({1:yyyy-MM-dd HH:mm}, {2})' -f $Description, (Get-Date), $env:USERNAME
    foreach ($vm in (Get-VM -Name $VMName -Server $Server)) {
        try {
            if ($PSCmdlet.ShouldProcess($vm.Name, "Create snapshot '$Name'")) {
                New-Snapshot -VM $vm -Name $Name -Description $desc -Memory:$Memory -Quiesce:$Quiesce -Confirm:$false | Out-Null
                Write-Host "$($vm.Name): snapshot created"
            }
        }
        catch { Write-Warning "$($vm.Name): $($_.Exception.Message)" }
    }
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
