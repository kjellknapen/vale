#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p .build/cache
xcrun swiftc -swift-version 5 -parse-as-library -module-cache-path .build/cache Sources/MenuProtocol.swift Sources/BrandIcon.swift Tests/Checks.swift -o .build/checks
.build/checks
python3 Tests/transport.py
sh scripts/build.sh
