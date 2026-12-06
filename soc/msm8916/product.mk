#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Audio
$(call soong_config_set,mainline_qcom_common_soc,primary_audio_policy_configuration_variant,msm8916)

# q6asm hands the DSP 10 ms periods; the default 20 ms stream buffer
# underruns continuously, so give it more headroom.
PRODUCT_VENDOR_PROPERTIES += \
    vendor.audio.mainline.latency_ms=80

# Firmware
PRODUCT_PACKAGES += \
    linux_firmware_qcom-msm89xx

# Firmware symlinks
PRODUCT_PACKAGES += \
    mainline_qcom-common_symlink_persist_firmware_qcom_sensors_sns.reg \
    mainline_qcom-common_symlink_persist_firmware_wlan_prima_WCNSS_qcom_wlan_nv.bin \
    mainline_qcom-common_symlink_fallback_firmware_wlan_prima_WCNSS_qcom_wlan_nv.bin

# Init
PRODUCT_PACKAGES += \
    init.mainline.qcom.msm8916.rc

# LK2ND
TARGET_LK2ND_COMPAT ?= true

# Modem
PRODUCT_PACKAGES += \
    rmtfs \
    rmtfs.rc
