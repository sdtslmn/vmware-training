# REST API from PowerShell

The vSphere Automation REST API lets any tool talk to vCenter with HTTPS and JSON. In PowerShell you can call it with `Invoke-RestMethod`.

## Get a session

```powershell
$cred = Get-Credential
$pair = '{0}:{1}' -f $cred.UserName, $cred.GetNetworkCredential().Password
$basic = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($pair))
$session = Invoke-RestMethod -Method Post -Uri "https://$Server/api/session" `
    -Headers @{ Authorization = "Basic $basic" }
$headers = @{ 'vmware-api-session-id' = $session }
```

Keep the password in memory only. Do not log the header.

## Call it

```powershell
Invoke-RestMethod -Uri "https://$Server/api/vcenter/vm" -Headers $headers
Invoke-RestMethod -Uri "https://$Server/api/vcenter/host" -Headers $headers
Invoke-RestMethod -Uri "https://$Server/api/vcenter/datastore" -Headers $headers
```

## Close the session

```powershell
Invoke-RestMethod -Method Delete -Uri "https://$Server/api/session" -Headers $headers
```

## CIS cmdlets

PowerCLI also has `Connect-CisServer` and `Get-CisService` to call the same services with objects:

```powershell
Connect-CisServer -Server $Server -Credential $cred
$svc = Get-CisService -Name com.vmware.vcenter.vm
$svc.list()
```

## When to use which

| Need | Use |
|---|---|
| Most admin tasks | PowerCLI cmdlets |
| Fast bulk reads | `Get-View` |
| Another language or tool | REST API |
| An API call with no cmdlet | REST or CIS |

The API reference and the exact paths for your version are on the Broadcom developer site. Check the paths for your version, because they change between releases.

## Exercise

List all VMs through the REST API and compare the count with `Get-VM`.
