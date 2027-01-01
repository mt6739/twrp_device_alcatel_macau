#
# Copyright (C) 2020 The Android Open Source Project
# Copyright (C) 2020 The TWRP Open Source Project
# Copyright (C) 2020 SebaUbuntu's TWRP device tree generator
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

DEVICE_PATH := device/alcatel/macau

# For building with minimal manifest
ALLOW_MISSING_DEPENDENCIES := true

# Bootloader
BOARD_VENDOR := alcatel
TARGET_SOC := mt6739
TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true

# Architecture
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a53

TARGET_BOARD_PLATFORM := mt6739
TARGET_USES_64_BIT_BINDER := true
BOARD_SUPPRESS_SECURE_ERASE := true

# Filesystems and Partitions
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_FLASH_BLOCK_SIZE := 131072 # (BOARD_KERNEL_PAGESIZE * 64)

BOARD_RECOVERYIMAGE_PARTITION_SIZE := 25165824

TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab

# All android go devices use f2fs userdata
TARGET_USERIMAGES_USE_F2FS := true
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs

# Dynamic Partitions
BOARD_SUPER_PARTITION_SIZE := 2919235584
BOARD_SUPER_PARTITION_GROUPS := main
BOARD_MAIN_SIZE := 2917138432
BOARD_MAIN_PARTITION_LIST := odm vendor product system
BOARD_USES_METADATA_PARTITION := true

# System as root
BOARD_ROOT_EXTRA_FOLDERS := cache oem
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor
AB_OTA_UPDATER := false

# Kernel
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/zImage
BOARD_PREBUILT_DTBIMAGE := $(DEVICE_PATH)/prebuilt/dtb.img
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilt/dtbo.img
BOARD_INCLUDE_RECOVERY_DTBO := true

#TARGET_KERNEL_ARCH := arm
#TARGET_KERNEL_HEADER_ARCH := arm
#TARGET_KERNEL_CLANG_COMPILE := true
#TARGET_KERNEL_SOURCE := kernel/alcatel/macau
#TARGET_KERNEL_CONFIG := macau_defconfig
#TARGET_KERNEL_CLANG_VERSION := r383902
#TARGET_KERNEL_CLANG_PATH := $(abspath .)/prebuilts/clang/host/$(HOST_PREBUILT_TAG)/clang-$(TARGET_KERNEL_CLANG_VERSION)
#BOARD_KERNEL_IMAGE_NAME := zImage
#TARGET_KERNEL_OPTIONAL_LD := true
#TARGET_KERNEL_ADDITIONAL_FLAGS := LLVM_IAS=0
#TARGET_KERNEL_CROSS_COMPILE_PREFIX := $(abspath .)/prebuilts/gcc/linux-x86/arm/arm-linux-androideabi-4.9/bin/arm-linux-androideabi-

#TODO
TARGET_BOOTLOADER_BOARD_NAME := mt6739
BOARD_KERNEL_CMDLINE := bootopt=64S3,32S1,32S1 androidboot.tct.platform=MTK androidboot.selinux=permissive JRD_VERSION_MARK_BRB4E0E0CT00
BOARD_BOOTIMG_HEADER_VERSION := 2
BOARD_KERNEL_BASE := 0x40000000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x05000000
BOARD_KERNEL_TAGS_OFFSET := 0x04000000
BOARD_KERNEL_SECOND_OFFSET := 0xc0000000
BOARD_DTB_OFFSET := 0x04000000

BOARD_MKBOOTIMG_ARGS := \
	--kernel_offset $(BOARD_KERNEL_OFFSET) \
	--ramdisk_offset $(BOARD_RAMDISK_OFFSET) \
	--tags_offset $(BOARD_KERNEL_TAGS_OFFSET) \
	--second_offset $(BOARD_KERNEL_SECOND_OFFSET) \
	--header_version $(BOARD_BOOTIMG_HEADER_VERSION) \
	--board $(TARGET_BOOTLOADER_BOARD_NAME) \
	--dtb $(BOARD_PREBUILT_DTBIMAGE) \
	--dtb_offset $(BOARD_DTB_OFFSET)

#TW_USE_TOOLBOX := true
#LZMA_RAMDISK_TARGETS := boot,recovery,dtbo

# Android Verified Boot
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3
BOARD_AVB_RECOVERY_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_RECOVERY_ALGORITHM := SHA256_RSA4096
BOARD_AVB_RECOVERY_ROLLBACK_INDEX := 1
BOARD_AVB_RECOVERY_ROLLBACK_INDEX_LOCATION := 1

# Prevent anti rollback Crypto
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := 2099-12-31
PLATFORM_VERSION := 16.1.0
# Crypto/FBE decryption is disabled to fit the 24 MiB recovery partition.
# TW_INCLUDE_CRYPTO must be *empty* (not "false"): recovery/Android.mk tests
# `ifneq ($(TW_INCLUDE_CRYPTO),)` and would still pull in keystore2 & friends.
TW_INCLUDE_CRYPTO :=
TW_INCLUDE_CRYPTO_FBE :=
TW_INCLUDE_FBE_METADATA_DECRYPT := false
TW_USE_FSCRYPT_POLICY := 1

BOARD_USES_MTK_HARDWARE := true
BOARD_HAS_MTK_HARDWARE := true

# TWRP Configuration
BOARD_HAS_NO_SELECT_BUTTON := true
RECOVERY_SDCARD_ON_DATA := true
TARGET_RECOVERY_PIXEL_FORMAT := "RGBA_8888"
TARGET_USES_MKE2FS := true
TWRP_INCLUDE_LOGCAT := true
TARGET_USES_LOGD := true
TW_EXCLUDE_DEFAULT_USB_INIT := true

TW_THEME := portrait_hdpi
TW_DEFAULT_LANGUAGE := en
TW_NO_HAPTICS := true
# Hide dangerous calibration/NV partitions from the Mount and Wipe GUI lists.
# They stay mountable and backup-able (see recovery.fstab "backup" flags).
TW_HIDE_PARTITIONS := /mnt/vendor/protect_f;/mnt/vendor/protect_s;/mnt/vendor/nvdata;/mnt/vendor/nvcfg;/mnt/vendor/persist;/mnt/oempersist
# Don't list absent /autoN removable-storage placeholders in Mount/Wipe menus.
# When an SD card / OTG device is actually present, its entry still shows up.
TW_SKIP_ABSENT_AUTO_STORAGE := true
TW_SCREEN_BLANK_ON_BOOT := false
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 150
TW_EXCLUDE_TWRPAPP := true
TW_EXCLUDE_SUPERSU := true
TW_HAS_DOWNLOAD_MODE := false
TW_NO_LEGACY_PROPS := true
TW_INPUT_BLACKLIST := "hbtp_vm"
#TW_NO_REBOOT_BOOTLOADER := true
TW_USE_NEW_MINADBD := true
#TW_NO_BIND_SYSTEM := true
TW_INCLUDE_FUSE_EXFAT := false
TW_INCLUDE_FUSE_NTFS := false

# Strip non-essential extras to fit the 24 MiB recovery partition.
# ADB (adbd/minadbd) and the English TWRP UI stay enabled.
TW_INCLUDE_NTFS_3G := false
# Leave TW_EXCLUDE_ENCRYPTED_BACKUPS empty: recovery/Android.mk uses
# `ifneq ($(TW_EXCLUDE_ENCRYPTED_BACKUPS),)` to *add* libopenaes.
TW_EXCLUDE_ENCRYPTED_BACKUPS :=
TW_EXCLUDE_BASH := true
TW_EXCLUDE_NANO := true
TW_EXCLUDE_ZIP := true
TW_EXCLUDE_TZDATA := true
TW_EXCLUDE_MTP := true
TW_EXCLUDE_LPTOOLS := true
TW_EXCLUDE_LPDUMP := true
