#!/usr/bin/env bash
set -euo pipefail

LAUNCHER_DIR="app/src/main/cpp/ludashi-steam-launcher"

if [[ -f "app/src/main/assets/ludashisteam/bionic/steam.exe" ]]; then
    echo "Using bundled Steam launchers."
else
    echo "Building Steam launchers..."
    bash "$LAUNCHER_DIR/build.sh"
fi