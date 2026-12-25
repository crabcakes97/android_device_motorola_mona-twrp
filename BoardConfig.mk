# Copyright (C) 2025 The Android Open Source Project
# Copyright (C) 2025 SebaUbuntu's TWRP device tree generator
# Based on SavedByLight/sammyz Mona device configuration; Boost QA adaptation.
# SPDX-License-Identifier: Apache-2.0
DEVICE_PATH := device/motorola/mona

TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic
TARGET_NO_BOOTLOADER := true
TARGET_BOARD_PLATFORM := parrot
TARGET_BOOTLOADER_BOARD_NAME := mona
TARGET_SCREEN_DENSITY := 450

# Verified Boost Android 16 W1VAS36.62-22-26-1 stock layout.
TARGET_NO_KERNEL := true
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := true
BOARD_BOOTIMG_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS += --header_version 4
BOARD_RECOVERY_MKBOOTIMG_ARGS := --header_version 4
BOARD_RAMDISK_USE_LZ4 := true
BOARD_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 134217728
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_FLASH_BLOCK_SIZE := 262144
TARGET_COPY_OUT_VENDOR := vendor
BOARD_SUPER_PARTITION_SIZE := 10317987840
BOARD_SUPER_PARTITION_GROUPS := mot_dp_group
BOARD_MOT_DP_GROUP_SIZE := 10313793536
BOARD_MOT_DP_GROUP_PARTITION_LIST := system system_ext product vendor vendor_dlkm system_dlkm
BOARD_AVB_ENABLE := true

TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TARGET_RECOVERY_DEVICE_DIRS := $(DEVICE_PATH)
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_HAS_NO_SELECT_BUTTON := true

TW_THEME := portrait_hdpi
TW_EXTRA_LANGUAGES := true
TW_DEVICE_VERSION := mona-boost-qa
TW_BRIGHTNESS_PATH := /sys/class/backlight/panel0-backlight/brightness
TW_DEFAULT_BRIGHTNESS := 2000
TW_INPUT_BLACKLIST := hbtp_vm
TW_USE_TOOLBOX := true
TW_USE_NEW_MINADBD := true
TW_LOAD_VENDOR_BOOT_MODULES := true
TW_INCLUDE_CRYPTO := false
TW_INCLUDE_CRYPTO_FBE := false
# Matching touch modules/firmware are a local build input, not tracked binaries.
# Stock data remains encrypted; no PIN/KeyMint implementation in boot-only QA.

# Local matching firmware/modules only; skip on a source-only QEMU image.
ifneq ($(wildcard $(DEVICE_PATH)/recovery/root/lib/modules/goodix_brl_mmi.ko),)
TW_LOAD_VENDOR_MODULES := "mmi_relay.ko sensors_class.ko panel_event_notifier.ko touchscreen_mmi.ko hall_pen.ko mmi_annotate.ko mmi_info.ko goodix_brl_mmi.ko"
endif
