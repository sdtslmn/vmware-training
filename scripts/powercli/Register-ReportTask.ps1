<#
.SYNOPSIS
    Creates a Windows scheduled task that runs a PowerCLI script on a schedule.

.DESCRIPTION
    Changes the local computer. Registers a weekly or daily task that starts pwsh with a
    script and its arguments. The task runs as the current user and asks Windows for the
    password. No password is stored in the script. The target script should use a
    saved credential, for example from the SecretManagement module, because a scheduled
    task has nobody to answer a credential prompt. Supports -WhatIf.

.PARAMETER TaskName
    Name of the scheduled task.

.PARAMETER ScriptPath
    Full path of the script to run.

.PARAMETER Arguments
    Arguments for the script, as one string, for example "-Server vcsa01.lab.local".

.PARAMETER At
    Start time. Default 06:00.

.PARAMETER Daily
    Run daily. Without it the task runs weekly on -DayOfWeek.

.PARAMETER DayOfWeek
    Weekly day. Default Monday.

.EXAMPLE
    .\Register-ReportTask.ps1 -TaskName 'VMware weekly health' -ScriptPath C:\Scripts\Invoke-WeeklyHealthCheck.ps1 -Arguments '-Server vcsa01.lab.local -OutputPath C:\Reports' -WhatIf
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory)] [string] $TaskName,
    [Parameter(Mandatory)] [string] $ScriptPath,
    [string] $Arguments = '',
    [datetime] $At = '06:00',
    [switch] $Daily,
    [System.DayOfWeek] $DayOfWeek = 'Monday'
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path $ScriptPath)) { throw "Script not found: $ScriptPath" }
$pwsh = (Get-Command pwsh -ErrorAction Stop).Source

$action = New-ScheduledTaskAction -Execute $pwsh -Argument "-NoProfile -File `"$ScriptPath`" $Arguments"
$trigger = if ($Daily) { New-ScheduledTaskTrigger -Daily -At $At } else { New-ScheduledTaskTrigger -Weekly -DaysOfWeek $DayOfWeek -At $At }

if ($PSCmdlet.ShouldProcess($TaskName, "Register scheduled task for $ScriptPath")) {
    Register-ScheduledTask -TaskName $TaskName -Action $action -Trigger $trigger -User $env:USERNAME -RunLevel Limited | Out-Null
    Write-Host "Task '$TaskName' registered."
}
