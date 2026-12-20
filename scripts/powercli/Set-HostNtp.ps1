<#
.SYNOPSIS
    Sets NTP servers and starts the NTP service on ESXi hosts.

.DESCRIPTION
    For each host in the chosen cluster (or all hosts), adds the NTP servers that are
    missing, sets the ntpd service to start with the host, and starts it. Existing NTP
    servers are kept unless you use -Replace. Supports -WhatIf and -Confirm.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential.

.PARAMETER NtpServer
    One or more NTP server names or IP addresses.

.PARAMETER Cluster
    Optional cluster name. Without it all hosts are processed.

.PARAMETER Replace
    Remove existing NTP servers that are not in -NtpServer.

.EXAMPLE
    .\Set-HostNtp.ps1 -Server vcsa01.lab.local -NtpServer ntp1.lab.local, ntp2.lab.local -Cluster 'Lab-Cluster' -WhatIf
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [string[]] $NtpServer,
    [string] $Cluster,
    [switch] $Replace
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

    foreach ($h in $hosts) {
        try {
            if ($h.ConnectionState -ne 'Connected' -and $h.ConnectionState -ne 'Maintenance') {
                Write-Warning "$($h.Name): state is $($h.ConnectionState), skipped."
                continue
            }

            $current = @(Get-VMHostNtpServer -VMHost $h)

            if ($Replace) {
                $extra = $current | Where-Object { $_ -notin $NtpServer }
                if ($extra -and $PSCmdlet.ShouldProcess($h.Name, "Remove NTP servers: $($extra -join ', ')")) {
                    Remove-VMHostNtpServer -VMHost $h -NtpServer $extra -Confirm:$false | Out-Null
                }
            }

            $missing = $NtpServer | Where-Object { $_ -notin $current }
            if ($missing -and $PSCmdlet.ShouldProcess($h.Name, "Add NTP servers: $($missing -join ', ')")) {
                Add-VMHostNtpServer -VMHost $h -NtpServer $missing | Out-Null
            }

            $svc = Get-VMHostService -VMHost $h | Where-Object Key -eq 'ntpd'
            if ($PSCmdlet.ShouldProcess($h.Name, 'Set ntpd to start with host and start it')) {
                Set-VMHostService -HostService $svc -Policy On | Out-Null
                if (-not $svc.Running) { Start-VMHostService -HostService $svc -Confirm:$false | Out-Null }
                else { Restart-VMHostService -HostService $svc -Confirm:$false | Out-Null }
                Write-Host "$($h.Name): NTP configured"
            }
        }
        catch {
            Write-Warning "$($h.Name): $($_.Exception.Message)"
        }
    }
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
