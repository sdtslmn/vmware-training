<#
.SYNOPSIS
    Lists triggered alarms on hosts, clusters, datastores and VMs.

.DESCRIPTION
    Read-only. Shows the alarm name, the object, the status colour and when it fired.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER OutputPath
    Optional folder. When set, the report is also saved there as a CSV file.

.EXAMPLE
    .\Get-AlarmReport.ps1 -Server vcsa01.lab.local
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
    $names = @{}
    $entities = @()
    $entities += Get-Cluster -Server $Server
    $entities += Get-VMHost -Server $Server
    $entities += Get-Datastore -Server $Server
    $entities += Get-VM -Server $Server
    $result = foreach ($e in $entities) {
        foreach ($s in @($e.ExtensionData.TriggeredAlarmState)) {
            if (-not $s) { continue }
            $id = $s.Alarm.ToString()
            if (-not $names.ContainsKey($id)) {
                $names[$id] = (Get-View -Id $s.Alarm -Server $Server).Info.Name
            }
            [pscustomobject]@{
                Object = $e.Name
                Type = $e.GetType().Name
                Alarm = $names[$id]
                Status = $s.OverallStatus
                Time = $s.Time
                Acknowledged = $s.Acknowledged
            }
        }
    }
    if (-not $result) { Write-Host 'No triggered alarms.' }

    if ($OutputPath -and $result) {
        New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
        $file = Join-Path $OutputPath ("Get-AlarmReport-{0:yyyyMMdd-HHmm}.csv" -f (Get-Date))
        $result | Export-Csv -Path $file -NoTypeInformation
        Write-Host "Saved $file"
    }
    $result
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
