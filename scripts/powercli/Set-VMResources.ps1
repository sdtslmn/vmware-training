<#
.SYNOPSIS
    Changes vCPU count and memory on powered-off VMs.

.DESCRIPTION
    Changes VM hardware. Powered-on VMs are skipped with a warning, because most changes
    need the VM off unless hot add is enabled. Supports -WhatIf.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER Name
    VM names to change.

.PARAMETER NumCpu
    New vCPU count.

.PARAMETER MemoryGB
    New memory size in GB.

.EXAMPLE
    .\Set-VMResources.ps1 -Server vcsa01.lab.local -Name web01,web02 -NumCpu 4 -MemoryGB 8 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [string[]] $Name,
    [int] $NumCpu,
    [int] $MemoryGB
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    if (-not $NumCpu -and -not $MemoryGB) { throw 'Specify -NumCpu, -MemoryGB or both.' }
    foreach ($vm in (Get-VM -Name $Name -Server $Server)) {
        try {
            if ($vm.PowerState -ne 'PoweredOff') {
                Write-Warning "$($vm.Name): powered on, skipped. Shut it down first."
                continue
            }
            $set = @{ VM = $vm; Confirm = $false }
            $what = @()
            if ($NumCpu) { $set['NumCpu'] = $NumCpu; $what += "vCPU $($vm.NumCpu) -> $NumCpu" }
            if ($MemoryGB) { $set['MemoryGB'] = $MemoryGB; $what += "memory $([math]::Round($vm.MemoryGB,0)) GB -> $MemoryGB GB" }
            if ($PSCmdlet.ShouldProcess($vm.Name, ($what -join ', '))) {
                Set-VM @set | Out-Null
                Write-Host "$($vm.Name): $($what -join ', ')"
            }
        }
        catch { Write-Warning "$($vm.Name): $($_.Exception.Message)" }
    }
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
