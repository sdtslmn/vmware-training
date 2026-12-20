<#
.SYNOPSIS
    Checks basic host hardening: SSH, shell, NTP, lockdown and syslog.

.DESCRIPTION
    Read-only. One row per host. Flags SSH or the ESXi Shell running, missing NTP, lockdown
    mode off and no syslog target.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER Cluster
    Optional cluster name to limit the report.

.PARAMETER OutputPath
    Optional folder. When set, the report is also saved there as a CSV file.

.EXAMPLE
    .\Get-HostSecurityReport.ps1 -Server vcsa01.lab.local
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
        $svc = Get-VMHostService -VMHost $h
        $ssh = $svc | Where-Object Key -eq 'TSM-SSH'
        $shell = $svc | Where-Object Key -eq 'TSM'
        $ntp = $svc | Where-Object Key -eq 'ntpd'
        $log = (Get-AdvancedSetting -Entity $h -Name 'Syslog.global.logHost' -ErrorAction SilentlyContinue).Value
        [pscustomobject]@{
            Host = $h.Name
            SshRunning = $ssh.Running
            SshPolicy = $ssh.Policy
            ShellRunning = $shell.Running
            NtpRunning = $ntp.Running
            NtpServers = (Get-VMHostNtpServer -VMHost $h) -join ', '
            LockdownMode = $h.ExtensionData.Config.LockdownMode
            SyslogTarget = $log
            Attention = (@(
                if ($ssh.Running) { 'SSH running' }
                if ($shell.Running) { 'Shell running' }
                if (-not $ntp.Running) { 'NTP not running' }
                if ($h.ExtensionData.Config.LockdownMode -eq 'lockdownDisabled') { 'Lockdown off' }
                if (-not $log) { 'No syslog target' }
            ) -join '; ')
        }
    }

    if ($OutputPath -and $result) {
        New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
        $file = Join-Path $OutputPath ("Get-HostSecurityReport-{0:yyyyMMdd-HHmm}.csv" -f (Get-Date))
        $result | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Saved $file"
    }
    $result
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
