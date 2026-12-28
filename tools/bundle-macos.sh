#!/usr/bin/env bash
# Build a release binary and assemble build/Vamp.app (ad-hoc signed).
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
cd "$root"

blood=${BLOOD:-$(command -v blood || echo "$HOME/.blood/bin/blood")}
version=$(sed -n 's/^ *version: *"\(.*\)"/\1/p' package.blood | head -n 1)
[[ -n $version ]] || { echo "no version in package.blood" >&2; exit 1; }

"$blood" build --release -o build/vamp

app=build/Vamp.app
rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp build/vamp "$app/Contents/MacOS/vamp"
cp assets/icon/Vamp.icns "$app/Contents/Resources/Vamp.icns"

cat > "$app/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleDevelopmentRegion</key><string>en</string>
  <key>CFBundleExecutable</key><string>vamp</string>
  <key>CFBundleIconFile</key><string>Vamp</string>
  <key>CFBundleIdentifier</key><string>com.endelium.vamp</string>
  <key>CFBundleInfoDictionaryVersion</key><string>6.0</string>
  <key>CFBundleName</key><string>Vamp</string>
  <key>CFBundleDisplayName</key><string>Vamp</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>$version</string>
  <key>CFBundleVersion</key><string>$version</string>
  <key>LSApplicationCategoryType</key><string>public.app-category.developer-tools</string>
  <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
PLIST
plutil -lint -s "$app/Contents/Info.plist"

codesign --force --sign - --identifier com.endelium.vamp "$app"
codesign --verify --deep --strict "$app"
echo "built $app ($version)"
