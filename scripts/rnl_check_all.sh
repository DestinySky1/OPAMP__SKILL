#!/usr/bin/env bash
set -euo pipefail

RNL_BIN="${RNL_BIN:-rnl}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${1:-$ROOT/build/rnl}"

mkdir -p "$OUT/solved" "$OUT/svg"
mapfile -t files < <(find "$ROOT/topologies" "$ROOT/compensation" "$ROOT/cmfb" -type f -path "*/schematics/*.sp" | sort)

if [ "${#files[@]}" -eq 0 ]; then
  echo "No RNL schematic files found." >&2
  exit 1
fi

find "$ROOT/topologies" "$ROOT/compensation" "$ROOT/cmfb" -type f -path "*/schematics/*.svg" -delete

for file in "${files[@]}"; do
  rel="${file#$ROOT/}"
  name="$(basename "$file")"
  stem="${name%.sp}"
  subdir="$(dirname "$rel")"
  mkdir -p "$OUT/solved/$subdir" "$OUT/svg/$subdir"
  "$RNL_BIN" check "$file"
  "$RNL_BIN" solve "$file" -o "$OUT/solved/$subdir" --solver-config 'limit="time",seconds=30'
  solved="$OUT/solved/$subdir/$name"
  test -f "$solved"
  "$RNL_BIN" check "$solved"
  "$RNL_BIN" render "$solved" -o "$OUT/svg/$subdir"
  find "$OUT/svg/$subdir" -maxdepth 1 -type f -name '*.svg' -size -200c -delete
  mapfile -t rendered < <(find "$OUT/svg/$subdir" -maxdepth 1 -type f -name "$stem.*.svg" -size +200c | sort)
  if [ "${#rendered[@]}" -ne 1 ]; then
    echo "Expected exactly one populated SVG for $file; found ${#rendered[@]}." >&2
    exit 1
  fi
  cp "${rendered[0]}" "$ROOT/$subdir/$stem.svg"
done

svg_count="$(find "$ROOT/topologies" "$ROOT/compensation" "$ROOT/cmfb" -type f -path "*/schematics/*.svg" | wc -l)"
if [ "$svg_count" -ne "${#files[@]}" ]; then
  echo "Expected ${#files[@]} committed SVG sidecars; found $svg_count." >&2
  exit 1
fi

echo "RNL check/solve/render complete."
echo "SVG sidecars are written beside their SPICE/RNL sources."
echo "Build outputs: $OUT"
