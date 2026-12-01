#!/usr/bin/env bash
set -euo pipefail

SRC="${1:-build/rnl-svg}"
DEST="${2:-.}"

copy_svg() {
  local source="$1"
  local target="$2"
  if [ ! -s "$SRC/$source" ]; then
    echo "Missing or empty rendered SVG: $SRC/$source" >&2
    exit 1
  fi
  install -m 0644 -D "$SRC/$source" "$DEST/$target"
}

# Keep each SVG beside the RNL/SPICE source that generated it.
copy_svg "topologies/first_stage/schematics/telescopic_ota.telescopic_ota.svg" "topologies/first_stage/schematics/telescopic_ota.svg"
copy_svg "topologies/first_stage/schematics/folded_cascode_nmos_input.folded_cascode_nmos.svg" "topologies/first_stage/schematics/folded_cascode_nmos_input.svg"
copy_svg "topologies/first_stage/schematics/rail_to_rail_folded_cascode.rail_to_rail_folded_cascode.svg" "topologies/first_stage/schematics/rail_to_rail_folded_cascode.svg"
copy_svg "topologies/second_stage/schematics/common_source_diff.common_source_diff.svg" "topologies/second_stage/schematics/common_source_diff.svg"
copy_svg "topologies/second_stage/schematics/class_ab_common_source.class_ab_common_source.svg" "topologies/second_stage/schematics/class_ab_common_source.svg"
copy_svg "topologies/second_stage/schematics/class_ab_source_follower.class_ab_source_follower.svg" "topologies/second_stage/schematics/class_ab_source_follower.svg"
copy_svg "topologies/second_stage/schematics/class_ab_replica_branch.class_ab_replica_branch.svg" "topologies/second_stage/schematics/class_ab_replica_branch.svg"
copy_svg "topologies/second_stage/schematics/source_follower_buffer.source_follower.svg" "topologies/second_stage/schematics/source_follower_buffer.svg"
copy_svg "compensation/schematics/miller_rc_diff.miller_rc_diff.svg" "compensation/schematics/miller_rc_diff.svg"
copy_svg "cmfb/schematics/continuous_time_cmfb.cmfb_continuous_time.svg" "cmfb/schematics/continuous_time_cmfb.svg"
copy_svg "cmfb/schematics/switched_capacitor_cmfb.cmfb_switched_cap.svg" "cmfb/schematics/switched_capacitor_cmfb.svg"

# Remove the former central SVG directory so there is only one canonical location.
rm -rf "$DEST/schematics/rendered"

count="$(find "$DEST/topologies" "$DEST/compensation" "$DEST/cmfb" -type f -path "*/schematics/*.svg" | wc -l)"
if [ "$count" -ne 11 ]; then
  echo "Expected exactly 11 SVG sidecars beside their sources; found $count." >&2
  exit 1
fi
echo "Published $count SVG files beside their RNL/SPICE sources."
