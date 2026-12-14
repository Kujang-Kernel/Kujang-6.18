#!/bin/sh
# Bootstrap source trees for the Kujang 6.18 project.
# Run manually on the build machine; this repo intentionally does not vendor large trees.
set -eu

KERNEL_BRANCH="${KERNEL_BRANCH:-android17-6.18-2026-12}"

if [ ! -d kernel ]; then
  git clone --depth 1 -b "$KERNEL_BRANCH" \
    https://android.googlesource.com/kernel/common kernel
fi

if [ ! -d u-boot ]; then
  git clone --depth 1 https://github.com/u-boot/u-boot.git u-boot
fi

cat <<EOF
Sources ready:
  kernel/   -> android.googlesource.com/kernel/common @ $KERNEL_BRANCH
  u-boot/   -> u-boot/u-boot (SM6150 board port still required)

Next milestone: prove a kernel entry and an early framebuffer.
See docs/ROADMAP.md.
EOF
