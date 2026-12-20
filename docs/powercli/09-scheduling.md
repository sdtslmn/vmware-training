# Scheduling and error handling

## Goal

Run a script on a schedule and make it fail in a clear, safe way.

## Script structure that works unattended

```powershell
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential
)

$ErrorActionPreference = 'Stop'

try {
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    # work here
}
catch {
    Write-Error "Run failed: $($_.Exception.Message)"
    exit 1
}
finally {
    Disconnect-VIServer -Server * -Confirm:$false -ErrorAction SilentlyContinue
}
```

Why this shape:

- `$ErrorActionPreference = 'Stop'` turns most errors into ones `catch` can see.
- `exit 1` tells the scheduler the run failed.
- `finally` closes the session even when something goes wrong.

## Windows Task Scheduler

1. Create a task that runs under the service account, with **Run whether user is logged on or not**.
2. Action: program `pwsh.exe`, arguments `-NoProfile -File C:\scripts\Get-OldSnapshots.ps1 -Server vcsa01.lab.local`.
3. Set a trigger, for example daily at 06:00.
4. Use the SecretManagement vault of that same service account.

## Linux or macOS cron

```cron
0 6 * * * /usr/bin/pwsh -NoProfile -File /opt/scripts/Get-OldSnapshots.ps1 -Server vcsa01.lab.local >> /var/log/vm-report.log 2>&1
```

## Handling errors per item

When looping over many VMs, one failure should not stop the rest:

```powershell
foreach ($name in $names) {
    try {
        Start-VM -VM $name -ErrorAction Stop | Out-Null
        Write-Host "Started $name"
    }
    catch {
        Write-Warning "Could not start ${name}: $($_.Exception.Message)"
    }
}
```

## Test before you schedule

1. Run it by hand with `-WhatIf`.
2. Run it by hand for real in a lab.
3. Run it as the service account, from the scheduler, once.
4. Check the log and the result.

## Alerting

Send failures to the people who can fix them: an email, a chat webhook or your monitoring tool. A job that fails silently is worse than no job.
