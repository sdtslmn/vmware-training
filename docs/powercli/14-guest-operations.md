# Guest operations

PowerCLI can run commands inside a VM and copy files, through VMware Tools. No network connection to the guest is needed.

## Requirements

- VMware Tools running in the guest
- A guest account with the right to run the command
- vCenter permissions for guest operations on the VM

## Run a command

```powershell
$cred = Get-Credential   # guest account
Invoke-VMScript -VM web01 -ScriptText 'Get-Service W32Time' -ScriptType PowerShell -GuestCredential $cred
```

For Linux guests use `-ScriptType Bash`:

```powershell
Invoke-VMScript -VM lin01 -ScriptText 'df -h /' -ScriptType Bash -GuestCredential $cred
```

The result has `ScriptOutput` and `ExitCode`.

## Copy files

```powershell
Copy-VMGuestFile -Source .\app.conf -Destination C:\App\ -VM web01 -LocalToGuest -GuestCredential $cred
Copy-VMGuestFile -Source C:\Logs\app.log -Destination .\ -VM web01 -GuestToLocal -GuestCredential $cred
```

## Good uses

- Check a setting on many VMs before an upgrade
- Collect a log file
- Run a quick fix across a group

## Cautions

- Treat the guest credential like any secret. Do not hard-code it.
- A script run in the guest is a change. Test on one VM, then loop.
- Large output is slow. Return only what you need.
- For wide guest management use a proper configuration tool, and keep `Invoke-VMScript` for small jobs.

## Exercise

For three lab VMs, run a command that prints the OS version and collect the results into one table with the VM name.
