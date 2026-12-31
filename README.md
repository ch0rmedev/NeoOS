# NeoOS

A macOS-inspired Linux desktop profile for the Apple MacBook Neo (A18 Pro).

NeoOS is a customization layer for the Fedora GNOME installation supported by [Aurora Silicon](https://aurorasilicon.org/). It is designed for dual boot: keep macOS installed and use Aurora's supported installer and boot process.

> Early development: this repository builds a desktop customization bundle, not a standalone bootable ISO or firmware image.

## Install

1. Back up macOS.
2. Read Aurora's current [MacBook Neo device information](https://aurorasilicon.org/devices/) and installation instructions.
3. Use Aurora's official installer to install Fedora GNOME alongside macOS. Do not repartition manually using this project.
4. Download the `neoos-customization` artifact from GitHub Actions, extract it, and run `sudo ./install.sh`.
5. Log out and back in. Use GNOME Extensions to enable optional extensions.

NeoOS does not modify partitions, install boot firmware, or change the Apple boot picker. Never flash a generic ARM64 ISO to this Mac.

## Build

GitHub Actions validates the scripts and packages a versioned customization archive. This is not a complete OS image. A genuine installer image requires an Aurora-supported image-building and signing pipeline; this project will not pretend a generic ISO is bootable.

## License

MIT for original NeoOS scripts and configuration. Third-party packages and assets retain their own licenses.
