#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

render() { rsvg-convert -w "$1" -h "$1" "$2" -o "$3"; }
# The simplified drawing takes over where the master's detail turns to mush.
source_for() { if (($1 <= 32)); then echo icon/icon-small.svg; else echo icon/icon.svg; fi; }

mkdir -p icon/png
for size in 16 32 64 128 256 512 1024; do
  render "$size" "$(source_for "$size")" "icon/png/vamp-$size.png"
done

for size in 16 24 32 48 64 128 256 512; do
  mkdir -p "icon/hicolor/${size}x${size}/apps"
  render "$size" "$(source_for "$size")" "icon/hicolor/${size}x${size}/apps/vamp.png"
done

if command -v iconutil >/dev/null; then
  iconset=$(mktemp -d "${TMPDIR:-/tmp}/vamp.XXXXXX")/Vamp.iconset
  mkdir "$iconset"
  for size in 16 32 128 256 512; do
    cp "icon/png/vamp-$size.png" "$iconset/icon_${size}x${size}.png"
    render $((size * 2)) "$(source_for $((size * 2)))" "$iconset/icon_${size}x${size}@2x.png"
  done
  iconutil -c icns "$iconset" -o icon/Vamp.icns
  rm -r "$(dirname "$iconset")"
fi

rsvg-convert preview.svg -o preview.png
