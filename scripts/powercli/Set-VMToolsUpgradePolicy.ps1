<#
.SYNOPSIS
    Sets VMware Tools to upgrade at the next power cycle.

.DESCRIPTION
    Changes VM configuration. Sets the Tools upgrade policy to upgradeAtPowerCycle, or back
    to manual. Supports -WhatIf.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER Name
    Optional VM names or wildcards. Default is all VMs.

.PARAMETER Manual
    Set the policy to manual instead.

.EXAMPLE
    .\Set-VMToolsUpgradePolicy.ps1 -Server vcsa01.lab.local -Name 'web*' -WhatIf
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [string[]] $Name,
    [switch] $Manual
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    $policy = if ($Manual) { 'manual' } else { 'upgradeAtPowerCycle' }
    $vms = if ($Name) { Get-VM -Name $Name -Server $Server } else { Get-VM -Server $Server }
    foreach ($vm in $vms) {
        try {
            if ($vm.ExtensionData.Config.Tools.ToolsUpgradePolicy -eq $policy) { continue }
            if ($PSCmdlet.ShouldProcess($vm.Name, "Tools upgrade policy -> $policy")) {
                $spec = New-Object VMware.Vim.VirtualMachineConfigSpec
                $spec.Tools = New-Object VMware.Vim.ToolsConfigInfo
                $spec.Tools.ToolsUpgradePolicy = $policy
                $vm.ExtensionData.ReconfigVM($spec)
                Write-Host "$($vm.Name): $policy"
            }
        }
        catch { Write-Warning "$($vm.Name): $($_.Exception.Message)" }
    }
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
