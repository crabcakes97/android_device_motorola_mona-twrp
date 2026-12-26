# CRONCH Labs Recovery for Moto G Stylus 5G (2025) — Mona

**Powered by CRONCH Labs** 🐔

**Experimental QA bring-up | XT2517-1 (Boost and RETUS QA), Android 16** 🐔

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

Separate QA branches: `mona-twrp-qa`, `mona-orangefox-qa`, `mona-pbrp-qa`, `mona-cronch-qa`. YARP port research follows the shared native bring-up. All four flavors target `recovery.img`.

Build each recovery separately and QEMU smoke-test its exact artifact before QA release. Actual phone boot, touch, USB, and PIN-authenticated decryption require independent hardware validation. Report build, simulation and hardware results separately.

## Build matrix

| Flavor | QA branch / workflow | Recovery source |
| --- | --- | --- |
| TWRP | `mona-twrp-qa` / [Actions](https://github.com/crabcakes97/android_device_motorola_mona-twrp/actions/workflows/mona-twrp-qa.yml) | TWRP-Test Android 16 native classic UI, pinned `0315dbb53c47a0532546b7056f6af71b4dc0ddab` |
| OrangeFox | `mona-orangefox-qa` / [Actions](https://github.com/crabcakes97/android_device_motorola_mona-twrp/actions/workflows/mona-orangefox-qa.yml) | Official OrangeFox `fox_16.0` |
| PitchBlack | `mona-pbrp-qa` / [Actions](https://github.com/crabcakes97/android_device_motorola_mona-twrp/actions/workflows/mona-pbrp-qa.yml) | Android 16 community forward-port, pinned `6d7e4bbd217ed5667e9a5bdc1fbc97cb46831287`; QA preserves verified boot and authentication |
| CRONCH | `mona-cronch-qa` / [Actions](https://github.com/crabcakes97/android_device_motorola_mona-twrp/actions/workflows/mona-cronch-qa.yml) | OrangeFox 16 with original CRONCH read-only Live Log, Rescue Check, The Coop and artwork ported from `acbc803acfbfc1ba38d2c0714e83dcdeb9722098` |

The Android 16 source trees use the supported Mona product (`lunch twrp_mona-bp2a-eng`) and `mka recoveryimage`; flavor-specific recovery source and overlays are selected by each workflow, not by renaming an image. All build outputs are experimental until image validation and exact-artifact QEMU boot are recorded. Physical Boost/RETUS compatibility is not verified by QEMU.

## Status — December 25, 2026

All four initial Android 16 workflow artifacts compiled and passed image checks (128 MiB kernel-less boot header v4). The first TWRP-Test build used upstream GUI2 / YARP 4.0.0 and reached its home menu in isolated generic ARM64 QEMU with a synthetic read-only GPT/LP storage fixture. It is not the classic TeamWin UI. The TWRP workflow now pins the pre-GUI2 Android 16 source separately. OrangeFox and PitchBlack reproduced a DRM framebuffer allocation/cleanup failure in QEMU; source fixes were applied to both and the inherited CRONCH code. Corrected native builds are underway.

| Flavor | Current build | QA status |
| --- | --- | --- |
| TWRP classic UI | [Run #3](https://github.com/crabcakes97/android_device_motorola_mona-twrp/actions/runs/51874886059) | Superseded; cancelled |
| OrangeFox | [Run #3](https://github.com/crabcakes97/android_device_motorola_mona-twrp/actions/runs/51873058516) | Superseded; cancelled |
| PitchBlack | [Run #2](https://github.com/crabcakes97/android_device_motorola_mona-twrp/actions/runs/51872601465) | Earlier compile passed; display fix rebuild |
| CRONCH | [Run #3](https://github.com/crabcakes97/android_device_motorola_mona-twrp/actions/runs/51874566415) | Superseded; cancelled |
| YARP / upstream GUI2 prototype | [Run #2](https://github.com/crabcakes97/android_device_motorola_mona-twrp/actions/runs/51861590685) | QEMU home menu reached; device-specific port and hardware validation pending |

**No flashable release yet.** QEMU uses a generic kernel, virtual input/display and synthetic empty storage; it does not establish physical boot, working touch, USB or PIN-authenticated file-based decryption. RETUS support is a separate planned validation target, not a confirmed working build. No proprietary firmware files or private signing materials are included. Preserve verified boot and credential authentication.


## Upstream boot-control integration

The open-source Qualcomm boot-control and GPT utility sources are imported from [sammyz's Mona tree](https://github.com/sammyz/android_device_motorola_mona/tree/c2413847398cbc34bcbdcd09213603bbe1b67e54), retaining original source notices, attribution to SavedByLight and prior contributors, and the separate bootctrl license notice. The recovery-only HIDL manifest, USB/bootdevice initialization subset and package definitions are staged for Android 16; compilation and device HAL behavior require verification. The historical USB configuration is retained as a reference in `docs/` until tested against this native base. The recovery and TWRP fstab entries use the verified Boost EROFS layout. The read-only slot diagnostic reports the HAL's slot count and current slot. The matching Boost stock input inventory is separate from upstream Android 15 binaries. No stock hardware kernel or DTB is required in the public source tree for a header-v4 kernel-less recovery build. Do not replace installed vendor_boot with a mismatched image.

Firmware staging: run the existing `prepare-touch-inputs.py` with locally extracted, matching `vendor` and `vendor_dlkm` filesystems. It verifies all 12 known SHA-256 inputs and stages the matching modules and panel files under `recovery/root/lib/`. Public source-only CI does not yet include proprietary binaries, and its QEMU result is not evidence of physical touchscreen support. Only publish stock files if redistribution permission is verified. Upstream credential-authenticated recovery patches are kept in source for review against their pinned platform; they are not automatically applied to the native Android 16 build. Fingerprint overrides and mismatched stock prebuilts are not active.

## Credits

Special thanks to **[sammyz](https://github.com/sammyz/android_device_motorola_mona)** for the original working Mona recovery tree and documentation, and SavedByLight, TeamWin, AOSP, SebaUbuntu, Qualcomm/Linux Foundation and other credited upstream contributors. Pinned reference commit: `c2413847398cbc34bcbdcd09213603bbe1b67e54`. CRONCH Labs is adapting the licensed source to the Boost stock image layout, not claiming upstream hardware test results as our own.

## Boost stock baseline — Mona XT2517-1

Source: publicly listed stock W1VAS36.62-22-26-1 Android 16 Boost firmware. ZIP length: 6,897,541,580 bytes; 48 entries, central directory readable. Relevant image lengths/CRC checked; stock flashfile and servicefile both identify the dedicated recovery partition.

- recovery.img: 134,217,728 bytes; boot header v4, kernel size zero; legacy LZ4 ramdisk; SHA-256 9d8b93ec3d2a6ac4f0d532fc9b54ba94a20bdc5f2ad5f3ce462d935478fae809.
- vendor_boot.img: 100,663,296 bytes; vendor header v4; one vendor ramdisk, DTB included; SHA-256 6c6ef36d01b90ceb8efa3c863265060e6a90752e62886da9517ea80ab2c7a937.
- boot.img: 100,663,296 bytes; kernel 36,456,960 bytes, ramdisk zero.
- Super logical size: 10,317,987,840 bytes; group limit 10,313,793,536 bytes. Stock LP metadata lists system, system_ext, product, vendor, vendor_dlkm, system_dlkm. Selected logical images extracted read-only for local inspection.
- Stock system/system_ext/product/vendor are EROFS, encrypted userdata and metadata F2FS.

Porting reference: sammyz/android_device_motorola_mona android-12.1 commit c2413847398cbc34bcbdcd09213603bbe1b67e54 (derived from SavedByLight, AOSP, SebaUbuntu, TeamWin, and credited upstream contributors). Apache-licensed configuration files and original notices retained. The tested upstream Android 16 hybrid is not identical to stock Boost. Different Android source generations, actual touch module build, and configuration still need validation.

These are source-only QA builds, not approved hardware images. No private credentials or stock binaries are included. The native Android 16 workflow does not apply the upstream Android 12.1 crypto patches. Keep the stock kernel and vendor_boot intact; no physical flash or phone boot has been verified. Full touch, authenticated decryption, and hardware functionality remain pending.

## Boost touch input provenance

Stock W1VAS36.62-22-26-1, vendor and vendor_dlkm EROFS inspected. Goodix driver vermagic: `6.6.87-4k-g0f92714fe523`. Match running stock kernel before use; no physical touch test. Controller modules, dependencies and Goodix panel firmware below are local-only inputs, not redistributable repository content.

| Stock path | SHA-256 |
|---|---|
| `vendor_dlkm/lib/modules/mmi_relay.ko` | `1c5f1e039df1f8e88032686060b113fbca4c777e3b28577fc9d45f46762fb6ca` |
| `vendor_dlkm/lib/modules/sensors_class.ko` | `a180c3e7cb1434ec9cdbebb02eecfc304a7cf6e2af80c45c5bfa7263f46117a5` |
| `vendor_dlkm/lib/modules/panel_event_notifier.ko` | `30fa9b19671a975909542fdca76b54d01b79f61e4a1944272875e6b753a79031` |
| `vendor_dlkm/lib/modules/touchscreen_mmi.ko` | `1fb843827a6cb0c1c73e1ecdee29b29f677363cc99ed1207b17e561d692e78ee` |
| `vendor_dlkm/lib/modules/hall_pen.ko` | `aa6e5c8ebc337d1a94121f7ec9429bb392eff140369fb7a5debca0c7628048e5` |
| `vendor_dlkm/lib/modules/mmi_annotate.ko` | `5ae2cf78e881f85dda5423399bc7bcfe30c40ef3e668b3a2f092518814ad00ff` |
| `vendor_dlkm/lib/modules/mmi_info.ko` | `6610801425a1f251b883a20fc8f0a38b99ab777f8b277360ad8fa9b22439b34e` |
| `vendor_dlkm/lib/modules/goodix_brl_mmi.ko` | `165363b417e2af740544c3b5a4fab55f05928a22d351c82e96e37efdfa79f18f` |
| `vendor/firmware/goodix-tm-gt9916P-2501240A-6793047A-mona.bin` | `b8f516cf3f2343fb39924c1333267d7825edde71002f0df43c28c5cbb0f29988` |
| `vendor/firmware/tm_goodix_cfg_group.bin` | `5183c4fed4ef09feed0a66e1fe6fd3326648b9187f1e2a8500400080738d5d8e` |
| `vendor/firmware/goodix-csot-gt9916P-25012409-67933DE8-mona.bin` | `47d9625a62ed5e0d09077f27debe83f4ba88567d0d98c43fb0cbc07ba78eaa24` |
| `vendor/firmware/csot_goodix_cfg_group.bin` | `b249ffd1985ba852c7272cb91e205f5d7bafd2044cdeeb358eb08eaf514a1eaf` |

Dependency candidates absent from vendor_dlkm: none. Check stock vendor_boot module availability where appropriate. No fingerprint or credential code is imported.

## Upstream compatibility and source tracking

The common source baseline is pinned to Sammyz’s `c2413847398cbc34bcbdcd09213603bbe1b67e54`. The recovery patches and platform manifest are retained as upstream source for the pinned Android 12.1 recovery stack; they are not automatically applied to unrelated Android 16 recovery cores. PIN-authenticated decryption on the upstream Android 15 vendor / Android 16 GSI hybrid does not establish native Boost Android 16 compatibility. The boot-only source QA configuration does not mount userdata or metadata. Matching stock modules and firmware are private build inputs. Preserve normal credential verification and actual security properties. All current old Actions runs were superseded; do not publish their artifacts as this revision.

Upstream validation and history: [Sammyz’s README](https://github.com/sammyz/android_device_motorola_mona/blob/c2413847398cbc34bcbdcd09213603bbe1b67e54/README.md), [Android 16 validation](https://github.com/sammyz/android_device_motorola_mona/blob/c2413847398cbc34bcbdcd09213603bbe1b67e54/docs/ANDROID16-VALIDATION.md).

Source review: 36 upstream files retained byte-for-byte; 13 adapted upstream files, with changes limited to carrier layout, recovery initialization/product choices, safety-preserving compatibility gates, local touch staging and documentation. Old Android 15 stock binaries and version property overrides are not part of the public native Android 16 QA tree. No claim of native Boost decryption. The separate YARP QA flavor is planned; the earlier QEMU prototype is not a completed carrier recovery.

**Fullscreen / haptics QA:** Full-size recovery removes the 100-pixel top/bottom offsets. TWRP haptics is enabled with the installed stock vendor_boot module loader, without hard-coding a firmware build. Optional private staging accepts a haptics module pair from the target's own stock vendor_boot, records hashes and checks that both originate from the same build. Normal kernel compatibility enforcement remains intact; no proprietary modules are committed. Physical vibration and screen cutout usability are not verified. The current native Android 16 boot-only authentication gate remains unchanged.
