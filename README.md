# NeoOS

NeoOS is a macOS-inspired Debian GNU/Linux live system for standard 64-bit Intel/AMD PCs (x86_64).

## What this build produces

The GitHub Actions workflow builds a real, bootable **hybrid ISO** using Debian Live (live-build). It is not a theme archive. The image includes a GNOME desktop, Firefox ESR, Flatpak, GNOME Tweaks, Papirus icons, and common desktop utilities.

This first x86_64 milestone is a live USB image. Boot it in a virtual machine or from USB to test hardware compatibility. It does not target Apple Silicon or the MacBook Neo, and it does not alter disks automatically.

## Build with GitHub Actions

1. Open **Actions** in this repository.
2. Select **Build NeoOS x86_64 ISO**.
3. Select **Run workflow** on the main branch.
4. Wait for the job to finish, then open its run page.
5. Under **Artifacts**, download `neoos-live-amd64`.
6. Extract the ZIP. The ISO and SHA-256 checksum are inside.

The workflow also runs on pushes to main that change the live-build configuration.

## Write the ISO to USB

Use a USB imaging tool such as Balena Etcher. Select the extracted `.iso` file and the intended USB drive. Writing the image erases that USB drive. Boot the PC from the USB using its one-time boot menu.

For VirtualBox, create a Linux 64-bit VM and attach the ISO as its optical disk.

## Build details

- Base: Debian 13 (trixie)
- Architecture: amd64 (x86_64)
- Desktop: GNOME
- Image type: hybrid ISO (USB/optical boot)
- Browser: Firefox ESR
- Applications: Flatpak, GNOME Tweaks, file manager, terminal and system utilities

The live desktop includes a bottom Dash to Dock, translucent dock styling, and an original NeoOS gradient wallpaper. The GNOME top panel remains part of the desktop in this initial milestone; a dedicated macOS-style menu bar and full installer rebrand are planned follow-up work.

## License

MIT for original NeoOS scripts and configuration. Debian and third-party packages retain their respective licenses.
