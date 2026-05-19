#!/usr/bin/env bash
set -euo pipefail

OUTPUT_DIR="$1"
OPUS_REPO="$2"
OPUS_LOCAL_REPO_PATH="$3"
OPUS_VERSION_TAG="$4"

# Clone opus if not already present
if [ ! -d "$OPUS_LOCAL_REPO_PATH" ]; then
    git clone "$OPUS_REPO" "$OPUS_LOCAL_REPO_PATH"
fi

cd "$OPUS_LOCAL_REPO_PATH"
git checkout "$OPUS_VERSION_TAG"

# Build opus as a static library
sh ./autogen.sh

meson setup buildlinux \
    --default-library=static \
    --prefix "$OUTPUT_DIR" \
    --libdir "$OUTPUT_DIR/lib" \
    --buildtype release \
    --wipe

cd buildlinux
meson install
