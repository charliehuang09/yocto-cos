SUMMARY = "small-gicp"

LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://LICENSE;md5=de70a9a60b5675c6d22124ec47f54ab3"

SRC_URI = "git://github.com/koide3/small_gicp.git;protocol=https;branch=master"

SRCREV = "fa0cfc983417c044b6036f71dfa448038bb9c820"

DEPENDS += "libeigen"
DEPENDS += "ninja-native"

SOLIBS = ".so"
FILES_SOLIBSDEV = ""

inherit cmake pkgconfig
