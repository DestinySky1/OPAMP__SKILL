# RNL — Rich Netlist Language Integration

## Official source

- RNL project: https://github.com/rich-netlist/rnl
- Chinese tools and Viewer guide: https://rich-netlist.github.io/rnl/zh/tools.html
- Web Viewer: https://rich-netlist.github.io/rnl/viewer/
- Agent Skill source: https://github.com/rich-netlist/rnl/tree/main/skills/rnl
- RNL 0.4 language standard: https://github.com/rich-netlist/rnl/blob/main/spec/rnl-0.4.md
- Standard package reference: https://github.com/rich-netlist/rnl/blob/main/skills/rnl/references/packages.md
- Good drawing guide: https://github.com/rich-netlist/rnl/blob/main/skills/rnl/references/good-drawings.md

## What RNL does

RNL is written in comments inside a SPICE or Spectre netlist:
- SPICE/Spectre lines are the sole source of truth for devices, parameters and electrical connectivity.
- RNL records define schematic symbols, semantic structures, placement constraints and wire routing.
- Simulators ignore RNL comments, so the electrical netlist remains a conventional SPICE/Spectre netlist.
- RNL Viewer shows the schematic, netlist and diagnostics side by side.

RNL does not infer or repair incorrect transistor connectivity. It does not replace PDK models, electrical simulation or design review.

## Version policy

This repository uses RNL language 0.4, RNL CLI/core 0.6.3, and standard package collection `rnl-std-all` version `0.4`.

## File conventions

Every RNL source file begins with:

```spice
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
```

SPICE statements are the electrical source of truth. RNL records are whole-line SPICE comments and only describe schematic semantics, placement and routing.

Use only standard structures confirmed in the package reference, including `$DIFFERENTIAL_PAIR_N`, `$DIFFERENTIAL_PAIR_P`, `$COMPLEMENTARY_DIFFERENTIAL_PAIR`, `$FOLDED_CASCODE`, `$CASCODE`, `$BRANCH`, `$CURRENT_MIRROR_N`, and `$CURRENT_MIRROR_P`.

## Committed SVG outputs

Every source schematic has a corresponding generated SVG beside it in the same module `schematics/` directory. The SVG uses the same basename as its `.sp` source. Paths are listed in `schematics/README.md` and `topologies/registry.yaml`.

The script `scripts/rnl_publish_svgs.sh` maps RNL-generated filenames to SVG sidecars beside their source `.sp` files. GitHub Actions runs it after check/solve/render, commits updated SVGs to the corresponding module directories on `main`, and uploads the same set as an artifact. Pull-request runs generate SVGs in the job workspace and attach them as an artifact for review; they do not write to the PR branch.

## Validation

Run:

```bash
rnl --version
./scripts/rnl_check_all.sh
```

The local script checks, solves and renders every RNL source and updates the matching `.svg` sidecar beside each `.sp` file. Inspect every SVG for signal flow, device orientation, differential symmetry, bias labels, port placement and wire crossings.

## Status separation

| Status | Meaning |
|---|---|
| `schematic-source` | SPICE + RNL source has been authored |
| `rnl-checked` | CLI reports no errors or structural violations |
| `rnl-rendered` | Layout solved and SVG rendered |
| `svg-committed` | Corresponding SVG is committed beside its `.sp` source in the module `schematics/` directory |
| `electrically-validated` | Separately passed PDK simulation and design acceptance |

RNL check/render does not establish PDK electrical validation.
