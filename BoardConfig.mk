
# Copyright (C) 2018 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

TARGET_KERNEL_VERSION := 5.15

# Include the common OEM chipset BoardConfig.
include device/oneplus/sm7250-common/BoardConfigCommon.mk

DEVICE_PATH := device/oneplus/avicii

# Display
TARGET_SCREEN_DENSITY := 440

# HIDL
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/manifest.xml

# Kernel
KERNEL_PREBUILT_PATH ?= device/oneplus/avicii-kernel/5.15
TARGET_PREBUILT_KERNEL := $(KERNEL_PREBUILT_PATH)/Image
TARGET_PREBUILT_KERNEL_HEADERS := $(KERNEL_PREBUILT_PATH)/kernel-uapi-headers.tar.gz
BOARD_PREBUILT_DTBIMAGE_DIR := $(KERNEL_PREBUILT_PATH)/dtb
BOARD_PREBUILT_DTBOIMAGE := $(KERNEL_PREBUILT_PATH)/dtbo.img

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Partitions
BOARD_ONEPLUS_DYNAMIC_PARTITIONS_SIZE := 7511998464
BOARD_SUPER_PARTITION_SIZE := 15032385536

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/init/fstab.qcom
TARGET_RECOVERY_UI_MARGIN_HEIGHT := 103

# Security
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
VENDOR_SECURITY_PATCH := 2023-12-05

# Include the proprietary files BoardConfig.
include vendor/oneplus/avicii/BoardConfigVendor.mk
