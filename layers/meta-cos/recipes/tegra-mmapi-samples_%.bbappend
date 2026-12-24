do_install:append() {
    install -d ${D}${datadir}/tegra-mmapi/samples/common/classes
    cp -R --preserve=mode,timestamps ${S}/include ${D}${datadir}/tegra-mmapi/
    (
        cd ${S}/samples/common/classes
        find . -type f \( -name '*.cpp' -o -name '*.c' -o -name '*.h' -o -name '*.hpp' \) \
            -exec cp --preserve=mode,timestamps --parents -t ${D}${datadir}/tegra-mmapi/samples/common/classes/ {} +
    )
}

FILES:${PN}-dev += "${datadir}/tegra-mmapi"
