<#
.SYNOPSIS
    Runs several reports and writes one HTML health report, with optional e-mail.

.DESCRIPTION
    Read-only. Calls Get-HostHealthReport, Get-DatastoreReport, Get-ClusterCapacityReport,
    Get-AlarmReport and Get-OldSnapshots from the same folder, and combines the results into
    one HTML file. The scripts must be in the same folder. E-mail is sent only when you give
    -SmtpServer, -From and -To.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER OutputPath
    Folder for the HTML file.

.PARAMETER SmtpServer
    SMTP server for the optional e-mail.

.PARAMETER From
    Sender address.

.PARAMETER To
    Recipient addresses.

.EXAMPLE
    .\Invoke-WeeklyHealthCheck.ps1 -Server vcsa01.lab.local -OutputPath C:\Reports
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [string] $OutputPath,
    [string] $SmtpServer,
    [string] $From,
    [string[]] $To
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    $here = $PSScriptRoot
    $sections = [ordered]@{
        'Hosts'             = { & (Join-Path $here 'Get-HostHealthReport.ps1') -Server $Server }
        'Datastores'        = { & (Join-Path $here 'Get-DatastoreReport.ps1') -Server $Server }
        'Cluster capacity'  = { & (Join-Path $here 'Get-ClusterCapacityReport.ps1') -Server $Server }
        'Triggered alarms'  = { & (Join-Path $here 'Get-AlarmReport.ps1') -Server $Server }
        'Old snapshots'     = { & (Join-Path $here 'Get-OldSnapshots.ps1') -Server $Server }
    }
    $html = New-Object System.Text.StringBuilder
    [void]$html.AppendLine("<html><head><meta charset='utf-8'><title>Weekly health check</title><style>body{font-family:Segoe UI,Arial,sans-serif}table{border-collapse:collapse}td,th{border:1px solid #bbb;padding:4px 8px}th{background:#eee}</style></head><body>")
    [void]$html.AppendLine("<h1>Weekly health check: $Server</h1><p>Generated $(Get-Date -Format 'yyyy-MM-dd HH:mm')</p>")
    foreach ($key in $sections.Keys) {
        $rows = @(& $sections[$key] | Where-Object { $_ -isnot [string] })
        [void]$html.AppendLine("<h2>$key ($($rows.Count))</h2>")
        if ($rows.Count -gt 0) { [void]$html.AppendLine(($rows | ConvertTo-Html -Fragment | Out-String)) }
        else { [void]$html.AppendLine('<p>Nothing to report.</p>') }
    }
    [void]$html.AppendLine('</body></html>')

    New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
    $file = Join-Path $OutputPath ("health-check-{0:yyyyMMdd-HHmm}.html" -f (Get-Date))
    $html.ToString() | Set-Content -Path $file -Encoding UTF8
    Write-Host "Saved $file"

    if ($SmtpServer -and $From -and $To) {
        Send-MailMessage -SmtpServer $SmtpServer -From $From -To $To -Subject "Weekly health check: $Server" -Body $html.ToString() -BodyAsHtml
        Write-Host 'E-mail sent'
    }
    $result = $null
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
