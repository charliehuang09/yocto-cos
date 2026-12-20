SUMMARY = "allwpilib"
# WPILib and the bundled components enabled below (GUI and wpical are disabled).
LICENSE = "Apache-2.0 AND BSD-2-Clause AND BSD-3-Clause AND MIT AND MPL-2.0 AND NCSA AND Zlib AND Apache-2.0 WITH LLVM-exception"
LIC_FILES_CHKSUM = " \
    file://LICENSE.md;md5=c97a7ef0562fe3f2a810e9696d353b3e \
    file://ThirdPartyNotices.txt;md5=85cfbe0987e841c62e69c14b73e1f996 \
"

SRC_URI = "git://github.com/wpilibsuite/allwpilib.git;protocol=https;branch=main \
           file://0001-remove-checks-for-atomic.patch \
           "

SRCREV = "4817543253e343afcf2b630537e995d74d21db62"

DEPENDS += "opencv"
DEPENDS += "ninja-native"
DEPENDS += "patchelf-native"
DEPENDS += "protobuf protobuf-native"

inherit cmake pkgconfig cuda

EXTRA_OECMAKE = ""
EXTRA_OECMAKE:append = " -DBUILD_SHARED_LIBS=ON"
EXTRA_OECMAKE:append = " -DWPILIB_WITH_CSCORE=ON"
EXTRA_OECMAKE:append = " -DWPILIB_WITH_EXAMPLES=OFF"
EXTRA_OECMAKE:append = " -DWPILIB_WITH_GUI=OFF"
EXTRA_OECMAKE:append = " -DWPILIB_WITH_NTCORE=ON"
EXTRA_OECMAKE:append = " -DWPILIB_WITH_SIMULATION_MODULES=OFF"
EXTRA_OECMAKE:append = " -DWPILIB_WITH_TESTS=OFF"
EXTRA_OECMAKE:append = " -DWPILIB_WITH_WPILIB=ON"
EXTRA_OECMAKE:append = " -DWPILIB_WITH_WPIMATH=ON"
EXTRA_OECMAKE:append = " -DWPILIB_NO_WERROR=ON"
EXTRA_OECMAKE:append = " -DWPILIB_WITH_BENCHMARK=OFF"
EXTRA_OECMAKE:append = " -DWPILIB_WITH_EXECUTABLES=OFF"

do_install:append() {
    install -d ${D}${docdir}/${PN}
    install -m 0644 ${S}/LICENSE.md ${S}/ThirdPartyNotices.txt ${D}${docdir}/${PN}/
}

FILES:${PN} += " ${libdir}/*.so"
FILES:${PN} += " /usr/share/**"
FILES:${PN} += " /usr/include/**"
FILES:${PN}-dev = " "

INSANE_SKIP:${PN} += "useless-rpaths"
