#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p .build/cache dist/Vale.app/Contents/MacOS
xcrun swiftc -swift-version 5 -target "$(uname -m)-apple-macosx13.0" -parse-as-library -O -module-cache-path .build/cache Sources/*.swift -o dist/Vale.app/Contents/MacOS/Vale
cp Info.plist dist/Vale.app/Contents/Info.plist
codesign --force --sign - dist/Vale.app
codesign --verify --strict dist/Vale.app
