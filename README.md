# WrtMax Firmware Solutions — VIKOOMLINK KT-6Plus

**Status: hardware-gated integration repository; not yet a flashable KT-6Plus image.**

This repository uses the supplied WrtMax logo and targets the OpenWrt 24.10.0 `ramips/mt7621` build family. The SoC family alone does not identify the board. The exact KT-6Plus PCB revision, NAND geometry/partition map, Ethernet switch wiring, Wi-Fi chipsets, calibration data locations, and bootloader image format have not been independently established. Therefore no device profile, DTS, partition layout, or flashable image is guessed. `scripts/build.sh` intentionally stops until an explicitly verified `DEVICE_PROFILE` is supplied.

A public product video describes a KT-6 Plus variant as MT7621, 256 MB DDR3, 128 MB NAND and AX1800-class dual-band Wi-Fi, but it is not a board-level hardware dump and does not establish the precise radio chips, NAND partition map, or PCB revision. Do not treat those claims as sufficient for flashing.

## Build

1. Obtain a full boot log (`ubus call system board`, `cat /proc/mtd`, `dmesg`, `ip link`, `iw phy`, `ubus call system board`) and clear photos of both PCB sides/labels.
2. Identify the exact revision and upstream OpenWrt profile, or develop and review a device tree/partition definition against the physical board.
3. Copy `config/device.env.example` to `config/device.env`, set the verified `DEVICE_PROFILE`, and update `config/.config` with the matching `CONFIG_TARGET_DEVICE` symbol and board-specific packages.
4. Run `scripts/verify-hardware.sh`, `scripts/verify-config.sh`, then `scripts/build.sh` on a Linux build host.

GitHub Actions is configured to validate the repository. The build workflow will fail closed while the hardware profile is unset.

## Requested defaults and safety notes

The requested management IP is `192.168.1.20`, hostname `OpenWrt-131`, DHCP disabled, no WAN logical interface, open SSIDs `AbduRaheem_2G` and `AbduRaheem_5G`, channels 5 and 36. These network/radio defaults are deliberately not injected into device configuration until the actual switch/radio map and regulatory domain are known. Requested 40 dBm is never forced; the regulatory domain and driver limits take precedence.

Passwordless root is unsafe on any shared or untrusted network. Use a physically isolated setup LAN and set a strong root password immediately after first boot. Never expose LuCI/SSH to the public Internet.

## Included applications

- WrtMax branding assets and a dark-purple stylesheet (the stylesheet is a starting asset, not a fully registered LuCI theme yet).
- Basic LuCI dashboard shell displaying system information returned by ubus.
- Spectrum page shell; live channel survey/chart collection is not implemented yet. It is not a hardware RF spectrum analyzer.
- Conservative VLAN CLI helper with input validation and backups; it refuses to guess the DSA/swconfig device topology.
- Basic CPU telemetry from Linux sysfs; governor/frequency control UI is not implemented.
- Basic bridge STP status reporting; automatic loop detection and recovery are not implemented.

This repository has not been run through a complete OpenWrt compile in this environment. The validation workflow and local checks are not a substitute for a successful target build and physical recovery testing.

## Local validation

Run `scripts/validate.sh`. It checks shell syntax, required directories, package Makefile structure and network intent. It does not compile OpenWrt or validate a physical board.
