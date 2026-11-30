#!/bin/sh
set -eu
ROOT="$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)"
"$ROOT/scripts/verify-hardware.sh"
"$ROOT/scripts/verify-config.sh"
"$ROOT/scripts/prepare.sh"
cd "$ROOT/openwrt"
make -j"$(nproc)" download
make -j"$(nproc)" V=s
mkdir -p "$ROOT/bin"
cp -a bin/targets "$ROOT/bin/"
find "$ROOT/bin/targets" -type f -name '*.bin' -exec sha256sum {} \; > "$ROOT/bin/SHA256SUMS"