# RNL Schematic Library

This directory documents the schematic convention and indexes every RNL source file in the repository.

## How to open a drawing

Each link opens the corresponding GitHub raw SPICE/RNL file in the [RNL Web Viewer](https://rich-netlist.github.io/rnl/viewer/). The Viewer supports RNL 0.4 and can show the schematic, netlist, hierarchy and diagnostics together.

## First-stage topologies

| Topology | Source | Viewer |
|---|---|---|
| Telescopic cascode OTA | [telescopic_ota.sp](../topologies/first_stage/schematics/telescopic_ota.sp) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Ffirst_stage%2Fschematics%2Ftelescopic_ota.sp) |
| NMOS-input Folded Cascode | [folded_cascode_nmos_input.sp](../topologies/first_stage/schematics/folded_cascode_nmos_input.sp) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Ffirst_stage%2Fschematics%2Ffolded_cascode_nmos_input.sp) |
| Complementary Rail-to-Rail Folded Cascode | [rail_to_rail_folded_cascode.sp](../topologies/first_stage/schematics/rail_to_rail_folded_cascode.sp) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Ffirst_stage%2Fschematics%2Frail_to_rail_folded_cascode.sp) |

## Second-stage topologies

| Topology | Source | Viewer |
|---|---|---|
| Differential common-source | [common_source_diff.sp](../topologies/second_stage/schematics/common_source_diff.sp) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fcommon_source_diff.sp) |
| Class-AB common-source push-pull | [class_ab_common_source.sp](../topologies/second_stage/schematics/class_ab_common_source.sp) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fclass_ab_common_source.sp) |
| Class-AB complementary source follower | [class_ab_source_follower.sp](../topologies/second_stage/schematics/class_ab_source_follower.sp) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fclass_ab_source_follower.sp) |
| Class-AB replica branch | [class_ab_replica_branch.sp](../topologies/second_stage/schematics/class_ab_replica_branch.sp) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fclass_ab_replica_branch.sp) |
| NMOS source-follower buffer | [source_follower_buffer.sp](../topologies/second_stage/schematics/source_follower_buffer.sp) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fsource_follower_buffer.sp) |

## Compensation and CMFB

| Function | Source | Viewer |
|---|---|---|
| Differential Miller Rz-Cc | [miller_rc_diff.sp](../compensation/schematics/miller_rc_diff.sp) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Fcompensation%2Fschematics%2Fmiller_rc_diff.sp) |
| Continuous-time CMFB | [continuous_time_cmfb.sp](../cmfb/schematics/continuous_time_cmfb.sp) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Fcmfb%2Fschematics%2Fcontinuous_time_cmfb.sp) |
| Switched-capacitor CMFB sampler | [switched_capacitor_cmfb.sp](../cmfb/schematics/switched_capacitor_cmfb.sp) | [Open](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Fcmfb%2Fschematics%2Fswitched_capacitor_cmfb.sp) |

## Source of truth and status

- SPICE device lines define electrical connectivity. RNL comments define drawing structure, symbol choice, layout constraints and wire routing.
- A diagram is not an electrical proof. Placeholder Level-1 models and W/L values are only to render a topology; they are not PDK sizing.
- The CMFB SC file is a sampled common-mode sensing/charge-sharing front end with an idealized error interface; it is not a full clocked CMFB loop.
- The Class-AB replica file is the matched output-device branch with a current-sense source. The error amplifier and floating-level-shift servo are external.
- A schematic is `rnl-checked` only after `rnl check` has run without errors/violations. It is `rnl-rendered` only after solve and SVG export. Neither state means PDK electrical validation.

## Local commands

Install RNL core 0.6.3 from the [official tools page](https://rich-netlist.github.io/rnl/zh/tools.html), verify the archive checksum, then run:

```bash
rnl --version
rnl check topologies/first_stage/schematics/telescopic_ota.sp
rnl solve topologies/first_stage/schematics/telescopic_ota.sp -o build/rnl-solved
rnl check build/rnl-solved/telescopic_ota.sp
rnl render build/rnl-solved/telescopic_ota.sp -o build/rnl-svg
```

The workflow in `.github/workflows/rnl-check.yml` performs the same checks and uploads populated circuit-level SVGs as a CI artifact.
