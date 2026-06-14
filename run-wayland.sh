#!/usr/bin/env bash
# Launch Exiled Exchange 2 in native-Wayland mode: a normal transparent
# always-on-top window for the price-check overlay (no electron-overlay-window).
# Triggered per-item by ~/.config/hypr/scripts/poe2-pricecheck.sh (Super+D).
# Requires a prior ./build-wayland.sh and the ydotool.service running.
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO/main"
exec env POE_WAYLAND_MODE=1 ./node_modules/.bin/electron . \
  >>"${XDG_RUNTIME_DIR:-/tmp}/exiled-exchange-2.log" 2>&1
