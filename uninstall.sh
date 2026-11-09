#!/usr/bin/env bash
# ==============================================================================
#  ANTIGRAVITY IDE UPDATER — UNINSTALLER
#  Removes the updater script, icons, and desktop shortcuts (leaves Antigravity
#  IDE itself untouched).
# ==============================================================================

set -euo pipefail

DESKTOP_DIR="$HOME/Desktop"
if command -v xdg-user-dir >/dev/null 2>&1; then
    DETECTED_DESKTOP="$(xdg-user-dir DESKTOP 2>/dev/null || true)"
    [[ -n "$DETECTED_DESKTOP" ]] && DESKTOP_DIR="$DETECTED_DESKTOP"
fi

rm -f "$HOME/.local/bin/antigravity-updater" \
      "$HOME/.local/bin/antigravity-updater.sh" \
      "$HOME/.local/share/icons/antigravity-updater.png" \
      "$HOME/.local/share/icons/hicolor/256x256/apps/antigravity-updater.png" \
      "$HOME/.local/share/icons/hicolor/scalable/apps/antigravity-updater.svg" \
      "$HOME/.local/share/applications/antigravity-updater.desktop" \
      "$DESKTOP_DIR/Antigravity-Updater.desktop"

echo "✔ Antigravity IDE Updater has been uninstalled."

