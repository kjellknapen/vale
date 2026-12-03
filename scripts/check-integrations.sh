#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
cargo build --locked --manifest-path ../rill/Cargo.toml --bin rill
cargo build --locked --manifest-path ../cove/Cargo.toml
mkdir -p .build/cache
xcrun swiftc -swift-version 5 -parse-as-library -module-cache-path .build/cache ../cairn/packages/terminal/macos/Status.swift -o .build/CairnStatus
python3 Tests/integrations.py
