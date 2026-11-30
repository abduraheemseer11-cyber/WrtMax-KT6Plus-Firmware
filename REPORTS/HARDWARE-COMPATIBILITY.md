# Hardware compatibility assessment

- SoC family `MediaTek MT7621` maps to OpenWrt target `ramips/mt7621`.
- Search of OpenWrt Table of Hardware / firmware profile resources did not establish an official `VIKOOMLINK KT-6Plus` profile.
- A community product video advertises MT7621, 256 MB DDR3, 128 MB NAND and dual-band AX1800 capability. This is not enough to derive a safe DTS or image format.
- Unknown and blocking: exact PCB revision; 2.4/5 GHz radio ICs and driver support; switch model and port mapping; NAND page/erase geometry and UBI layout; bootloader environment; factory/calibration partitions; recovery method.
- Result: no flashable image is generated and no other model profile is substituted.
