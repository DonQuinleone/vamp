#!/usr/bin/env bash
# Install the built binary, desktop file and icons under PREFIX (default ~/.local).
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
prefix=${PREFIX:-$HOME/.local}

[[ -x $root/build/vamp ]] || { echo "build/vamp is missing: run 'blood build --release -o build/vamp' first" >&2; exit 1; }

install -Dm755 "$root/build/vamp" "$prefix/bin/vamp"
install -Dm644 "$root/packaging/linux/vamp.desktop" "$prefix/share/applications/vamp.desktop"
for icon in "$root"/assets/icon/hicolor/*/apps/vamp.png; do
  size=$(basename "$(dirname "$(dirname "$icon")")")
  install -Dm644 "$icon" "$prefix/share/icons/hicolor/$size/apps/vamp.png"
done

command -v gtk-update-icon-cache >/dev/null && gtk-update-icon-cache -q -t "$prefix/share/icons/hicolor" || true
command -v update-desktop-database >/dev/null && update-desktop-database -q "$prefix/share/applications" || true
echo "installed to $prefix"
