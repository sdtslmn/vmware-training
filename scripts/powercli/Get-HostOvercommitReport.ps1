<#
.SYNOPSIS
    Shows CPU and memory overcommit per host for powered-on VMs.

.DESCRIPTION
    Read-only. Compares allocated vCPU and memory to what each host has.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER OutputPath
    Optional folder. When set, the report is also saved there as a CSV file.

.EXAMPLE
    .\Get-HostOvercommitReport.ps1 -Server vcsa01.lab.local
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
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
    $result = foreach ($h in (Get-VMHost -Server $Server)) {
        $vms = @(Get-VM -Location $h | Where-Object { $_.PowerState -eq 'PoweredOn' })
        $vcpu = ($vms | Measure-Object -Property NumCpu -Sum).Sum
        $mem = ($vms | Measure-Object -Property MemoryGB -Sum).Sum
        [pscustomobject]@{
            Host = $h.Name
            State = $h.ConnectionState
            PoweredOnVMs = $vms.Count
            Cores = $h.NumCpu
            VcpuAllocated = $vcpu
            VcpuPerCore = if ($h.NumCpu) { [math]::Round($vcpu / $h.NumCpu, 2) } else { 0 }
            MemoryGB = [math]::Round($h.MemoryTotalGB, 0)
            VmMemoryAllocatedGB = [math]::Round($mem, 0)
            MemoryRatio = if ($h.MemoryTotalGB) { [math]::Round($mem / $h.MemoryTotalGB, 2) } else { 0 }
        }
    }

    if ($OutputPath -and $result) {
        New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
        $file = Join-Path $OutputPath ("Get-HostOvercommitReport-{0:yyyyMMdd-HHmm}.csv" -f (Get-Date))
        $result | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Saved $file"
    }
    $result
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
