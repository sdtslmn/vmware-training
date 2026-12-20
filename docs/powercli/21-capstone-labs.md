# Capstone labs

These labs combine several pages. Do them in your lab, and keep your notes and scripts in a Git repository.

## Lab 1: Weekly operations

1. Run `Invoke-WeeklyHealthCheck.ps1` and save the HTML.
2. Fix the three most important items it shows.
3. Schedule the check weekly with `Register-ReportTask.ps1`.
4. Write a one-page runbook for the check. See [runbooks](../pro/runbooks.md).

## Lab 2: Patch window

1. Run the host health and alarm reports.
2. Take snapshots of the test VMs with `New-VMSnapshotBulk.ps1 -WhatIf`, then for real.
3. Put one host in maintenance mode with `Set-HostMaintenance.ps1`.
4. Patch it with Lifecycle Manager, and bring it back.
5. Run the reports again and compare. Clean up the snapshots with `Get-OldSnapshots.ps1`.

## Lab 3: Tag and govern

1. Create owner, environment and backup tag categories.
2. Tag all VMs with `Add-VMTagBulk.ps1`.
3. Report untagged VMs, and fix them.
4. Create an anti-affinity rule for the VMs that must be apart.

## Lab 4: Network change

1. Build a distributed switch and two port groups.
2. Migrate VMs with a CSV and `Set-VMNetworkBulk.ps1 -WhatIf`.
3. Test with `Get-VMNetworkReport.ps1`.
4. Export the vDS configuration.

## Lab 5: Capacity review

1. Run `Get-ClusterCapacityReport.ps1`, `Get-HostOvercommitReport.ps1` and `Get-DatastoreVMFootprint.ps1`.
2. Size the next year for your lab following [sizing](../pro/sizing.md).
3. Write a short recommendation.

## Lab 6: Security pass

1. Run `Get-HostSecurityReport.ps1`, `Get-VCenterSessionReport.ps1` and `Export-VCenterPermissions.ps1`.
2. Fix what is flagged, add syslog with `Set-HostSyslog.ps1`.
3. Run them again and keep both reports.

## Lab 7: Rebuild test

1. Export the VM configurations with `Export-VMConfigToJson.ps1`.
2. Delete a test VM (from a copy or clone only).
3. Rebuild it from the JSON and a template. Time it.

## Lab 8: Code quality

1. Run PSScriptAnalyzer on the scripts folder and fix the findings.
2. Write Pester tests for one function.
3. Add the pipeline from [PowerCLI 19](19-modules-tests.md) to your repository.

!!! note
    The scripts in this repository were written carefully but have not been run on every vSphere version. Test each one in a lab and report problems as issues.
