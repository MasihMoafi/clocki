#!/usr/bin/env bash
set -euo pipefail

CLOCKI_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ELECTRON="$CLOCKI_DIR/node_modules/electron/dist/electron"
ELECTRON_INSTALLER="$CLOCKI_DIR/node_modules/electron/install.js"
MAIN="$CLOCKI_DIR/dist/main.js"
NODE_BIN="$(command -v node 2>/dev/null || echo /usr/local/node/bin/node)"

if [[ ! -x "$ELECTRON" ]]; then
  "$NODE_BIN" "$ELECTRON_INSTALLER"
fi

exec "$ELECTRON" "$MAIN" --ozone-platform=x11 "$@"
