# Boost touch input provenance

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
