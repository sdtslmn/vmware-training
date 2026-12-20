<#
.SYNOPSIS
    Saves a JSON file with the key settings of each VM, for reference or rebuild.

.DESCRIPTION
    Read-only. Writes one JSON file per VM into the output folder: CPU, memory, disks,
    network adapters, datastore, folder, resource pool, tags and notes. The files are a
    record of what the VM looked like. They are not a backup of the VM data.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER OutputPath
    Folder for the JSON files. Created if missing.

.PARAMETER Name
    Optional VM names or wildcards. Default is all VMs.

.EXAMPLE
    .\Export-VMConfigToJson.ps1 -Server vcsa01.lab.local -OutputPath C:\DR\config
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [string] $OutputPath,
    [string[]] $Name
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
    $vms = if ($Name) { Get-VM -Name $Name -Server $Server } else { Get-VM -Server $Server }
    foreach ($vm in $vms) {
        try {
            $cfg = [ordered]@{
                Name = $vm.Name
                PowerState = [string]$vm.PowerState
                NumCpu = $vm.NumCpu
                MemoryGB = $vm.MemoryGB
                GuestId = $vm.GuestId
                HardwareVersion = [string]$vm.HardwareVersion
                Folder = $vm.Folder.Name
                ResourcePool = $vm.ResourcePool.Name
                VMHost = $vm.VMHost.Name
                Notes = $vm.Notes
                Disks = @(Get-HardDisk -VM $vm | ForEach-Object {
                    [ordered]@{ Name = $_.Name; CapacityGB = $_.CapacityGB; Format = [string]$_.StorageFormat; File = $_.Filename }
                })
                Adapters = @(Get-NetworkAdapter -VM $vm | ForEach-Object {
                    [ordered]@{ Name = $_.Name; Network = $_.NetworkName; Type = [string]$_.Type; Mac = $_.MacAddress }
                })
                Tags = @(Get-TagAssignment -Entity $vm | ForEach-Object { "$($_.Tag.Category.Name)/$($_.Tag.Name)" })
                ExportedAt = (Get-Date).ToString('s')
            }
            $safe = ($vm.Name -replace '[^\w\.\-]', '_')
            $cfg | ConvertTo-Json -Depth 6 | Set-Content -Path (Join-Path $OutputPath "$safe.json") -Encoding UTF8
        }
        catch { Write-Warning "$($vm.Name): $($_.Exception.Message)" }
    }
    Write-Host "Saved files in $OutputPath"
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
