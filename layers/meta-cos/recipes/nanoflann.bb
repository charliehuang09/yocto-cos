SUMMARY = "nanoflann"

LICENSE = "BSD-2-Clause"
LIC_FILES_CHKSUM = "file://COPYING;md5=644b2364bcc8b25da68aa6cb052fea81"

SRC_URI = "git://github.com/jlblancoc/nanoflann.git;protocol=https;branch=master"

SRCREV = "79c9a8ad8b80bf32add3be4529a5bda250fd276b"

DEPENDS += "libeigen"
DEPENDS += "ninja-native"

inherit cmake pkgconfig
