#
# Copyright (C) 2025 The Android Open Source Project
# Copyright (C) 2025 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/twrp_mona.mk

COMMON_LUNCH_CHOICES := \
    twrp_mona-trunk_staging-eng \
    twrp_mona-trunk_staging-userdebug \
    twrp_mona-trunk_staging-user
# TWRP 14.1 product-release-variant lunch format.
