#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CANON_DIR="$ROOT_DIR/assets/instruments"
WEB_DIR="$ROOT_DIR/apps/web/static/assets/instruments"
MOBILE_DIR="$ROOT_DIR/apps/mobile/assets/instruments"

if [ ! -f "$CANON_DIR/manifest.json" ]; then
  echo "ERROR: Canonical manifest missing at $CANON_DIR/manifest.json" >&2
  exit 1
fi

mkdir -p "$WEB_DIR" "$MOBILE_DIR"
cp "$CANON_DIR/manifest.json" "$WEB_DIR/manifest.json"
cp "$CANON_DIR/manifest.json" "$MOBILE_DIR/manifest.json"

count=0
for dir in "$CANON_DIR"/*/; do
  [ -d "$dir" ] || continue
  id="$(basename "$dir")"
  mkdir -p "$WEB_DIR/$id" "$MOBILE_DIR/$id"
  cp "$dir/model.glb" "$WEB_DIR/$id/model.glb"
  cp "$dir/VISUAL_ATTRIBUTION.md" "$WEB_DIR/$id/VISUAL_ATTRIBUTION.md"
  cp "$dir/model.glb" "$MOBILE_DIR/$id/model.glb"
  cp "$dir/VISUAL_ATTRIBUTION.md" "$MOBILE_DIR/$id/VISUAL_ATTRIBUTION.md"
  count=$((count + 1))
done

echo "Synced $count 3D instrument models + attributions to Web and Mobile."
