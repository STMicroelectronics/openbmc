SUMMARY = "STM32MP flashlayout TSV files"
DESCRIPTION = "Deploys the TSV files of meta-st/files/flashlayouts for STM32CubeProgrammer"
SECTION = "bootloaders"
LICENSE = "BSD-3-Clause"
LIC_FILES_CHKSUM = "file://${COREBASE}/meta/files/common-licenses/BSD-3-Clause;md5=550794465ba0ec5312d6919e203a55f9"

PV = "1.0"

PACKAGE_ARCH = "${MACHINE_ARCH}"
COMPATIBLE_MACHINE = "(stm32mpcommon)"

FILESEXTRAPATHS:prepend := "${THISDIR}/../../files:"
SRC_URI = "file://flashlayouts"
S = "${UNPACKDIR}/flashlayouts"

inherit deploy

do_configure[noexec] = "1"
do_compile[noexec] = "1"
do_install[noexec] = "1"

do_deploy[sstate-outputdirs] = "${DEPLOY_DIR_IMAGE}/flashlayouts"
do_deploy() {
    install -d "${DEPLOYDIR}"
    install -m 0644 ${S}/*.tsv "${DEPLOYDIR}"
}

addtask deploy before do_build after do_compile

ALLOW_EMPTY:${PN} = "1"
