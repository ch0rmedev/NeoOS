# NeoOS

NeoOS is a macOS-inspired Debian GNU/Linux project with separate images for PCs and ARM64 virtual machines.

## Choose the right build

### iPad / UTM SE (experimental)
Use the **Build NeoOS iPad ARM64 ISO** workflow and download the `neoos-ipad-arm64` artifact. This edition targets ARM64 emulation in UTM SE and uses a deliberately small XFCE desktop with a Plank dock, Firefox ESR, and Flatpak.

**Important:** UTM SE does not provide JIT acceleration. Even an ARM64 guest is emulated, so desktop performance can be slow. This build is intended for experimentation, not a guarantee of smooth everyday use on an iPad. Keep the virtual machine's resolution modest and avoid running several applications at once.

### Intel/AMD PC
Use the **Build NeoOS x86_64 ISO** workflow and download the `neoos-live-amd64` artifact. This edition retains the GNOME desktop and is intended for standard 64-bit Intel/AMD computers.

## Build the iPad edition

1. Open **Actions** in this repository.
2. Select **Build NeoOS iPad ARM64 ISO**.
3. Select **Run workflow** on the main branch.
4. Wait for the job to finish, then open its run page.
5. Under **Artifacts**, download `neoos-ipad-arm64`.
6. Extract the ZIP to get `NeoOS-iPad-ARM64.iso` and its SHA-256 checksum.

The iPad workflow uses a native ARM64 GitHub Actions runner so it does not need to emulate ARM64 while assembling the live filesystem.

## UTM SE setup (starting point)

Create a new **Emulate** virtual machine, select **ARM64 (aarch64)**, and attach the ISO as the boot image. Start with a small display resolution and around 1–1.5 GB RAM if UTM SE permits it; the amount available to a VM is constrained by iPadOS. Use the default ARM CPU model and a modest virtual disk (12–16 GB). These are starting settings, not guaranteed performance values.

## PC build

The x86_64 workflow creates a hybrid ISO suitable for testing in a virtual machine or writing to USB with Balena Etcher. Writing an image erases the selected USB drive.

## Build details

- Base: Debian 13 (trixie)
- iPad edition: ARM64, XFCE, LightDM, Plank, Firefox ESR, Flatpak
- PC edition: amd64, GNOME, Firefox ESR, Flatpak
- Original NeoOS gradient wallpaper and Papirus icon theme

The iPad/UTM SE edition is an experimental live image. It is not a native iPad app and does not install Linux directly onto iPad hardware.

## License

MIT for original NeoOS scripts and configuration. Debian and third-party packages retain their respective licenses.
