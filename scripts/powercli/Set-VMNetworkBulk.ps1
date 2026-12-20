<#
.SYNOPSIS
    Moves VM network adapters to another port group from a CSV file.

.DESCRIPTION
    Changes the environment. The CSV needs the columns VM and Network. An optional Adapter
    column selects the adapter by name, for example 'Network adapter 1'. Supports -WhatIf.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER Path
    Path to the CSV file.

.EXAMPLE
    .\Set-VMNetworkBulk.ps1 -Server vcsa01.lab.local -Path .\nics.csv -WhatIf
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [string] $Path
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    foreach ($row in (Import-Csv -Path $Path)) {
        try {
            $vm = Get-VM -Name $row.VM -Server $Server
            $nics = Get-NetworkAdapter -VM $vm
            if ($row.Adapter) { $nics = $nics | Where-Object Name -eq $row.Adapter }
            foreach ($nic in $nics) {
                if ($nic.NetworkName -eq $row.Network) { continue }
                if ($PSCmdlet.ShouldProcess("$($vm.Name) / $($nic.Name)", "Network $($nic.NetworkName) -> $($row.Network)")) {
                    Set-NetworkAdapter -NetworkAdapter $nic -NetworkName $row.Network -Confirm:$false | Out-Null
                    Write-Host "$($vm.Name) / $($nic.Name): now on $($row.Network)"
                }
            }
        }
        catch { Write-Warning "$($row.VM): $($_.Exception.Message)" }
    }
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
