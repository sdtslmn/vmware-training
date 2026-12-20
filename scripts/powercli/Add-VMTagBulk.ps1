<#
.SYNOPSIS
    Assigns a tag to many VMs, creating the tag if you allow it.

.DESCRIPTION
    Changes the environment. The category must already exist. Supports -WhatIf.

.PARAMETER Server
    vCenter Server name or IP address.

.PARAMETER Credential
    Optional credential. Prompted for if there is no open session.

.PARAMETER VMName
    VM names.

.PARAMETER Category
    Existing tag category.

.PARAMETER Tag
    Tag name.

.PARAMETER CreateTag
    Create the tag in the category if it does not exist.

.EXAMPLE
    .\Add-VMTagBulk.ps1 -Server vcsa01.lab.local -VMName web01,web02 -Category Owner -Tag Platform -WhatIf
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory)] [string] $Server,
    [pscredential] $Credential,
    [Parameter(Mandatory)] [string[]] $VMName,
    [Parameter(Mandatory)] [string] $Category,
    [Parameter(Mandatory)] [string] $Tag,
    [switch] $CreateTag
)

$ErrorActionPreference = 'Stop'

$connectedHere = $false
if (-not ($global:DefaultVIServers | Where-Object { $_.Name -eq $Server -and $_.IsConnected })) {
    if (-not $Credential) { $Credential = Get-Credential -Message "Credentials for $Server" }
    Connect-VIServer -Server $Server -Credential $Credential | Out-Null
    $connectedHere = $true
}

try {
    $cat = Get-TagCategory -Name $Category -Server $Server
    $tagObj = Get-Tag -Category $cat -Name $Tag -Server $Server -ErrorAction SilentlyContinue
    if (-not $tagObj) {
        if (-not $CreateTag) { throw "Tag '$Tag' not found in category '$Category'. Use -CreateTag to create it." }
        if ($PSCmdlet.ShouldProcess($Tag, "Create tag in category $Category")) {
            $tagObj = New-Tag -Name $Tag -Category $cat -Server $Server
        }
    }
    foreach ($vm in (Get-VM -Name $VMName -Server $Server)) {
        try {
            if ($tagObj -and (Get-TagAssignment -Entity $vm -Category $cat -ErrorAction SilentlyContinue | Where-Object { $_.Tag.Name -eq $Tag })) {
                Write-Host "$($vm.Name): already tagged"; continue
            }
            if ($PSCmdlet.ShouldProcess($vm.Name, "Assign tag $Category / $Tag")) {
                New-TagAssignment -Tag $tagObj -Entity $vm | Out-Null
                Write-Host "$($vm.Name): tagged"
            }
        }
        catch { Write-Warning "$($vm.Name): $($_.Exception.Message)" }
    }
}
finally {
    if ($connectedHere) { Disconnect-VIServer -Server $Server -Confirm:$false }
}
