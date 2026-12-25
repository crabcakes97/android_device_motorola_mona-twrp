# Copyright (C) 2025 The Android Open Source Project
# Copyright (C) 2025 SebaUbuntu's TWRP device tree generator
# Based on SavedByLight/sammyz Mona device configuration; Boost QA adaptation.
# SPDX-License-Identifier: Apache-2.0
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/motorola/mona/device.mk)
PRODUCT_DEVICE := mona
PRODUCT_NAME := twrp_mona
PRODUCT_BRAND := motorola
PRODUCT_MODEL := Moto G Stylus 5G (2025)
PRODUCT_MANUFACTURER := motorola
