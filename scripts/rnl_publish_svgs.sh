#!/usr/bin/env bash
set -euo pipefail
SRC="${1:-build/rnl-svg}"
DEST="${2:-schematics/rendered}"

copy_svg() {
  local source="$1"
  local target="$2"
  if [ ! -s "$SRC/$source" ]; then
    echo "Missing or empty rendered SVG: $SRC/$source" >&2
    exit 1
  fi
  install -m 0644 -D "$SRC/$source" "$DEST/$target"
}

copy_svg "topologies/first_stage/schematics/telescopic_ota.telescopic_ota.svg" "first_stage/telescopic_ota.svg"
copy_svg "topologies/first_stage/schematics/folded_cascode_nmos_input.folded_cascode_nmos.svg" "first_stage/folded_cascode_nmos.svg"
copy_svg "topologies/first_stage/schematics/rail_to_rail_folded_cascode.rail_to_rail_folded_cascode.svg" "first_stage/rail_to_rail_folded_cascode.svg"
copy_svg "topologies/second_stage/schematics/common_source_diff.common_source_diff.svg" "second_stage/common_source.svg"
copy_svg "topologies/second_stage/schematics/class_ab_common_source.class_ab_common_source.svg" "second_stage/class_ab_common_source.svg"
copy_svg "topologies/second_stage/schematics/class_ab_source_follower.class_ab_source_follower.svg" "second_stage/class_ab_source_follower.svg"
copy_svg "topologies/second_stage/schematics/class_ab_replica_branch.class_ab_replica_branch.svg" "second_stage/class_ab_replica_branch.svg"
copy_svg "topologies/second_stage/schematics/source_follower_buffer.source_follower.svg" "second_stage/source_follower.svg"
copy_svg "compensation/schematics/miller_rc_diff.miller_rc_diff.svg" "compensation/miller_rc_diff.svg"
copy_svg "cmfb/schematics/continuous_time_cmfb.cmfb_continuous_time.svg" "cmfb/continuous_time_cmfb.svg"
copy_svg "cmfb/schematics/switched_capacitor_cmfb.cmfb_switched_cap.svg" "cmfb/switched_capacitor_cmfb.svg"

count="$(find "$DEST" -type f -name '*.svg' | wc -l)"
if [ "$count" -ne 11 ]; then
  echo "Expected exactly 11 published SVG files; found $count in $DEST." >&2
  exit 1
fi
echo "Published $count SVG files to $DEST."
