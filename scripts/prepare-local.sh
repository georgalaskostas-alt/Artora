#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
command -v xcodegen >/dev/null || { echo "Install XcodeGen: brew install xcodegen"; exit 1; }
xcodebuild -version
xcodegen generate
xcodebuild -project Artora.xcodeproj -scheme Artora -sdk iphonesimulator -configuration Debug CODE_SIGNING_ALLOWED=NO build
open Artora.xcodeproj
