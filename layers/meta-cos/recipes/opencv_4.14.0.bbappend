do_install:append:class-target() {
    # Reuse the objects from the shared ts target for the SDK archive.
    objects="${B}/modules/ts/CMakeFiles/opencv_ts.dir"
    [ -d "$objects" ] || bbfatal "OpenCV test support objects were not built"
    find "$objects" -type f -name '*.o' | LC_ALL=C sort > "${T}/opencv-ts-objects"
    [ -s "${T}/opencv-ts-objects" ] || bbfatal "No OpenCV test support objects found"
    ${AR} rcsD "${D}${libdir}/libopencv_ts.a" @"${T}/opencv-ts-objects"
}
