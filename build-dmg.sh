#!/bin/bash
# Builds PreviewWindow.dmg. Needs a Mac with Xcode 26 or later.
set -euo pipefail
cd "$(dirname "$0")"
rm -rf build dist && mkdir -p dist/stage
xcodebuild -project PreviewWindow.xcodeproj -scheme PreviewWindow -configuration Release \
  -derivedDataPath build -destination 'generic/platform=macOS' \
  ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
  CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- DEVELOPMENT_TEAM="" \
  ENABLE_HARDENED_RUNTIME=NO build
cp -R build/Build/Products/Release/PreviewWindow.app dist/stage/
ln -s /Applications dist/stage/Applications
cp LICENSE NOTICE dist/stage/
hdiutil create -volname PreviewWindow -srcfolder dist/stage -ov -format UDZO dist/PreviewWindow.dmg
echo "Done: $PWD/dist/PreviewWindow.dmg"
