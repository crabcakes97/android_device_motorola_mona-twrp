#
# Copyright (C) 2025 The Android Open Source Project
# Copyright (C) 2025 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/twrp_mona.mk

COMMON_LUNCH_CHOICES := \
    twrp_mona-bp2a-eng \
    twrp_mona-bp2a-userdebug \
    twrp_mona-bp2a-user
# Android 16 product-release-variant lunch format.
