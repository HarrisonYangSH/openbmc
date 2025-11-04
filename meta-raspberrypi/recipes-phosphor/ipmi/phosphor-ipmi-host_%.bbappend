FILESEXTRAPATHS:append := "${THISDIR}/${PN}:"

PACKAGECONFIG:append = " dynamic-storages-only"
DEPENDS:append = " raspi-yaml-config"

EXTRA_OEMESON = " \
                 -Dsensor-yaml-gen=${STAGING_DIR_HOST}${datadir}/raspi-yaml-config/ipmi-sensors.yaml \
                "
