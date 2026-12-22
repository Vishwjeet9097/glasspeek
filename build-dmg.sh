#!/bin/bash
# Builds GlassPeek.dmg. Needs a Mac with Xcode 26 or later.
set -euo pipefail
cd "$(dirname "$0")"
rm -rf build dist && mkdir -p dist/stage
xcodebuild -project DockDoor.xcodeproj -scheme DockDoor -configuration Release \
  -derivedDataPath build -destination 'generic/platform=macOS' \
  ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
  CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- DEVELOPMENT_TEAM="" \
  ENABLE_HARDENED_RUNTIME=NO build
cp -R build/Build/Products/Release/GlassPeek.app dist/stage/
ln -s /Applications dist/stage/Applications
hdiutil create -volname GlassPeek -srcfolder dist/stage -ov -format UDZO dist/GlassPeek.dmg
echo "Done: $PWD/dist/GlassPeek.dmg"
