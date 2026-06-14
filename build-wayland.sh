#!/usr/bin/env bash
# Build Exiled Exchange 2 for native-Wayland (POE_WAYLAND_MODE) standalone use.
# Run this after pulling/rebasing upstream. It builds the renderer + main and
# stages the renderer into main/dist so the built main server can serve it.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo ">> renderer"
cd "$REPO/renderer"
npm install
npm run make-index-files
npm run build

echo ">> main"
cd "$REPO/main"
npm install
npm run build

echo ">> staging renderer into main/dist"
cp -r "$REPO/renderer/dist/." "$REPO/main/dist/"
cp "$REPO/main/build/icons/icon.png" "$REPO/main/dist/icon.png" 2>/dev/null || true

echo "Build complete. Launch with: $REPO/run-wayland.sh"
