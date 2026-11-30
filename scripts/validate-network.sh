#!/bin/sh
set -eu
# Check the intended AP-only policy without guessing the physical switch topology.
if grep -Eq "config interface ['\"](wan|wan6)['\"]" "$(dirname "$0")/../files/etc/config/network"; then
  echo 'WAN interface found; this project expects LAN-only mode.' >&2; exit 1
fi
