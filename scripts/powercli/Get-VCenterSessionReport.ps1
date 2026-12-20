<#
.SYNOPSIS
    Lists the open vCenter sessions: who, from where, and since when.

.DESCRIPTION
    Read-only. Needs a role that can read sessions, normally Administrator. Helpful for
    spotting forgotten automation logins.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER OutputPath
    Optional folder. When set, the report is also saved there as a CSV file.

.EXAMPLE
    .\Get-VCenterSessionReport.ps1 -Server vcsa01.lab.local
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
    $si = Get-View -Id ServiceInstance -Server $Server
    $sm = Get-View -Id $si.Content.SessionManager -Server $Server
    $result = foreach ($s in $sm.SessionList) {
        [pscustomobject]@{
            User = $s.UserName
            LoginTime = $s.LoginTime
            LastActive = $s.LastActiveTime
            IdleMinutes = [math]::Round(((Get-Date) - $s.LastActiveTime.ToLocalTime()).TotalMinutes, 0)
            ClientIP = $s.IpAddress
            UserAgent = $s.UserAgent
        }
    }
    $result = $result | Sort-Object LastActive

    if ($OutputPath -and $result) {
        New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
        $file = Join-Path $OutputPath ("Get-VCenterSessionReport-{0:yyyyMMdd-HHmm}.csv" -f (Get-Date))
        $result | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Saved $file"
    }
    $result
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
