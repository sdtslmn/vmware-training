<#
.SYNOPSIS
    Saves the configuration bundle of each ESXi host to a folder.

.DESCRIPTION
    Uses Get-VMHostFirmware -BackupConfiguration for every connected host (or the hosts
    in one cluster) and stores the bundle in a dated sub folder. It does not change the
    hosts. Keep the bundles in a safe place, they contain configuration data.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential.

.PARAMETER DestinationPath
    Folder where the bundles are saved.

.PARAMETER Cluster
    Optional cluster name to limit the hosts.

.EXAMPLE
    .\Backup-HostConfig.ps1 -Server vcsa01.lab.local -DestinationPath C:\backup\esxi
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [string] $DestinationPath,
    [string] $Cluster
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    $folder = Join-Path $DestinationPath (Get-Date -Format 'yyyyMMdd-HHmm')
    New-Item -ItemType Directory -Path $folder -Force | Out-Null

    $hosts = if ($Cluster) { Get-Cluster -Name $Cluster -Server $Server | Get-VMHost } else { Get-VMHost -Server $Server }
    $hosts = $hosts | Where-Object ConnectionState -eq 'Connected'

    foreach ($h in $hosts) {
        try {
            Get-VMHostFirmware -VMHost $h -BackupConfiguration -DestinationPath $folder | Out-Null
            Write-Host "$($h.Name): saved"
        }
        catch {
            Write-Warning "$($h.Name): $($_.Exception.Message)"
        }
    }
    Write-Host "Bundles are in $folder"
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
