#!/usr/bin/env bash
# ==============================================================================
#  ANTIGRAVITY IDE UPDATER — UNIVERSAL LINUX INSTALLER
#  Installs the updater CLI, custom icons, application menu entry, and
#  Desktop shortcut for the current user across any Linux distribution.
# ==============================================================================

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
ICON_DIR="$HOME/.local/share/icons"
HICOLOR_PNG_DIR="$HOME/.local/share/icons/hicolor/256x256/apps"
HICOLOR_SVG_DIR="$HOME/.local/share/icons/hicolor/scalable/apps"
APPS_DIR="$HOME/.local/share/applications"

DESKTOP_DIR="$HOME/Desktop"
if command -v xdg-user-dir >/dev/null 2>&1; then
    DETECTED_DESKTOP="$(xdg-user-dir DESKTOP 2>/dev/null || true)"
    [[ -n "$DETECTED_DESKTOP" ]] && DESKTOP_DIR="$DETECTED_DESKTOP"
fi

echo "Installing Antigravity IDE Updater..."

mkdir -p "$BIN_DIR" "$ICON_DIR" "$HICOLOR_PNG_DIR" "$HICOLOR_SVG_DIR" "$APPS_DIR"

# 1. Install executable script
install -m 0755 "$REPO_DIR/bin/antigravity-updater" "$BIN_DIR/antigravity-updater"
ln -sf "$BIN_DIR/antigravity-updater" "$BIN_DIR/antigravity-updater.sh"

# 2. Install custom icons
install -m 0644 "$REPO_DIR/assets/antigravity-updater.png" "$ICON_DIR/antigravity-updater.png"
install -m 0644 "$REPO_DIR/assets/antigravity-updater.png" "$HICOLOR_PNG_DIR/antigravity-updater.png"
install -m 0644 "$REPO_DIR/assets/antigravity-updater.svg" "$HICOLOR_SVG_DIR/antigravity-updater.svg"

# 3. Create .desktop entry (calls the script directly, which auto-spawns the user's terminal emulator)
DESKTOP_FILE_CONTENT="[Desktop Entry]
Version=1.0
Type=Application
Name=Antigravity IDE Updater
GenericName=IDE Updater
Comment=Check online version, download with color progress bars, and update Antigravity IDE without losing settings
Exec=$BIN_DIR/antigravity-updater
Icon=$ICON_DIR/antigravity-updater.png
Terminal=false
Categories=Development;IDE;
StartupNotify=true
"

printf "%s" "$DESKTOP_FILE_CONTENT" > "$APPS_DIR/antigravity-updater.desktop"
chmod +x "$APPS_DIR/antigravity-updater.desktop"

if [[ -d "$DESKTOP_DIR" ]]; then
    printf "%s" "$DESKTOP_FILE_CONTENT" > "$DESKTOP_DIR/Antigravity-Updater.desktop"
    chmod +x "$DESKTOP_DIR/Antigravity-Updater.desktop"
    if command -v gio >/dev/null 2>&1; then
        gio set "$DESKTOP_DIR/Antigravity-Updater.desktop" metadata::trusted true 2>/dev/null || true
    fi
    echo "  ✔ Desktop shortcut created at: $DESKTOP_DIR/Antigravity-Updater.desktop"
fi

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$APPS_DIR" 2>/dev/null || true
fi

echo "  ✔ CLI installed at: $BIN_DIR/antigravity-updater"
echo "  ✔ Icons installed at: $ICON_DIR/antigravity-updater.png"
echo "Done! You can now launch 'Antigravity IDE Updater' from your Desktop, app menu, or run 'antigravity-updater'."

