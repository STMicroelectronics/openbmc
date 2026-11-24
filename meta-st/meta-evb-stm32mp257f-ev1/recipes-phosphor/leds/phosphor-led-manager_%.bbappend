# Upstream no longer consumes the config provider, so install its led-group-config.json here.
DEPENDS += "virtual/phosphor-led-manager-config-native"

do_install:append() {
    install -D -m 0644 ${STAGING_DATADIR_NATIVE}/${PN}/led-group-config.json ${D}${datadir}/${PN}/led-group-config.json
}
