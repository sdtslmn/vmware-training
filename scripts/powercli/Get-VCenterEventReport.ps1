<#
.SYNOPSIS
    Lists recent vCenter events, filtered by type.

.DESCRIPTION
    Read-only. Reads events from the last N hours. Use -Type to focus on errors and
    warnings.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER Hours
    How many hours back to read.

.PARAMETER Type
    Optional event types: Info, Warning, Error, User.

.PARAMETER MaxSamples
    Maximum events to read.

.PARAMETER OutputPath
    Optional folder. When set, the report is also saved there as a CSV file.

.EXAMPLE
    .\Get-VCenterEventReport.ps1 -Server vcsa01.lab.local -Hours 48 -Type Error,Warning
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [int] $Hours = 24,
    [string[]] $Type,
    [int] $MaxSamples = 1000,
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
    $args2 = @{ Server = $Server; Start = (Get-Date).AddHours(-$Hours); MaxSamples = $MaxSamples }
    if ($Type) { $args2['Type'] = $Type }
    $result = Get-VIEvent @args2 | ForEach-Object {
        [pscustomobject]@{
            Time = $_.CreatedTime
            User = $_.UserName
            EventType = $_.GetType().Name
            Message = $_.FullFormattedMessage
        }
    } | Sort-Object Time -Descending

    if ($OutputPath -and $result) {
        New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
        $file = Join-Path $OutputPath ("Get-VCenterEventReport-{0:yyyyMMdd-HHmm}.csv" -f (Get-Date))
        $result | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Saved $file"
    }
    $result
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
