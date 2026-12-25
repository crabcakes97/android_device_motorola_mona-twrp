# TWRP for Moto G Stylus 5G (2025) — Mona

**CRONCH Labs 🐔 | Experimental QA bring-up**

- Device: Motorola Moto G Stylus 5G (2025), `mona`, XT2517-1 (Boost Mobile).
- Target: vendor_boot recovery layout; confirm header, ramdisk fragments, partition size, and stock DTB before building.
- Android: 16; stock baseline W1VAS36.62-22-26-1. User device build W1VAS36.62-22-26-7-2-4. The baseline is a near match, not confirmed interchangeable.
- Firmware reference: [Boost stock archive mirror](https://mirrors.lolinet.com/firmware/lenomola/2025/mona/official/Boost/).
- Hardware reference: [LineageOS Mona device tree](https://github.com/LineageOS/android_device_motorola_mona).

## Bring-up priorities

1. Inspect the stock archive and vendor_boot header, ramdisk fragments, DTB, kernel and vendor module inventory.
2. Create the device tree at `device/motorola/mona`, with root AndroidProducts.mk, BoardConfig.mk, device.mk, product makefile, recovery resources and fstab based on the observed firmware layout.
3. Select a compatible TWRP minimal source version; boot and touchscreen are the first milestones.
4. Test recovery UI and basic authorized ADB without writing device storage. Decryption is deferred.

## Status

Repository initialized; firmware inspection and device configuration pending. No recovery image has been built, flashed or hardware-tested. Do not flash a near-match stock image or any experimental artifact without verifying compatibility with your exact device and installed firmware.

No proprietary firmware files or private signing material are included. Device configuration remains experimental; verified boot and authentication protections must remain intact.
