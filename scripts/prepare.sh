#!/bin/sh
set -eu
ROOT="$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)"
# shellcheck source=/dev/null
. "$ROOT/config/device.env"
: "${OPENWRT_TAG:=v24.10.0}"
if [ ! -d "$ROOT/openwrt/.git" ]; then
  git clone --depth 1 --branch "$OPENWRT_TAG" https://git.openwrt.org/openwrt/openwrt.git "$ROOT/openwrt"
fi
cd "$ROOT/openwrt"
# Stage the repository's real package directories into the OpenWrt package tree.
for pkgdir in "$ROOT"/package/*; do
  [ -d "$pkgdir" ] || continue
  cp -a "$pkgdir" "$ROOT/openwrt/package/$(basename "$pkgdir")"
done
./scripts/feeds update -a
./scripts/feeds install -a
cp "$ROOT/config/.config" .config
make defconfig