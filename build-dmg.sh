#!/bin/bash
# Builds HoverDoor.dmg. Needs a Mac with Xcode 26 or later.
set -euo pipefail
cd "$(dirname "$0")"
rm -rf build dist && mkdir -p dist/stage
xcodebuild -project HoverDoor.xcodeproj -scheme HoverDoor -configuration Release \
  -derivedDataPath build -destination 'generic/platform=macOS' \
  ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
  CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- DEVELOPMENT_TEAM="" \
  ENABLE_HARDENED_RUNTIME=NO build
cp -R build/Build/Products/Release/HoverDoor.app dist/stage/
ln -s /Applications dist/stage/Applications
cp LICENSE NOTICE dist/stage/
hdiutil create -volname HoverDoor -srcfolder dist/stage -ov -format UDZO dist/HoverDoor.dmg
echo "Done: $PWD/dist/HoverDoor.dmg"
