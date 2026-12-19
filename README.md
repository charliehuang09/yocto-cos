# tegra-demo-distro

Reference/demo distribution for NVIDIA Jetson platforms
using Yocto Project tools and the [meta-tegra](https://github.com/OE4T/meta-tegra) BSP layer.

![Build status](https://builder.madison.systems/badges/tegrademo-master.svg)

Metadata layers are brought in as git submodules:

| Layer Repo            | Branch         | Description                                         |
| --------------------- | ---------------|---------------------------------------------------- |
| bitbake               | master         | bitbake tool                                        |
| openembedded-core     | master         | OE-Core                                             |
| meta-tegra            | master         | L4T BSP layer - L4T R39.2.0/JetPack 7.2             |
| meta-tegra-community  | master         | OE4T layer with additions from the community        |
| meta-openembedded     | master         | OpenEmbedded layers                                 |
| meta-virtualization   | master         | Virtualization layer for docker support             |

## Prerequisites

See the [Yocto Project Quick Build](https://docs.yoctoproject.org/brief-yoctoprojectqs/index.html)
documentation for information on setting up your build host.

See the [Flashing Basics](https://oe4t.github.io/master/Flashing.html) page for information on
packages needed for flashing.

## Setting up

1. Clone this repository:

        $ git clone https://github.com/OE4T/tegra-demo-distro.git

2. Switch to the appropriate branch, using [this page](https://oe4t.github.io/master/Which-branch-should-I-use.html)
   for guidance.

3. Initialize the git submodules:

        $ cd tegra-demo-distro
        $ git submodule update --init

4. Source the `setup-env` script to create a build directory,
   specifying the MACHINE you want to configure as the default
   for your builds. For example, to set up a build directory
   called `build` that is set up for the Jetson Orin Nano
   developer kit (with NVMe drive) and the default `tegrademo` distro:

        $ . ./setup-env --machine jetson-orin-nano-devkit-nvme

   You can get a complete list of available options, MACHINE
   names, and DISTRO names with

        $ . ./setup-env --help

5. Optional: Install pre-commit hook for commit autosigning using

        $ ./scripts-setup/setup-git-hooks

## Distributions

Use the `--distro` option with `setup-env` to specify a distribution for your build,
or customize the DISTRO setting in your `$BUILDDIR/conf/local.conf` to reference one
of the supported distributions.

Currently supported distributions are listed below:


| Distribution name | Description                                                   |
| ----------------- | ------------------------------------------------------------- |
| tegrademo         | Default distro used to demonstrate/test meta-tegra features   |

## Images

The `tegrademo` distro includes the following image recipes, which
are dervied from the `core-image-XXX` recipes in OE-Core but configured
for Jetson platforms. They include some additional test tools and
demo applications.

| Recipe name       | Description                                                   |
| ----------------- | ------------------------------------------------------------- |
| demo-image-base   | Basic image with no graphics                                  |
| demo-image-egl    | Base with DRM/EGL graphics, no window manager                 |
| demo-image-sato   | X11 image with Sato UI                                        |
| demo-image-weston | Wayland with Weston compositor                                |
| demo-image-full   | Sato image plus nvidia-docker, openCV, multimedia API samples |

### COS root partition size

With `meta-cos` enabled, `p3768-0000-p3767-0001` uses a single
750 GB root partition (750,000,000,000 bytes, about 698.5 GiB).
A/B rootfs redundancy is disabled for this machine. The external flash
layout is sized for a 1 TB NVMe drive (1,000,000,000,000 bytes).
These settings are in `layers/meta-cos/conf/layer.conf`.
The `tegra-storage-layout` append prevents APP from expanding to fill the
drive, leaving the remaining space unallocated after the boot partitions.

Rebuild and reflash the image for the new layout to take effect:

```sh
. ./setup-env --machine p3768-0000-p3767-0001
bitbake demo-image-full
```

### Flash the COS image

The flash archive is under `build/tmp/deploy/images/p3768-0000-p3767-0001/`.
Use `demo-image-full-p3768-0000-p3767-0001.rootfs.tegraflash-tar.zst`,
the symlink to the latest build. The current archive has timestamp
`20261130052258` in its filename.

From the repository root, use `tar` and `zstd` to unpack the archive into
a new directory:

```sh
mkdir extracted
tar -I zstd -xvf build/tmp/deploy/images/p3768-0000-p3767-0001/demo-image-full-p3768-0000-p3767-0001.rootfs.tegraflash-tar.zst -C extracted
```

Back up device data before flashing. The default flash updates the QSPI
boot firmware and replaces the partition layout and root filesystem on
the NVMe drive. Put the Jetson in Force Recovery Mode, connect its USB
device port to the Linux host, and verify that `lsusb -d 0955:` lists it.
Then run the script from the extracted directory:

```sh
cd extracted
./initrd-flash
```

After the Jetson boots, use `lsblk -b` to check the partition size and
`df -h /` to check usable filesystem capacity.

### Install and use the COS SDK

The x86-64 Linux SDK installer lives in `build/tmp/deploy/sdk/`. It
provides an AArch64 cross-compiler and target sysroot for `demo-image-full`.
From the repository root, install it into a directory you own:

```sh
./build/tmp/deploy/sdk/tegrademo-glibc-x86_64-demo-image-full-aarch64-p3768-0000-p3767-0001-toolchain-6.2+snapshot.sh -d "$HOME/yocto-sdk/cos"
```

Source the environment script in each shell you use for cross-compiling.
For example, to compile your own `hello.c` on the host:

```sh
. "$HOME/yocto-sdk/cos/environment-setup-aarch64-oe4t-linux"
$CC $CFLAGS hello.c $LDFLAGS -o hello
```

Copy the resulting `hello` executable to the Jetson and run it there.
To regenerate the installer, run `bitbake demo-image-full -c populate_sdk`
from the configured Yocto build shell.

### Build COS in Docker using the official SDK

The [sysroot-builder](https://github.com/yasen5/yocto-sysroot-builder) submodule provides an ARM64
Docker build environment for COS using the installed target sysroot from the
matching Yocto SDK. Initialize the submodule with:

```sh
git submodule update --init sysroot-builder
```

Follow its README to import the SDK, build the Docker image, build and test
COS, and deploy to an Orin running the matching image.

### Update image demo

A [swupdate](https://sbabic.github.io/swupdate/) demo image is also available which supports
A/B rootfs updates to any of the supported images.  For details refer to
[layers/meta-tegrademo/dynamic-layers/meta-swupdate/README.md](layers/meta-tegrademo/dynamic-layers/meta-swupdate/README.md).

# Contributing

Please see the [contributing guide in our documentation](https://oe4t.github.io/master/CONTRIBUTING.html).
