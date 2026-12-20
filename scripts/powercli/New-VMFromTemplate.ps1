<#
.SYNOPSIS
    Deploys one or many VMs from a template, using a CSV file.

.DESCRIPTION
    Reads a CSV with these columns: Name, Template, Host, Datastore, Network.
    Optional columns: NumCpu, MemoryGB, Folder, CustomizationSpec.
    Each name is checked first. If a VM with that name already exists it is skipped.
    Supports -WhatIf and -Confirm. A sample file is in the samples folder.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential.

.PARAMETER CsvPath
    Path to the CSV file.

.PARAMETER PowerOn
    Power the VMs on after deployment.

.EXAMPLE
    .\New-VMFromTemplate.ps1 -Server vcsa01.lab.local -CsvPath .\samples\new-vms.csv -WhatIf

.EXAMPLE
    .\New-VMFromTemplate.ps1 -Server vcsa01.lab.local -CsvPath .\samples\new-vms.csv -PowerOn
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [string] $CsvPath,
    [switch] $PowerOn
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path $CsvPath)) { throw "CSV not found: $CsvPath" }
$rows = Import-Csv -Path $CsvPath
$required = 'Name', 'Template', 'Host', 'Datastore', 'Network'
foreach ($col in $required) {
    if ($rows -and -not ($rows[0].PSObject.Properties.Name -contains $col)) { throw "CSV is missing the column '$col'." }
}

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    foreach ($row in $rows) {
        try {
            if (Get-VM -Name $row.Name -Server $Server -ErrorAction SilentlyContinue) {
                Write-Warning "$($row.Name): a VM with this name already exists, skipped."
                continue
            }

            $template  = Get-Template -Name $row.Template -Server $Server
            $vmHost    = Get-VMHost -Name $row.Host -Server $Server
            $datastore = Get-Datastore -Name $row.Datastore -Server $Server

            $params = @{
                Name      = $row.Name
                Template  = $template
                VMHost    = $vmHost
                Datastore = $datastore
                Server    = $Server
            }
            if ($row.Folder)            { $params.Location = Get-Folder -Name $row.Folder -Type VM -Server $Server | Select-Object -First 1 }
            if ($row.CustomizationSpec) { $params.OSCustomizationSpec = Get-OSCustomizationSpec -Name $row.CustomizationSpec -Server $Server }

            if ($PSCmdlet.ShouldProcess($row.Name, "Deploy from template $($row.Template)")) {
                $vm = New-VM @params

                if ($row.NumCpu -or $row.MemoryGB) {
                    $set = @{ VM = $vm; Confirm = $false }
                    if ($row.NumCpu)   { $set.NumCpu = [int]$row.NumCpu }
                    if ($row.MemoryGB) { $set.MemoryGB = [int]$row.MemoryGB }
                    Set-VM @set | Out-Null
                }

                Get-NetworkAdapter -VM $vm | Select-Object -First 1 |
                    Set-NetworkAdapter -NetworkName $row.Network -Confirm:$false | Out-Null

                if ($PowerOn) { Start-VM -VM $vm -Confirm:$false | Out-Null }
                Write-Host "$($row.Name): deployed"
            }
        }
        catch {
            Write-Warning "$($row.Name): $($_.Exception.Message)"
        }
    }
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
