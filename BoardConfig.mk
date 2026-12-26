#
# Copyright (C) 2025 The Android Open Source Project
# Copyright (C) 2025 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Local mona recovery configuration, based on SavedByLight's android-12.1 tree.
# Hardware layout and modules verified against the connected XT2517-1.
DEVICE_PATH := device/motorola/mona
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := kryo300
TARGET_NO_BOOTLOADER := true
TARGET_BOARD_PLATFORM := parrot
TARGET_BOOTLOADER_BOARD_NAME := mona
TARGET_SCREEN_DENSITY := 450

# Stock recovery is a header-v4 ramdisk-only image. Use the installed kernel.
TARGET_NO_KERNEL := true
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := true
BOARD_BOOTIMG_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS += --header_version 4
BOARD_RECOVERY_MKBOOTIMG_ARGS := --header_version 4
BOARD_RAMDISK_USE_LZ4 := true
BOARD_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 134217728
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_FLASH_BLOCK_SIZE := 262144
BOARD_AVB_ENABLE := true
TARGET_COPY_OUT_VENDOR := vendor
BOARD_SUPER_PARTITION_SIZE := 10317987840
BOARD_SUPER_PARTITION_GROUPS := mot_dp_group
BOARD_MOT_DP_GROUP_PARTITION_LIST := system system_ext product vendor vendor_dlkm system_dlkm
BOARD_MOT_DP_GROUP_SIZE := 10313793536
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TARGET_RECOVERY_DEVICE_DIRS := $(DEVICE_PATH)
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_HAS_NO_SELECT_BUTTON := true
RECOVERY_SDCARD_ON_DATA := true
TARGET_RECOVERY_QCOM_RTC_FIX := true

# Android 15 FBEv2 + metadata encryption + hardware-wrapped keys.
# Native Boost authenticated crypto remains a separate validation gate; no Android 15 key service prebuilts.
TW_INCLUDE_CRYPTO := false
TW_INCLUDE_CRYPTO_FBE := false
TW_INCLUDE_FBE_METADATA_DECRYPT := false
TW_THEME := portrait_hdpi
TW_Y_OFFSET := 0
TW_H_OFFSET := 0
TW_EXTRA_LANGUAGES := true
TW_DEVICE_VERSION := mona-boost-qa
TW_BRIGHTNESS_PATH := /sys/class/backlight/panel0-backlight/brightness
TW_MAX_BRIGHTNESS := 16120
TW_DEFAULT_BRIGHTNESS := 2000
# Enable only with the private, ABI-checked stock haptics inputs.
# This ramdisk-only recovery uses the installed stock kernel.
ifeq ($(wildcard $(DEVICE_PATH)/prebuilt/haptics-verified),)
TW_NO_HAPTICS := true
else
TW_NO_HAPTICS := false
endif
TW_INPUT_BLACKLIST := hbtp_vm
TW_USE_TOOLBOX := true
TW_USE_NEW_MINADBD := true
TW_NO_LEGACY_PROPS := true
TW_EXCLUDE_APEX := true
TW_INCLUDE_REPACKTOOLS := true
TW_USE_LEGACY_BATTERY_SERVICES := true
TW_CUSTOM_BATTERY_PATH := /sys/class/power_supply/battery
TW_INCLUDE_LPTOOLS := true
TW_INCLUDE_NTFS_3G := true
TW_INCLUDE_FB2PNG := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_LOAD_VENDOR_BOOT_MODULES := true
# Exact matching private stock touch inputs only.
MONA_RECOVERY_MODULES :=
ifneq ($(wildcard $(DEVICE_PATH)/recovery/root/lib/modules/goodix_brl_mmi.ko),)
MONA_RECOVERY_MODULES += mmi_relay.ko sensors_class.ko panel_event_notifier.ko touchscreen_mmi.ko hall_pen.ko mmi_annotate.ko mmi_info.ko goodix_brl_mmi.ko
endif
ifneq ($(wildcard $(DEVICE_PATH)/prebuilt/haptics-verified),)
# Use the stock vendor_boot module loader for the matching dependencies.
MONA_RECOVERY_MODULES += leds-qpnp-vibrator-ldo.ko qcom-hv-haptics.ko
endif
ifneq ($(strip $(MONA_RECOVERY_MODULES)),)
TW_LOAD_VENDOR_MODULES := "$(strip $(MONA_RECOVERY_MODULES))"
endif
TWRP_INCLUDE_LOGCAT := true
TARGET_USES_LOGD := true

# Encrypted data cannot hold settings; keep this path stable during SD probing.
TW_SETTINGS_STORAGE_PATH := /external_sd
