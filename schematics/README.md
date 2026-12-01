# RNL Schematic Library

Every RNL/SPICE source and its rendered SVG preview are stored together in the owning module's `schematics/` directory. The SVG is named with the same basename as its source file.

- **RNL/SPICE source (.sp):** editable electrical connectivity and RNL drawing instructions.
- **SVG preview (.svg):** rendered drawing generated from that exact source.
- **RNL Viewer:** interactive source inspection in the [RNL Web Viewer](https://rich-netlist.github.io/rnl/viewer/).

## First-stage topologies

| Topology | RNL/SPICE source | SVG preview | RNL Viewer |
|---|---|---|---|
| Telescopic cascode OTA | [telescopic_ota.sp](../topologies/first_stage/schematics/telescopic_ota.sp) | [telescopic_ota.svg](../topologies/first_stage/schematics/telescopic_ota.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Ffirst_stage%2Fschematics%2Ftelescopic_ota.sp) |
| NMOS-input Folded Cascode | [folded_cascode_nmos_input.sp](../topologies/first_stage/schematics/folded_cascode_nmos_input.sp) | [folded_cascode_nmos_input.svg](../topologies/first_stage/schematics/folded_cascode_nmos_input.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Ffirst_stage%2Fschematics%2Ffolded_cascode_nmos_input.sp) |
| Complementary Rail-to-Rail Folded Cascode | [rail_to_rail_folded_cascode.sp](../topologies/first_stage/schematics/rail_to_rail_folded_cascode.sp) | [rail_to_rail_folded_cascode.svg](../topologies/first_stage/schematics/rail_to_rail_folded_cascode.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Ffirst_stage%2Fschematics%2Frail_to_rail_folded_cascode.sp) |

## Second-stage topologies

| Topology | RNL/SPICE source | SVG preview | RNL Viewer |
|---|---|---|---|
| Differential common-source | [common_source_diff.sp](../topologies/second_stage/schematics/common_source_diff.sp) | [common_source_diff.svg](../topologies/second_stage/schematics/common_source_diff.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fcommon_source_diff.sp) |
| Class-AB common-source push-pull | [class_ab_common_source.sp](../topologies/second_stage/schematics/class_ab_common_source.sp) | [class_ab_common_source.svg](../topologies/second_stage/schematics/class_ab_common_source.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fclass_ab_common_source.sp) |
| Class-AB complementary source follower | [class_ab_source_follower.sp](../topologies/second_stage/schematics/class_ab_source_follower.sp) | [class_ab_source_follower.svg](../topologies/second_stage/schematics/class_ab_source_follower.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fclass_ab_source_follower.sp) |
| Class-AB replica branch | [class_ab_replica_branch.sp](../topologies/second_stage/schematics/class_ab_replica_branch.sp) | [class_ab_replica_branch.svg](../topologies/second_stage/schematics/class_ab_replica_branch.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fclass_ab_replica_branch.sp) |
| NMOS source-follower buffer | [source_follower_buffer.sp](../topologies/second_stage/schematics/source_follower_buffer.sp) | [source_follower_buffer.svg](../topologies/second_stage/schematics/source_follower_buffer.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fsource_follower_buffer.sp) |

## Compensation and CMFB

| Function | RNL/SPICE source | SVG preview | RNL Viewer |
|---|---|---|---|
| Differential Miller Rz-Cc | [miller_rc_diff.sp](../compensation/schematics/miller_rc_diff.sp) | [miller_rc_diff.svg](../compensation/schematics/miller_rc_diff.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Fcompensation%2Fschematics%2Fmiller_rc_diff.sp) |
| Continuous-time CMFB | [continuous_time_cmfb.sp](../cmfb/schematics/continuous_time_cmfb.sp) | [continuous_time_cmfb.svg](../cmfb/schematics/continuous_time_cmfb.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Fcmfb%2Fschematics%2Fcontinuous_time_cmfb.sp) |
| Switched-capacitor CMFB sampler | [switched_capacitor_cmfb.sp](../cmfb/schematics/switched_capacitor_cmfb.sp) | [switched_capacitor_cmfb.svg](../cmfb/schematics/switched_capacitor_cmfb.svg) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Fcmfb%2Fschematics%2Fswitched_capacitor_cmfb.sp) |

## Regeneration and validation

Install RNL core 0.6.3 from the [official tools page](https://rich-netlist.github.io/rnl/zh/tools.html), verify the archive checksum, then run:

```bash
rnl --version
./scripts/rnl_check_all.sh
git status --short
```

The local script checks, solves and renders each source, then writes the SVG beside its matching `.sp` file. GitHub Actions performs the same RNL 0.6.3 / language 0.4 validation on changes and commits refreshed SVG sidecars to the same module directories on `main`. Pull-request runs attach the generated SVGs as an Actions Artifact for review.

## Source of truth and engineering status

- SPICE device lines define electrical connectivity. RNL comments define drawing structure, symbol choice, layout constraints and wire routing.
- Placeholder Level-1 models and W/L values are only for topology expression and drawing; they are not PDK sizing.
- The CMFB SC file is a sampled common-mode sensing/charge-sharing front end, not a full clocked CMFB loop.
- The Class-AB replica file is the matched output-device branch with a current-sense source. The error amplifier and floating-level-shift servo are external.
- RNL check/render validates the RNL source and produces a drawing; it does not establish electrical or PDK sign-off.
