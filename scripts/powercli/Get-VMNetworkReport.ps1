<#
.SYNOPSIS
    Lists every VM network adapter with network, type, MAC and IP addresses.

.DESCRIPTION
    Read-only. One row per network adapter. IP addresses come from VMware Tools, so they are
    empty when Tools is not running.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER Name
    Optional VM names or wildcards. Default is all VMs.

.PARAMETER OutputPath
    Optional folder. When set, the report is also saved there as a CSV file.

.EXAMPLE
    .\Get-VMNetworkReport.ps1 -Server vcsa01.lab.local -OutputPath C:\Reports
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [string[]] $Name,
    [string] $OutputPath
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    $vms = if ($Name) { Get-VM -Name $Name -Server $Server } else { Get-VM -Server $Server }
    $result = foreach ($vm in $vms) {
        $ips = ($vm.Guest.IPAddress | Where-Object { $_ -match '^\d+\.\d+\.\d+\.\d+$' }) -join ', '
        foreach ($nic in (Get-NetworkAdapter -VM $vm)) {
            [pscustomobject]@{
                VM = $vm.Name
                PowerState = $vm.PowerState
                Adapter = $nic.Name
                Type = $nic.Type
                Network = $nic.NetworkName
                Mac = $nic.MacAddress
                Connected = $nic.ConnectionState.Connected
                GuestIPv4 = $ips
            }
        }
    }

    if ($OutputPath -and $result) {
        New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
        $file = Join-Path $OutputPath ("Get-VMNetworkReport-{0:yyyyMMdd-HHmm}.csv" -f (Get-Date))
        $result | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Saved $file"
    }
    $result
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
