# Modules, tests and CI

Scripts that grow need structure. Put shared code in a module, test it, and run the tests automatically.

## Move functions into a module

```text
VmwTools/
  VmwTools.psd1
  VmwTools.psm1
  Public/Get-VmOwner.ps1
  Private/Test-Name.ps1
```

`VmwTools.psm1` loads the files:

```powershell
Get-ChildItem -Path $PSScriptRoot\Public\*.ps1 | ForEach-Object { . $_.FullName }
Export-ModuleMember -Function (Get-ChildItem $PSScriptRoot\Public\*.ps1).BaseName
```

Create the manifest with `New-ModuleManifest`.

## Test with Pester

Pester is the PowerShell test framework. A test:

```powershell
Describe 'Get-VmOwner' {
    It 'returns the owner tag name' {
        Mock Get-TagAssignment { [pscustomobject]@{ Tag = [pscustomobject]@{ Name = 'Platform'; Category = [pscustomobject]@{ Name = 'Owner' } } } }
        Get-VmOwner -VM 'web01' | Should -Be 'Platform'
    }
}
```

`Mock` replaces PowerCLI calls, so the tests need no vCenter. Run them with `Invoke-Pester`.

## Static checks

```powershell
Install-Module PSScriptAnalyzer -Scope CurrentUser
Invoke-ScriptAnalyzer -Path .\scripts -Recurse
```

Run the analyzer on the scripts in this repository first. It finds style problems, unused variables and unsafe patterns, and it also parses the files, so it is a good first syntax check.

## CI

A pipeline that runs on every push:

```yaml
name: ps-checks
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Analyze and test
        shell: pwsh
        run: |
          Install-Module PSScriptAnalyzer, Pester -Force -Scope CurrentUser
          Invoke-ScriptAnalyzer -Path ./scripts -Recurse -EnableExit
          Invoke-Pester -Path ./tests -CI
```

## Exercise

Create a small module with two functions, write one Pester test for each, and run the analyzer over your scripts folder.
