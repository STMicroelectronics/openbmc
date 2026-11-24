SUMMARY = "Phosphor LED Group Management for STM32MP257F-EV1"
PR = "r1"
LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://${COREBASE}/meta/files/common-licenses/Apache-2.0;md5=89aea4e17d99a7cacdbeed46a0096b10"

inherit native

PROVIDES += "virtual/phosphor-led-manager-config-native"

SRC_URI += "file://led-group-config.json"
S = "${UNPACKDIR}"


# Provides the led-group-config.json installed by phosphor-led-manager (see its bbappend)
do_install() {
    SRC=${S}
    DEST=${D}${datadir}/phosphor-led-manager
    install -D -m 0644 ${SRC}/led-group-config.json ${DEST}/led-group-config.json
}
