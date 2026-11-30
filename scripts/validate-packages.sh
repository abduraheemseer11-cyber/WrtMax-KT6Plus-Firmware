#!/bin/sh
set -eu
ROOT="$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)"
find "$ROOT/package" -mindepth 2 -name Makefile -type f -print | while IFS= read -r f; do
  # shellcheck disable=SC2016
  grep -q '^include $(TOPDIR)/rules.mk' "$f" || { echo "Invalid package Makefile: $f" >&2; exit 1; }
  # shellcheck disable=SC2016
  grep -q '^include $(INCLUDE_DIR)/package.mk' "$f" || { echo "Missing package.mk: $f" >&2; exit 1; }
done