#!/bin/sh
set -eu
ROOT="$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)"
if [ -f "$ROOT/config/device.env" ]; then
  # shellcheck source=/dev/null
  . "$ROOT/config/device.env"
fi
if [ -z "${DEVICE_PROFILE:-}" ]; then
  echo "ERROR: DEVICE_PROFILE is unset. KT-6Plus board revision/flash map/radios are not verified." >&2
  echo "Refusing to build a flashable image for an assumed MT7621 profile." >&2
  exit 2
fi
case "$DEVICE_PROFILE" in *[!a-zA-Z0-9_./-]*|'') echo "ERROR: invalid profile syntax" >&2; exit 2;; esac
command -v git >/dev/null 2>&1 || { echo "git required" >&2; exit 2; }
if [ -d "$ROOT/openwrt" ]; then
  grep -Rqs "CONFIG_TARGET_DEVICE.*${DEVICE_PROFILE}" "$ROOT/config/.config" || {
    echo "ERROR: profile is not selected in config/.config" >&2; exit 2; }
fi
printf 'Hardware gate passed syntactically for profile %s. This is not proof of physical compatibility.\n' "$DEVICE_PROFILE"