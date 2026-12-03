#!/usr/bin/env bash
# Spindle installer. Installs to ~/.local, no sudo needed.
set -euo pipefail

REPO="${SPINDLE_REPO:-https://github.com/darrylivanov83-cmd/spindle.git}"
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
DEST="$DATA/spindle"
BIN="$HOME/.local/bin"
DESKTOP="$DATA/applications/spindle.desktop"

if [ "${1:-}" = "--uninstall" ]; then
  rm -rf "$DEST" "$BIN/spindle" "$DESKTOP"
  echo "Spindle removed."
  exit 0
fi

command -v python3 >/dev/null || { echo "Spindle needs python3. Install it with your package manager and run this again."; exit 1; }

SRC=""
if [ -n "${BASH_SOURCE[0]:-}" ]; then
  HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  [ -f "$HERE/spindle" ] && [ -f "$HERE/index.html" ] && SRC="$HERE"
fi
if [ -z "$SRC" ]; then
  command -v git >/dev/null || { echo "Spindle needs git to download itself. Install git and run this again."; exit 1; }
  SRC="$(mktemp -d)"
  trap 'rm -rf "$SRC"' EXIT
  git clone --depth 1 --quiet "$REPO" "$SRC"
fi

mkdir -p "$DEST" "$BIN" "$(dirname "$DESKTOP")"
install -m 755 "$SRC/spindle" "$DEST/spindle"
install -m 644 "$SRC/index.html" "$DEST/index.html"
install -m 644 "$SRC/icon.svg" "$DEST/icon.svg"
ln -sf "$DEST/spindle" "$BIN/spindle"

cat > "$DESKTOP" <<DESK
[Desktop Entry]
Type=Application
Name=Spindle
Comment=Drag-and-drop MP3 player
Exec=$DEST/spindle
Icon=$DEST/icon.svg
Terminal=false
Categories=AudioVideo;Audio;Player;
DESK

echo "Spindle installed. Run it with:  spindle"
case ":$PATH:" in *":$BIN:"*) ;; *) echo "Note: add $BIN to your PATH (e.g. echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.bashrc)";; esac
