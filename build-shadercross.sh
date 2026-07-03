#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SRC="$ROOT/SDL_shadercross"
BUILD="$SRC/build"
PREFIX="$ROOT"

cmake -S "$SRC" -B "$BUILD" \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_PREFIX_PATH="/opt/homebrew;/opt/homebrew/opt/spirv-cross" \
  -DSDLSHADERCROSS_DXC=OFF \
  -DSDLSHADERCROSS_SPIRVCROSS_SHARED=OFF \
  -DSDLSHADERCROSS_STATIC=ON \
  -DSDLSHADERCROSS_SHARED=OFF \
  -DSDLSHADERCROSS_CLI=ON \
  -DSDLSHADERCROSS_INSTALL=OFF

cmake --build "$BUILD" --config Release -j"$(sysctl -n hw.ncpu)"

mkdir -p "$PREFIX/bin"
cp "$BUILD/shadercross" "$PREFIX/bin/shadercross"
echo "Installed: $PREFIX/bin/shadercross"
