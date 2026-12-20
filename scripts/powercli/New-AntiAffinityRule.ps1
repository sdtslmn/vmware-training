<#
.SYNOPSIS
    Creates a DRS anti-affinity rule so VMs run on different hosts.

.DESCRIPTION
    Changes the environment. Needs at least two VMs in the same cluster and DRS enabled.
    Supports -WhatIf.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER Cluster
    Cluster name.

.PARAMETER RuleName
    Name of the new rule.

.PARAMETER VMName
    At least two VM names.

.EXAMPLE
    .\New-AntiAffinityRule.ps1 -Server vcsa01.lab.local -Cluster Lab-Cluster -RuleName 'Separate DCs' -VMName dc01,dc02 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [string] $Cluster,
    [Parameter(Mandatory)] [string] $RuleName,
    [Parameter(Mandatory)] [string[]] $VMName
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    if ($VMName.Count -lt 2) { throw 'An anti-affinity rule needs at least two VMs.' }
    $c = Get-Cluster -Name $Cluster -Server $Server
    $vms = Get-VM -Name $VMName -Location $c
    if ($vms.Count -lt 2) { throw 'Fewer than two of the VMs were found in this cluster.' }
    if (Get-DrsRule -Cluster $c -Name $RuleName -ErrorAction SilentlyContinue) { throw "A rule named '$RuleName' already exists." }
    if ($PSCmdlet.ShouldProcess($c.Name, "Create anti-affinity rule '$RuleName' for $($vms.Name -join ', ')")) {
        New-DrsRule -Cluster $c -Name $RuleName -VM $vms -KeepTogether $false -Enabled $true | Out-Null
        Write-Host "Rule '$RuleName' created"
    }
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
