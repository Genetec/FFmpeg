#!/usr/bin/env bash
set -euo pipefail

FFMPEG_SRC="$1"
OUTPUT_DIR="$2"
DAV1D_OUTPUT_DIR="$3"
OPUS_OUTPUT_DIR="$4"

mkdir -p "$OUTPUT_DIR"
cd "$FFMPEG_SRC"

export PKG_CONFIG_PATH="$DAV1D_OUTPUT_DIR/lib/pkgconfig:$OPUS_OUTPUT_DIR/lib/pkgconfig"

make clean || true

./configure \
    --target-os=linux \
    --arch=x86_64 \
    --enable-shared \
    --disable-static \
    --prefix="$OUTPUT_DIR" \
    --enable-libdav1d \
    --enable-libopus \
    --extra-cflags="-fPIC"

make -j"$(nproc)" install
