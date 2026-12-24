do_install:append() {
    install -d ${D}${datadir}/tegra-nvjpeg
    cp -R --preserve=mode,timestamps ${S}/nv_headers ${D}${datadir}/tegra-nvjpeg/
}

FILES:${PN}-dev += "${datadir}/tegra-nvjpeg"
