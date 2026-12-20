<#
.SYNOPSIS
    Lists every virtual disk with size, format and datastore file.

.DESCRIPTION
    Read-only. One row per virtual disk. Useful to find thick disks that could be thin, and
    VMs with many disks.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER Name
    Optional VM names or wildcards. Default is all VMs.

.PARAMETER OutputPath
    Optional folder. When set, the report is also saved there as a CSV file.

.EXAMPLE
    .\Get-VMDiskReport.ps1 -Server vcsa01.lab.local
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
        foreach ($d in (Get-HardDisk -VM $vm)) {
            [pscustomobject]@{
                VM = $vm.Name
                Disk = $d.Name
                CapacityGB = [math]::Round($d.CapacityGB, 1)
                Format = $d.StorageFormat
                Persistence = $d.Persistence
                File = $d.Filename
            }
        }
    }

    if ($OutputPath -and $result) {
        New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
        $file = Join-Path $OutputPath ("Get-VMDiskReport-{0:yyyyMMdd-HHmm}.csv" -f (Get-Date))
        $result | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Saved $file"
    }
    $result
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
