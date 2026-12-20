# HTML reports and e-mail

CSV is good for data. People who read reports want a page with a few tables and colours.

## HTML from objects

```powershell
$style = '<style>table{border-collapse:collapse}td,th{border:1px solid #bbb;padding:4px 8px}th{background:#eee}</style>'
Get-Datastore | Select Name, CapacityGB, FreeSpaceGB |
    ConvertTo-Html -Head $style -Title 'Datastores' -PreContent '<h1>Datastores</h1>' |
    Set-Content .\datastores.html -Encoding UTF8
```

Use `-Fragment` to build a page from several tables, as `Invoke-WeeklyHealthCheck.ps1` does.

## Highlight problems

```powershell
$html = $rows | ConvertTo-Html -Fragment
$html = $html -replace '<td>(\d+(\.\d+)?)</td>', '<td>$1</td>'   # adjust to your layout
```

A simpler way is to add a Status column with text like OK or CHECK, and style it in CSS with a class set by your code.

## Send by e-mail

```powershell
Send-MailMessage -SmtpServer smtp.lab.local -From vmware@lab.local -To team@lab.local `
    -Subject 'Weekly health check' -Body $html -BodyAsHtml
```

`Send-MailMessage` is marked obsolete by Microsoft because it does not support modern authentication well. For an internal relay that accepts anonymous or IP-based sending it still works. For cloud mail, use the mail provider's API or a tested module.

## Schedule it

```powershell
.\Register-ReportTask.ps1 -TaskName 'VMware weekly health' `
    -ScriptPath C:\Scripts\Invoke-WeeklyHealthCheck.ps1 `
    -Arguments '-Server vcsa01.lab.local -OutputPath C:\Reports' -WhatIf
```

A scheduled task cannot answer a credential prompt, so use a secret store. See [credentials and security](08-credentials-security.md).

## Exercise

Make the weekly health check run every Monday and keep the last eight reports. Write a short script that deletes older ones.
