FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI += " file://raspi-led-group-config.json"

do_install:append() {
	install -m 0644 ${UNPACKDIR}/raspi-led-group-config.json ${D}${datadir}/phosphor-led-manager/led-group-config.json
}