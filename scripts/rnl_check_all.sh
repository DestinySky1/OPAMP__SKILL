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

for file in "${files[@]}"; do
  rel="${file#$ROOT/}"
  name="$(basename "$file")"
  subdir="$(dirname "$rel")"
  mkdir -p "$OUT/solved/$subdir" "$OUT/svg/$subdir"
  "$RNL_BIN" check "$file"
  solved_dir="$OUT/solved/$subdir"
  "$RNL_BIN" solve "$file" -o "$solved_dir" --solver-config 'limit="time",seconds=30'
  solved="$solved_dir/$name"
  test -f "$solved"
  "$RNL_BIN" check "$solved"
  "$RNL_BIN" render "$solved" -o "$OUT/svg/$subdir"
done

find "$OUT/svg" -type f -name '*.svg' -size -200c -delete
"$ROOT/scripts/rnl_publish_svgs.sh" "$OUT/svg" "$ROOT"
echo "RNL check/solve/render complete."
echo "Raw SVG output: $OUT/svg"
echo "Published SVG sidecars beside their RNL/SPICE sources."
