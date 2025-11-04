FILESEXTRAPATHS:append := ":${THISDIR}/${PN}"
SRC_URI:append = " file://raspi-motherboard.json"

do_install:append() {
    rm -rf ${D}${datadir}/entity-manager/configurations/*.json
    install -d ${D}${datadir}/entity-manager/configurations
    install -m 0444 ${UNPACKDIR}/raspi-motherboard.json ${D}${datadir}/entity-manager/configurations
}