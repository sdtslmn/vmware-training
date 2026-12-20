<#
.SYNOPSIS
    Sets the remote syslog target on hosts and opens the syslog firewall rule.

.DESCRIPTION
    Changes the environment. Use a value such as udp://loghost.lab.local:514 or
    tcp://loghost.lab.local:514. Supports -WhatIf.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER SyslogHost
    Syslog target, for example udp://loghost.lab.local:514.

.PARAMETER Cluster
    Optional cluster name to limit the change.

.EXAMPLE
    .\Set-HostSyslog.ps1 -Server vcsa01.lab.local -SyslogHost udp://loghost.lab.local:514 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [string] $SyslogHost,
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
    $hosts = if ($Cluster) { Get-Cluster -Name $Cluster -Server $Server | Get-VMHost } else { Get-VMHost -Server $Server }
    foreach ($h in $hosts) {
        try {
            $setting = Get-AdvancedSetting -Entity $h -Name 'Syslog.global.logHost'
            if ($setting.Value -ne $SyslogHost -and $PSCmdlet.ShouldProcess($h.Name, "Set Syslog.global.logHost to $SyslogHost")) {
                Set-AdvancedSetting -AdvancedSetting $setting -Value $SyslogHost -Confirm:$false | Out-Null
            }
            $fw = Get-VMHostFirewallException -VMHost $h -Name 'syslog' -ErrorAction SilentlyContinue
            if ($fw -and -not $fw.Enabled -and $PSCmdlet.ShouldProcess($h.Name, 'Enable the syslog firewall rule')) {
                Set-VMHostFirewallException -Exception $fw -Enabled $true -Confirm:$false | Out-Null
            }
            Write-Host "$($h.Name): done"
        }
        catch { Write-Warning "$($h.Name): $($_.Exception.Message)" }
    }
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
