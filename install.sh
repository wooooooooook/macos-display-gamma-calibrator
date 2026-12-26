#!/bin/sh
# macOS Display Gamma Calibrator installer: downloads the source,
# builds it on this Mac, then runs it.
set -eu

REPO="wooooooooook/macos-display-gamma-calibrator"
NAME="DisplayGammaCalibrator"
SOURCE_URL="https://raw.githubusercontent.com/${REPO}/main/${NAME}.swift"

xcode-select -p >/dev/null 2>&1 || {
  echo "Apple Command Line Tools are required."
  echo "Click Install in the window that opens, then run the same command again."
  xcode-select --install || true
  exit 1
}

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

cd "$tmp_dir"

echo "Downloading source..."
curl -fsSLO "${SOURCE_URL}"

echo "Building..."
swiftc -parse-as-library -O "${NAME}.swift" -o "${NAME}"

echo "Launching ${NAME}..."
"./${NAME}"
