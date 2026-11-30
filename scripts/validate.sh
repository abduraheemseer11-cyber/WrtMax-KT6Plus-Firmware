#!/bin/sh
set -eu
ROOT="$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)"
for f in "$ROOT"/scripts/*.sh; do sh -n "$f"; done
"$ROOT/scripts/verify-config.sh"
"$ROOT/scripts/validate-packages.sh"
"$ROOT/scripts/validate-network.sh"
python3 - <<'PYJSON' "$ROOT"
import pathlib, sys
p=pathlib.Path(sys.argv[1])
assert (p/'assets/wrtmax-logo.png').is_file()
for d in ['.github/workflows','package','files/etc/config','REPORTS']:
    assert (p/d).is_dir(), d
print('Repository structure checks passed')
PYJSON