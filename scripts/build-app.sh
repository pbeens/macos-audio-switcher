#!/usr/bin/env bash
# Build "Audio Switcher.app" into exports/, ad-hoc sign it, and optionally make a .dmg.
# Usage: scripts/build-app.sh [--dmg]
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
APP_NAME="Audio Switcher"
EXEC_NAME="AudioSwitcher"
PLIST="$ROOT/packaging/Info.plist"
OUT="$ROOT/exports"
APP="$OUT/$APP_NAME.app"
VERSION="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$PLIST")"

cd "$ROOT"
echo "==> Building $APP_NAME $VERSION (release, arm64)"
swift build -c release --arch arm64
BIN="$(swift build -c release --arch arm64 --show-bin-path)/$EXEC_NAME"

echo "==> Assembling $APP"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$BIN" "$APP/Contents/MacOS/$EXEC_NAME"
cp "$PLIST" "$APP/Contents/Info.plist"
cp "$ROOT/packaging/AppIcon.icns" "$APP/Contents/Resources/AppIcon.icns"

echo "==> Ad-hoc signing (no Apple Developer account)"
codesign --force --deep --sign - "$APP"
codesign --verify --verbose "$APP"

if [[ "${1:-}" == "--dmg" ]]; then
  DMG="$OUT/AudioSwitcher-$VERSION.dmg"
  STAGE="$(mktemp -d)"
  trap 'rm -rf "$STAGE"' EXIT
  cp -R "$APP" "$STAGE/"
  ln -s /Applications "$STAGE/Applications"
  rm -f "$DMG"
  echo "==> Creating $DMG"
  hdiutil create -volname "$APP_NAME" -srcfolder "$STAGE" -ov -format UDZO "$DMG" >/dev/null
  echo "Done: $DMG"
else
  echo "Done: $APP"
fi
