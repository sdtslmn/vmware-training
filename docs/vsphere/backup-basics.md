# Backup and recovery basics

## Goal

Know what you need to protect and the options to do it.

## What to protect

| Item | Why |
|---|---|
| VMs and their data | The workloads |
| vCenter configuration | You can rebuild hosts, but losing vCenter settings costs time |
| Host configuration | Networking and storage settings per host |
| Templates, ISOs, scripts | Recreating them takes time |

## Options

| Option | Notes |
|---|---|
| Image-level backup tool | Reads VM disks through vSphere APIs, usually with change tracking, stored outside the datastore |
| Replication | Copies VMs to another site for faster recovery |
| vCenter file-based backup | Built into the appliance, sends to an SFTP or similar target |
| Storage array snapshots | Fast, but need array support and testing |

!!! warning "Test restores"
    A backup you have never restored is a guess. Schedule a monthly restore test of a real VM to an isolated network.

## The 3-2-1 idea

Keep three copies of the data, on two different media types, with one copy off site (or immutable).

## Simple vCenter backup steps

1. Open the VAMI interface at `https://<vcenter-fqdn>:5480` and sign in as `root`.
2. Go to **Backup** and choose **Configure**.
3. Enter the backup location, protocol and credentials, then schedule it.
4. Run **Backup now** once and check the result.

## Official docs

Search [Broadcom TechDocs](https://techdocs.broadcom.com) for "Backing up and restoring vCenter Server" for your version. Check your backup vendor's documentation for the supported vSphere versions.
