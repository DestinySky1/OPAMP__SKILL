# RNL Schematic Library

All topology source files and rendered previews are versioned together:

- `.sp`: RNL 0.4 source; SPICE device lines are the electrical source of truth.
- `.svg`: populated schematic rendering generated from the matching `.sp` source.
- Both files use the same basename and live in the same `schematics/` directory.

GitHub renders the SVG previews directly. Click **SVG preview** to inspect the drawing or **RNL Viewer** to inspect the source interactively.

## First-stage topologies

| Topology | RNL source | SVG preview | RNL Viewer |
|---|---|---|---|
| Telescopic cascode OTA | [Source](../topologies/first_stage/schematics/telescopic_ota.sp) | [SVG](../topologies/first_stage/schematics/telescopic_ota.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Ffirst_stage%2Fschematics%2Ftelescopic_ota.sp) |
| NMOS-input Folded Cascode | [Source](../topologies/first_stage/schematics/folded_cascode_nmos_input.sp) | [SVG](../topologies/first_stage/schematics/folded_cascode_nmos_input.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Ffirst_stage%2Fschematics%2Ffolded_cascode_nmos_input.sp) |
| Complementary Rail-to-Rail Folded Cascode | [Source](../topologies/first_stage/schematics/rail_to_rail_folded_cascode.sp) | [SVG](../topologies/first_stage/schematics/rail_to_rail_folded_cascode.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Ffirst_stage%2Fschematics%2Frail_to_rail_folded_cascode.sp) |

## Second-stage topologies

| Topology | RNL source | SVG preview | RNL Viewer |
|---|---|---|---|
| Differential common-source | [Source](../topologies/second_stage/schematics/common_source_diff.sp) | [SVG](../topologies/second_stage/schematics/common_source_diff.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fcommon_source_diff.sp) |
| Class-AB common-source push-pull | [Source](../topologies/second_stage/schematics/class_ab_common_source.sp) | [SVG](../topologies/second_stage/schematics/class_ab_common_source.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fclass_ab_common_source.sp) |
| Class-AB complementary source follower | [Source](../topologies/second_stage/schematics/class_ab_source_follower.sp) | [SVG](../topologies/second_stage/schematics/class_ab_source_follower.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fclass_ab_source_follower.sp) |
| Class-AB replica branch | [Source](../topologies/second_stage/schematics/class_ab_replica_branch.sp) | [SVG](../topologies/second_stage/schematics/class_ab_replica_branch.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fclass_ab_replica_branch.sp) |
| NMOS source-follower buffer | [Source](../topologies/second_stage/schematics/source_follower_buffer.sp) | [SVG](../topologies/second_stage/schematics/source_follower_buffer.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fsource_follower_buffer.sp) |

## Compensation and CMFB

| Function | RNL source | SVG preview | RNL Viewer |
|---|---|---|---|
| Differential Miller Rz-Cc | [Source](../compensation/schematics/miller_rc_diff.sp) | [SVG](../compensation/schematics/miller_rc_diff.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Fcompensation%2Fschematics%2Fmiller_rc_diff.sp) |
| Continuous-time CMFB | [Source](../cmfb/schematics/continuous_time_cmfb.sp) | [SVG](../cmfb/schematics/continuous_time_cmfb.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Fcmfb%2Fschematics%2Fcontinuous_time_cmfb.sp) |
| Switched-capacitor CMFB sampler | [Source](../cmfb/schematics/switched_capacitor_cmfb.sp) | [SVG](../cmfb/schematics/switched_capacitor_cmfb.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Fcmfb/schematics/switched_capacitor_cmfb.sp) |

## Regeneration and validation

Install RNL core 0.6.3 from the [official tools page](https://rich-netlist.github.io/rnl/zh/tools.html), verify the archive checksum, then run:

```bash
rnl --version
scripts/rnl_check_all.sh
git status --short
```

The script checks each source, solves its layout, renders SVG, and writes each populated SVG beside its source file. GitHub Actions runs the same RNL 0.6.3 / language 0.4 pipeline and commits updated SVG sidecars to same-repository pull-request branches. It also uploads the build output as an Actions Artifact.

## Source of truth and engineering status

- SPICE device lines define electrical connectivity. RNL comments define drawing structure, symbol choice, layout constraints and wire routing.
- Placeholder Level-1 models and W/L values are only for topology expression and drawing; they are not PDK sizing.
- The CMFB SC file is a sampled common-mode sensing/charge-sharing front end, not a full clocked CMFB loop.
- The Class-AB replica file is the matched output-device branch with a current-sense source. The error amplifier and floating-level-shift servo are external.
- RNL check/render validates the RNL source and produces a drawing; it does not establish electrical or PDK sign-off.
