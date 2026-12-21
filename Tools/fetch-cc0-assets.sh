#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="$ROOT/Assets/External/KayKit-Medieval-Hexagon-Pack-1.0"
REPO="https://github.com/KayKit-Game-Assets/KayKit-Medieval-Hexagon-Pack-1.0.git"

mkdir -p "$ROOT/Assets/External"
if [ -e "$DEST" ]; then
  echo "Refusing to overwrite existing folder: $DEST"
  echo "Inspect it, then move it aside manually if you want a fresh clone."
  exit 1
fi

git clone --depth 1 "$REPO" "$DEST"
if [ ! -f "$DEST/LICENSE.txt" ]; then
  echo "Expected LICENSE.txt was not found. Do not import this checkout until its license is verified."
  exit 2
fi

echo "Downloaded official KayKit Medieval Hexagon source pack."
echo "Review its LICENSE.txt and README.md before using assets."
echo "Next: import a small sample into Roblox Studio and record assets in Assets/ASSET_MANIFEST.csv."
