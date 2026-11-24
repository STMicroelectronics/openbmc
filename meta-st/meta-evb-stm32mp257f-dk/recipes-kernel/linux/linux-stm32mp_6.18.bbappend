FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI += " \
    file://${LINUX_VERSION}/${LINUX_VERSION}${LINUX_SUBVERSION}/0001-arm64-dts-st-add-default-LED-configuration-for-OBMC-.patch \
    file://${LINUX_VERSION}/${LINUX_VERSION}${LINUX_SUBVERSION}/0002-Force-USB-PD-mode-to-peripheral-DK.patch \
    file://${LINUX_VERSION}/${LINUX_VERSION}${LINUX_SUBVERSION}/0003-Alias-added-to-set-mmc0-to-eMMC-DK.patch \
    "
