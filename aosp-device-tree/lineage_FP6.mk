#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from FP6 device
$(call inherit-product, device/fairphone/FP6/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_DEVICE := FP6
PRODUCT_NAME := lineage_FP6
PRODUCT_BRAND := Fairphone
PRODUCT_MODEL := Fairphone 6
PRODUCT_MANUFACTURER := fairphone

PRODUCT_GMS_CLIENTID_BASE := android-fairphone

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi_64-user 17 FP6.SREL.17.48.0 XS16 release-keys" \
    BuildFingerprint=Fairphone/FP6/FP6:17/FP6.SREL.17.48.0/XS16:user/release-keys
