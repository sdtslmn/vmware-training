# Error handling and logging

A script that you run by hand can stop with a red error. A script that runs at night must say what happened and carry on where it is safe to.

## Errors

PowerShell has terminating and non-terminating errors. `try/catch` only catches terminating ones, so set the preference at the top of the script:

```powershell
$ErrorActionPreference = 'Stop'
```

Then wrap the work that can fail:

```powershell
foreach ($vm in Get-VM -Name $Names) {
    try {
        Set-VM -VM $vm -MemoryGB 8 -Confirm:$false -ErrorAction Stop
    }
    catch {
        Write-Warning "$($vm.Name): $($_.Exception.Message)"
        $failed += $vm.Name
    }
}
```

The scripts in the [library](../scripts/index.md) use the same pattern: one item can fail, the others continue, and a warning names the item.

## Always clean up

```powershell
try {
    Connect-VIServer -Server $Server -Credential $Credential
    # work
}
finally {
    Disconnect-VIServer -Server * -Confirm:$false -ErrorAction SilentlyContinue
}
```

## Logging

`Start-Transcript` is the easiest way to keep a record:

```powershell
$log = Join-Path $LogPath ("run-{0:yyyyMMdd-HHmm}.log" -f (Get-Date))
Start-Transcript -Path $log
try { ... } finally { Stop-Transcript }
```

For structured logs, write one line per event:

```powershell
function Write-Log {
    param([string]$Message, [string]$Level = 'INFO')
    '{0:s} {1} {2}' -f (Get-Date), $Level, $Message | Add-Content -Path $script:LogFile
}
```

Write what you did and to which object. Never write passwords or tokens to a log.

## Exit codes

A scheduler can only see the exit code. Return non-zero when something failed:

```powershell
if ($failed) { exit 1 } else { exit 0 }
```

## Safety switches

Use `[CmdletBinding(SupportsShouldProcess)]` and `$PSCmdlet.ShouldProcess()` so that `-WhatIf` works. Test with `-WhatIf` first, always.

## Exercise

Take `Add-VMTagBulk.ps1`, add a transcript log and a non-zero exit code when any VM fails.
