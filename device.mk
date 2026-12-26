# Copyright (C) 2025 The Android Open Source Project
# Copyright (C) 2025 SebaUbuntu's TWRP device tree generator
# Based on SavedByLight/sammyz Mona device configuration; Boost QA adaptation.
# SPDX-License-Identifier: Apache-2.0
LOCAL_PATH := device/motorola/mona

PRODUCT_BUILD_RECOVERY_IMAGE := true
PRODUCT_BUILD_BOOT_IMAGE := false
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)
PRODUCT_USE_DYNAMIC_PARTITIONS := true
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS := boot init_boot vendor_boot recovery dtbo vbmeta vbmeta_system system system_ext product vendor vendor_dlkm system_dlkm
PRODUCT_SHIPPING_API_LEVEL := 35
PRODUCT_SOONG_NAMESPACES += $(LOCAL_PATH)

# Native Qualcomm boot-control implementation imported from sammyz/SavedByLight.
# Preserve Android 16 shipping API and the Boost partition layout above.
PRODUCT_PACKAGES += android.hardware.boot@1.1-impl-qti.recovery bootctrl.parrot.recovery
PRODUCT_PACKAGES += mona_bootctrl_check
