<#
.SYNOPSIS
    Exports a VM inventory from vCenter to CSV.

.DESCRIPTION
    Read-only. Lists every VM with power state, CPU, memory, disk use, host, folder,
    guest OS and VMware Tools status. Writes a CSV and returns the objects.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. If omitted and no session exists, you are prompted.

.PARAMETER OutputPath
    Folder for the CSV file. Default is the current folder.

.EXAMPLE
    .\Get-VMInventory.ps1 -Server vcsa01.lab.local -OutputPath C:\reports
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [string] $OutputPath = '.'
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    $report = Get-VM -Server $Server | ForEach-Object {
        [pscustomobject]@{
            Name        = $_.Name
            PowerState  = $_.PowerState
            NumCpu      = $_.NumCpu
            MemoryGB    = $_.MemoryGB
            UsedGB      = [math]::Round($_.UsedSpaceGB, 1)
            ProvisionedGB = [math]::Round($_.ProvisionedSpaceGB, 1)
            Host        = $_.VMHost.Name
            Folder      = $_.Folder.Name
            GuestOS     = $_.Guest.OSFullName
            ToolsStatus = $_.ExtensionData.Guest.ToolsStatus
            IPAddress   = ($_.Guest.IPAddress | Select-Object -First 1)
        }
    }

    if (-not (Test-Path $OutputPath)) { New-Item -ItemType Directory -Path $OutputPath | Out-Null }
    $file = Join-Path $OutputPath ("vm-inventory-{0}-{1}.csv" -f $Server, (Get-Date -Format 'yyyyMMdd-HHmm'))
    $report | Export-Csv -Path $file -NoTypeInformation
    Write-Host "Wrote $($report.Count) VMs to $file"
    $report
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
