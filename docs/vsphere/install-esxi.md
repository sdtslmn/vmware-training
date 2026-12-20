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

## What the screens look like

These figures are schematic drawings made for this guide. They show the fields and values that matter, not the exact look of your version. The real screens differ a little between releases.

![ESXi installer: welcome: The installer starts from the ISO. Press Enter to continue.](../assets/img/set01-01-installer-welcome.svg)

*ESXi installer: welcome. The installer starts from the ISO. Press Enter to continue.*

![ESXi installer: select a disk: Pick the small boot disk. Keep data disks for datastores.](../assets/img/set01-02-select-disk.svg)

*ESXi installer: select a disk. Pick the small boot disk. Keep data disks for datastores.*

![ESXi installer: root password: Use a long unique password. Store it in a password manager.](../assets/img/set01-03-root-password.svg)

*ESXi installer: root password. Use a long unique password. Store it in a password manager.*

![ESXi Direct Console (DCUI): The host name and management IP appear at the bottom of the screen.](../assets/img/set01-04-dcui-main.svg)

*ESXi Direct Console (DCUI). The host name and management IP appear at the bottom of the screen.*

![DCUI: Configure Management Network: Set a static IP, DNS and host name here.](../assets/img/set01-05-dcui-network.svg)

*DCUI: Configure Management Network. Set a static IP, DNS and host name here.*

![ESXi Host Client: sign in: Open https://<host-ip>/ in a browser and sign in as root.](../assets/img/set01-06-host-client-login.svg)

*ESXi Host Client: sign in. Open https://<host-ip>/ in a browser and sign in as root.*

![ESXi Host Client: home: A healthy new host shows Normal state and one local datastore.](../assets/img/set01-07-host-client-home.svg)

*ESXi Host Client: home. A healthy new host shows Normal state and one local datastore.*

## Official docs

Search the vSphere documentation on [Broadcom TechDocs](https://techdocs.broadcom.com) for "Installing and Setting Up ESXi" for your version.

