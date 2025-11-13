#!/bin/bash
set -e

# Get the path this script is located in
SCRIPT_DIR="$(realpath "$(dirname "$0")")"
cd "$SCRIPT_DIR" || exit 1
echo $SCRIPT_DIR

# Setup the toolchain
source toolchain/bootstrap.sh
CONFIG="j49-usb-loader"

if [[ -n "$1" ]]; then
    CONFIG="$1"
fi

(
    cd x-loader
    make ARCH=arm "CROSS_COMPILE=$TOOLCHAIN_CROSS-" -j"$(nproc)" "${CONFIG}_config"
    make ARCH=arm "CROSS_COMPILE=$TOOLCHAIN_CROSS-" -j"$(nproc)"
)