SUMMARY = "YAML configuration for Raspberry Pi1"
PR = "r1"
LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://${COREBASE}/meta/files/common-licenses/Apache-2.0;md5=89aea4e17d99a7cacdbeed46a0096b10"
inherit allarch

SRC_URI = " \
           file://raspi-ipmi-sensors.yaml \
          "

S = "${WORKDIR}/sources"
UNPACKDIR = "${S}"

do_install() {
    install -m 0644 -D raspi-ipmi-sensors.yaml \
        ${D}${datadir}/${BPN}/ipmi-sensors.yaml
}

FILES:${PN}-dev = " \
                   ${datadir}/${BPN}/ipmi-sensors.yaml \
                  "

ALLOW_EMPTY:${PN} = "1"
