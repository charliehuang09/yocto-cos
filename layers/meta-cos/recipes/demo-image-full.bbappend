COS_OPENCV_MODULES = " \
    aruco calib3d core cudaarithm cudafilters cudaimgproc cudawarping cudev \
    dnn features2d flann highgui imgcodecs imgproc objdetect ts video videoio ximgproc \
"

IMAGE_INSTALL:append = " ${@' '.join('libopencv-' + module for module in d.getVar('COS_OPENCV_MODULES').split())}"

TOOLCHAIN_TARGET_TASK:append = " \
    ${@' '.join('libopencv-' + module + '-dev' for module in d.getVar('COS_OPENCV_MODULES').split())} \
    opencv-dev allwpilib-dev \
    cuda-libraries-dev cuda-driver-dev cuda-driver-stubs cuda-cudart-dev \
    libglvnd-dev libjpeg-turbo-dev zlib-dev libusb1-dev \
    tensorrt-dev tensorrt-headers-dev tensorrt-plugins-prebuilt-dev \
    tegra-mmapi-dev tegra-mmapi-samples-dev gstreamer1.0-plugins-nvjpeg-dev \
    tegra-libraries-multimedia-utils-dev libnvvpi4-dev \
    coreutils-stdbuf glibc-dev libstdc++-dev libgcc-dev \
"
