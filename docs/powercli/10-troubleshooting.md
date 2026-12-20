# PowerCLI troubleshooting

## Common problems

| Problem | Likely cause and fix |
|---|---|
| `Install-Module` fails or asks about an untrusted repository | Answer yes once, or run `Set-PSRepository PSGallery -InstallationPolicy Trusted` |
| `The term 'Get-VM' is not recognized` | PowerCLI is not loaded. Run `Import-Module VCF.PowerCLI`, or install it |
| Errors about conflicting modules, or odd cmdlet behaviour after an upgrade | Both `VMware.PowerCLI` and `VCF.PowerCLI` are installed. Remove the old one with `Uninstall-Module VMware.PowerCLI -AllVersions`, then check `Get-Module -ListAvailable VMware.VimAutomation*` |
| Certificate error on `Connect-VIServer` | Self-signed certificate. In a lab use `Set-PowerCLIConfiguration -InvalidCertificateAction Ignore`. In production install your CA certificate |
| `Cannot complete login due to an incorrect user name or password` | Wrong account, wrong domain (`user@domain` or `DOMAIN\user`), or locked account |
| Slow scripts | Do not call `Get-VM` inside a loop. Get once, store in a variable. Filter with cmdlet parameters first |
| `The operation is not allowed in the current state` | The VM is in the wrong power state, for example changing CPU on a running VM without hot add |
| A cmdlet seems to do nothing | Run with `-Verbose`. Check `$Error[0]` |
| Output is truncated in the console | Use `Format-List` or `Export-Csv` |
| Work on the wrong vCenter | You are connected to several. Check `$global:DefaultVIServers` and pass `-Server` |

## Debug tools

```powershell
$Error[0] | Format-List * -Force      # last error with detail
Get-PowerCLIConfiguration              # current settings
Get-Module VCF.PowerCLI -ListAvailable | Select Name, Version
Get-Module VMware.* -ListAvailable | Select Name, Version
```

## Use `-WhatIf` and `-Confirm`

`-WhatIf` shows what would happen. `-Confirm` asks per item. Both are on most cmdlets that change something.

## Asking for help

A good question includes:

1. PowerCLI version and PowerShell version.
2. vCenter version and build.
3. The exact command and the full error text.
4. What you expected.

Post it on the [Broadcom Community](https://community.broadcom.com/vmware-cloud-foundation) in the PowerCLI community. Remove passwords, tokens and internal names first.
