#!/bin/bash
# Build mainline Linux 6.12+ for Samsung Galaxy S20 4G (x1slte, Exynos 990)
# Run on Linux host with aarch64 cross toolchain.
# Requires: git, make, bc, bison, flex, openssl-dev, dtc, aarch64-linux-gnu-gcc

set -euo pipefail

KERNEL_REPO="https://github.com/exynos990-mainline/linux.git"
KERNEL_DIR="linux990"
PORT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CROSS_COMPILE="${CROSS_COMPILE:-aarch64-linux-gnu-}"
JOBS="${JOBS:-4}"

echo "==> Cloning kernel base (exynos990-mainline)..."
if [ ! -d "$KERNEL_DIR" ]; then
    git clone --depth=1 "$KERNEL_REPO" "$KERNEL_DIR"
else
    echo "   $KERNEL_DIR already exists, skipping clone."
fi

cd "$KERNEL_DIR"

echo "==> Applying port patches (if any)..."
PATCH_DIR="$PORT_DIR/kernel/patches"
if [ -d "$PATCH_DIR" ]; then
    for patch in "$PATCH_DIR"/*.patch; do
        [ -f "$patch" ] || continue
        echo "   applying $patch"
        patch -p1 --forward < "$patch" || true
    done
fi

echo "==> Copying device tree..."
cp "$PORT_DIR/dts/exynos990-x1slte.dts" arch/arm64/boot/dts/exynos/
# exynos990-x1s-common.dtsi should already exist in upstream >= 6.14

echo "==> Copying kernel config fragment..."
cat "$PORT_DIR/config/linux990-x1slte.config" >> .config 2>/dev/null || true
make ARCH=arm64 olddefconfig

echo "==> Building kernel..."
make ARCH=arm64 CROSS_COMPILE="$CROSS_COMPILE" \
     KBUILD_BUILD_VERSION="1-postmarketOS" \
     Image dtbs modules -j"$JOBS"

echo ""
echo "==> Build complete."
echo "   Image:     arch/arm64/boot/Image"
echo "   Image.gz:  arch/arm64/boot/Image.gz"
echo "   DTB:       arch/arm64/boot/dts/exynos/exynos990-x1slte.dtb"
