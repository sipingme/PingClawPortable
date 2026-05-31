#!/usr/bin/env bash
# Assemble a macOS portable folder from a PingClaw release DMG or .app path.
#
# Usage:
#   ./scripts/assemble-macos.sh /path/to/PingClaw.app
#   ./scripts/assemble-macos.sh /path/to/PingClaw-0.5.0-mac-arm64.dmg
#
# Output: ../dist/PingClawPortable/ ready to copy to USB

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${ROOT}/dist/PingClawPortable"
SOURCE="${1:-}"

if [[ -z "$SOURCE" ]]; then
  echo "Usage: $0 <PingClaw.app or .dmg>" >&2
  exit 1
fi

rm -rf "$OUT"
mkdir -p "$OUT"

# Copy template (exclude git, dist, data contents)
rsync -a \
  --exclude '.git' \
  --exclude 'dist' \
  --exclude 'data/pingclaw/*' \
  --exclude 'data/openclaw/*' \
  --exclude 'PingClaw.app' \
  "$ROOT/" "$OUT/"

mkdir -p "$OUT/data/pingclaw" "$OUT/data/openclaw"

if [[ "$SOURCE" == *.dmg ]]; then
  MOUNT=$(hdiutil attach "$SOURCE" -nobrowse | awk '/\/Volumes\// {print $3; exit}')
  trap 'hdiutil detach "$MOUNT" -quiet 2>/dev/null || true' EXIT
  cp -R "$MOUNT/PingClaw.app" "$OUT/"
elif [[ -d "$SOURCE" && "$(basename "$SOURCE")" == "PingClaw.app" ]]; then
  cp -R "$SOURCE" "$OUT/"
else
  echo "Expected PingClaw.app directory or .dmg file" >&2
  exit 1
fi

chmod +x "$OUT/Start PingClaw.command"

echo "Assembled: $OUT"
echo "Copy to USB: cp -R \"$OUT\" /Volumes/YourUSB/"
