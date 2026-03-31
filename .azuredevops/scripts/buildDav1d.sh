#!/usr/bin/env bash
set -euo pipefail

OUTPUT_DIR="$1"
DAV1D_REPO="$2"
DAV1D_LOCAL_REPO_PATH="$3"
DAV1D_VERSION="$4"

# Clone dav1d if not already present
if [ ! -d "$DAV1D_LOCAL_REPO_PATH" ]; then
    git clone "$DAV1D_REPO" "$DAV1D_LOCAL_REPO_PATH"
fi

cd "$DAV1D_LOCAL_REPO_PATH"
git checkout "$DAV1D_VERSION"

# Build dav1d as a static library
mkdir -p buildlinux
cd buildlinux

meson setup .. \
    --default-library=static \
    --prefix "$OUTPUT_DIR" \
    --libdir "$OUTPUT_DIR/lib" \
    --buildtype release \
    --wipe

ninja install
