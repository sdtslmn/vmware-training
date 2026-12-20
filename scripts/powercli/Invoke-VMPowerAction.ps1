<#
.SYNOPSIS
    Starts, shuts down or restarts a list of VMs.

.DESCRIPTION
    Takes VM names from -Name or from a CSV with a Name column. Supports -WhatIf and
    -Confirm. Shutdown and Restart use the guest OS through VMware Tools. A VM without
    running Tools is skipped with a warning unless you add -Force, which then uses a
    hard power off or reset. Use -Force with care, it is like pulling the plug.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential.

.PARAMETER Action
    Start, Shutdown or Restart.

.PARAMETER Name
    One or more VM names. Wildcards are allowed.

.PARAMETER CsvPath
    CSV file with a Name column.

.PARAMETER Force
    Allow hard power off or reset when Tools is not running.

.EXAMPLE
    .\Invoke-VMPowerAction.ps1 -Server vcsa01.lab.local -Action Shutdown -Name 'test*' -WhatIf

.EXAMPLE
    .\Invoke-VMPowerAction.ps1 -Server vcsa01.lab.local -Action Start -CsvPath .\vms.csv
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [ValidateSet('Start', 'Shutdown', 'Restart')] [string] $Action,
    [string[]] $Name,
    [string] $CsvPath,
    [switch] $Force
)

$ErrorActionPreference = 'Stop'

if (-not $Name -and -not $CsvPath) { throw 'Give -Name or -CsvPath.' }

$names = @()
if ($Name) { $names += $Name }
if ($CsvPath) {
    if (-not (Test-Path $CsvPath)) { throw "CSV not found: $CsvPath" }
    $names += (Import-Csv -Path $CsvPath).Name
}

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    $vms = foreach ($n in $names) { Get-VM -Name $n -Server $Server -ErrorAction SilentlyContinue }
    if (-not $vms) { Write-Warning 'No matching VMs found.'; return }

    foreach ($vm in $vms) {
        try {
            switch ($Action) {
                'Start' {
                    if ($vm.PowerState -eq 'PoweredOn') { Write-Host "$($vm.Name): already on"; continue }
                    if ($PSCmdlet.ShouldProcess($vm.Name, 'Power on')) { Start-VM -VM $vm -Confirm:$false | Out-Null; Write-Host "$($vm.Name): started" }
                }
                'Shutdown' {
                    if ($vm.PowerState -ne 'PoweredOn') { Write-Host "$($vm.Name): not powered on"; continue }
                    $toolsOk = $vm.ExtensionData.Guest.ToolsRunningStatus -eq 'guestToolsRunning'
                    if ($toolsOk) {
                        if ($PSCmdlet.ShouldProcess($vm.Name, 'Shut down guest')) { Stop-VMGuest -VM $vm -Confirm:$false | Out-Null; Write-Host "$($vm.Name): shutdown sent" }
                    }
                    elseif ($Force) {
                        if ($PSCmdlet.ShouldProcess($vm.Name, 'Hard power off')) { Stop-VM -VM $vm -Confirm:$false | Out-Null; Write-Host "$($vm.Name): powered off (hard)" }
                    }
                    else { Write-Warning "$($vm.Name): VMware Tools not running, skipped. Use -Force for a hard power off." }
                }
                'Restart' {
                    if ($vm.PowerState -ne 'PoweredOn') { Write-Host "$($vm.Name): not powered on"; continue }
                    $toolsOk = $vm.ExtensionData.Guest.ToolsRunningStatus -eq 'guestToolsRunning'
                    if ($toolsOk) {
                        if ($PSCmdlet.ShouldProcess($vm.Name, 'Restart guest')) { Restart-VMGuest -VM $vm -Confirm:$false | Out-Null; Write-Host "$($vm.Name): restart sent" }
                    }
                    elseif ($Force) {
                        if ($PSCmdlet.ShouldProcess($vm.Name, 'Hard reset')) { Restart-VM -VM $vm -Confirm:$false | Out-Null; Write-Host "$($vm.Name): reset (hard)" }
                    }
                    else { Write-Warning "$($vm.Name): VMware Tools not running, skipped. Use -Force for a hard reset." }
                }
            }
        }
        catch {
            Write-Warning "$($vm.Name): $($_.Exception.Message)"
        }
    }
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
