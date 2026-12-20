# Install ESXi

## Goal

A running ESXi host with a fixed IP address, reachable from your PC.

## Before you start

- A host that meets the hardware requirements and compatibility list for your ESXi version, or a nested VM from the [lab page](../start/lab-setup.md).
- The ESXi installer ISO from the Broadcom support portal.
- Host name and IP address from your lab plan, and DNS records for them.

## Steps

1. Boot from the ISO and choose the installer.
2. Accept the licence agreement.
3. Select the disk to install on. Pick a local SSD or a small boot device, not a disk you plan to use for VM storage.
4. Choose the keyboard layout and set the `root` password. Use a long one and keep it in a password manager.
5. Confirm the install and reboot when asked. Remove the ISO.
6. At the console (DCUI) press **F2**, sign in as `root` and open **Configure Management Network**.
7. Set the network adapter, a fixed IPv4 address, subnet mask, gateway, DNS server and host name. Apply and restart the management network.
8. Open `https://<esxi-fqdn>/ui` in a browser and sign in as `root`. This is the Host Client.

!!! tip "Certificate warning"
    A fresh host uses a self-signed certificate, so the browser warns you. That is normal in a lab. In production replace it with a certificate from your own certificate authority.

## Check

- Ping the host by name and by IP.
- The Host Client opens and shows the host as connected.
- In the DCUI, **Test Management Network** passes.

## Next

Deploy [vCenter](deploy-vcenter.md) or, with one host, continue to [networking](networking.md).

## Official docs

Search the vSphere documentation on [Broadcom TechDocs](https://techdocs.broadcom.com) for "Installing and Setting Up ESXi" for your version.
