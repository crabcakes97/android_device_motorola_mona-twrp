# CRONCH Labs Recovery for Moto G Stylus 5G (2025) — Mona

**Experimental QA bring-up | XT2517-1 (Boost), Android 16** 🐔

## Verified stock layout

The Boost stock firmware baseline W1VAS36.62-22-26-1 contains a dedicated `recovery.img`, not a recovery-in-vendor_boot target. Inspected images passed ZIP entry CRC and length checks.

| Stock image | Size | Header | Role |
|---|---:|---|---|
| recovery.img | 128 MiB | Android v4 | Kernel-less; legacy LZ4 recovery ramdisk; build target |
| vendor_boot.img | 96 MiB | Vendor v4 | Stock DTB and vendor ramdisk modules; preserve installed image |
| boot.img | 96 MiB | Android v4 | Stock kernel; preserve installed image |
| init_boot.img | 8 MiB | Android v4 | Normal boot ramdisk; preserve installed image |

The installed firmware may be newer; the stock baseline is a near match, not a universal compatibility guarantee.

- [Boost stock firmware mirror](https://mirrors.lolinet.com/firmware/lenomola/2025/mona/official/Boost/).
- [Sammyz Mona TWRP source](https://github.com/sammyz/android_device_motorola_mona): hardware-tested Android 15 recovery and Android 16 hybrid reference; use the legitimate open-source device configuration as the basis of the Boost adaptation, respecting attribution, and replace firmware-specific inputs with matching stock resources.
- [LineageOS Mona](https://github.com/LineageOS/android_device_motorola_mona) hardware reference.

## Recovery flavors

Planned separate QA branches: TWRP, OrangeFox, PitchBlack, CRONCH Recovery. YARP port research follows the shared native bring-up. All four flavors target `recovery.img`.

Build each recovery separately and QEMU smoke-test its exact artifact before QA release. Actual phone boot, touch, USB, and PIN-authenticated decryption require independent hardware validation. Report build, simulation and hardware results separately.

## Status

Stock image layout confirmed; Boost-specific touch module inventory and device-tree adaptation in progress. No CRONCH-built recovery images have been compiled, flashed or hardware-tested yet. Do not flash a near-match image without confirming device compatibility. No proprietary firmware files or private signing material included in this repository. Preserve verified boot and credential authentication.
