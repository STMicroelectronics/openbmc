# fw_printenv/fw_setenv provider for STM32MP2, replaces the u-boot-fw-utils-stm32mp recipe
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://fw_env_nor.config file://fw_env_mmc.config"

# NOR by default, eMMC under the phosphor-mmc distro feature.
ENV_CONFIG_FILE = "fw_env_nor.config"
ENV_CONFIG_FILE:df-phosphor-mmc = "fw_env_mmc.config"

# meta-phosphor RDEPENDS on the PREFERRED_PROVIDER recipe name, which only owns the library package
RDEPENDS:${PN} += "${PN}-bin"

do_install:append:class-target() {
    install -d ${D}${sysconfdir}
    install -m 0644 ${UNPACKDIR}/${ENV_CONFIG_FILE} ${D}${sysconfdir}/fw_env.config

    # Phosphor scripts call /sbin/fw_printenv and /sbin/fw_setenv
    install -d ${D}${base_sbindir}
    ln -sf ${bindir}/fw_printenv ${D}${base_sbindir}/fw_printenv
    ln -sf ${bindir}/fw_setenv ${D}${base_sbindir}/fw_setenv
}

FILES:${PN}-bin += "${sysconfdir}/fw_env.config ${base_sbindir}/fw_printenv ${base_sbindir}/fw_setenv"
