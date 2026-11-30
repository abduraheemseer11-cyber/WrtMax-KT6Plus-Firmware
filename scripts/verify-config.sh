#!/bin/sh
set -eu
ROOT="$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)"
[ -f "$ROOT/config/.config" ] || { echo 'Missing config/.config' >&2; exit 1; }
grep -q '^CONFIG_TARGET_ramips=y$' "$ROOT/config/.config" || { echo 'ramips target missing' >&2; exit 1; }
grep -q '^CONFIG_TARGET_ramips_mt7621=y$' "$ROOT/config/.config" || { echo 'mt7621 subtarget missing' >&2; exit 1; }
if grep -q '^CONFIG_TARGET_DEVICE.*=y$' "$ROOT/config/.config"; then
  echo 'A device profile is selected; verify it against physical board before flashing.'
else
  echo 'No device profile selected: safe non-flashable configuration template.'
fi