# Boost stock baseline — Mona XT2517-1

Source: publicly listed stock W1VAS36.62-22-26-1 Android 16 Boost firmware. ZIP length: 6,897,541,580 bytes; 48 entries, central directory readable. Relevant image lengths/CRC checked; stock flashfile and servicefile both identify the dedicated recovery partition.

- recovery.img: 134,217,728 bytes; boot header v4, kernel size zero; legacy LZ4 ramdisk; SHA-256 9d8b93ec3d2a6ac4f0d532fc9b54ba94a20bdc5f2ad5f3ce462d935478fae809.
- vendor_boot.img: 100,663,296 bytes; vendor header v4; one vendor ramdisk, DTB included; SHA-256 6c6ef36d01b90ceb8efa3c863265060e6a90752e62886da9517ea80ab2c7a937.
- boot.img: 100,663,296 bytes; kernel 36,456,960 bytes, ramdisk zero.
- Super logical size: 10,317,987,840 bytes; group limit 10,313,793,536 bytes. Stock LP metadata lists system, system_ext, product, vendor, vendor_dlkm, system_dlkm. Selected logical images extracted read-only for local inspection.
- Stock system/system_ext/product/vendor are EROFS, encrypted userdata and metadata F2FS.

Porting reference: sammyz/android_device_motorola_mona android-12.1 commit c2413847398cbc34bcbdcd09213603bbe1b67e54 (derived from SavedByLight, AOSP, SebaUbuntu, TeamWin, and credited upstream contributors). Apache-licensed configuration files and original notices retained. The tested upstream Android 16 hybrid is not identical to stock Boost. Different Android source generations, actual touch module build, and configuration still need validation.

This is initial source-only bring-up, not a compiled artifact. No private credentials, stock binaries or vendor crypto patches are included. Keep the stock kernel and vendor_boot intact; no physical flash or QEMU test has occurred. Full touch, authenticated decryption, and hardware functionality remain pending.
