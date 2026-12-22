# GlassPeek

Dock window previews and an Option-Tab switcher for macOS, with Liquid Glass on macOS 26 and later (macOS 13 minimum).

GlassPeek is a modified version of [DockDoor](https://github.com/ejbills/DockDoor) by Ethan Bills and contributors,
licensed GPL-3.0 (see LICENSE). If you share the app, share this source with it.

## Changes from DockDoor (22 December 2026)
- New name, bundle ID, app icon and menu bar icon
- Automatic updates turned off and the update feed removed
- Pro, review and community links removed; donation and source links point to the original project
- Build script and GitHub Actions workflow that produce a DMG

## Get the DMG
**On GitHub (no Xcode needed):** create a repository, put these files in it, open the Actions tab,
run "Build DMG", then download the `GlassPeek-dmg` artifact.

**On a Mac with Xcode 26 or later:** run `bash build-dmg.sh`. The file is `dist/GlassPeek.dmg`.

## First launch
The build is not notarized. After the first blocked launch, open System Settings > Privacy & Security and choose Open Anyway.
Then grant Accessibility (System & App Protection Override on macOS 27.3+) and Screen Recording.
Each new unsigned build may need these granted again.

## Network
Media lyrics and artwork lookups send track and artist names to lrclib.net, lyrics.ovh and Apple's iTunes search.
