<#
.SYNOPSIS
    Lists VMkernel adapters with IP, port group and enabled services.

.DESCRIPTION
    Read-only. One row per VMkernel adapter on every host. Shows which adapter carries
    management, vMotion, vSAN and fault tolerance traffic.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER Cluster
    Optional cluster name to limit the report.

.PARAMETER OutputPath
    Optional folder. When set, the report is also saved there as a CSV file.

.EXAMPLE
    .\Get-HostNetworkReport.ps1 -Server vcsa01.lab.local -Cluster Lab-Cluster
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [string] $Cluster,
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
    $hosts = if ($Cluster) { Get-Cluster -Name $Cluster -Server $Server | Get-VMHost } else { Get-VMHost -Server $Server }
    $result = foreach ($h in $hosts) {
        foreach ($v in (Get-VMHostNetworkAdapter -VMHost $h -VMKernel)) {
            [pscustomobject]@{
                Host = $h.Name
                Adapter = $v.Name
                PortGroup = $v.PortGroupName
                IP = $v.IP
                SubnetMask = $v.SubnetMask
                Mtu = $v.Mtu
                Management = $v.ManagementTrafficEnabled
                vMotion = $v.VMotionEnabled
                vSAN = $v.VsanTrafficEnabled
                FaultTolerance = $v.FaultToleranceLoggingEnabled
            }
        }
    }

    if ($OutputPath -and $result) {
        New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
        $file = Join-Path $OutputPath ("Get-HostNetworkReport-{0:yyyyMMdd-HHmm}.csv" -f (Get-Date))
        $result | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Saved $file"
    }
    $result
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
