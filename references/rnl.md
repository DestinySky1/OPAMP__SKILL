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

This repository uses:
- RNL language: **0.4**;
- RNL CLI/core: **0.6.3**;
- standard package collection: `rnl-std-all` version `0.4`.

Do not mix RNL 0.3 syntax or package names into these files. Read the normative RNL 0.4 standard and the package definitions before adding new structures.

## File conventions

Every RNL source file begins with:

```spice
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
```

RNL records are whole-line SPICE comments beginning in column 1 with `* @RNL` or `* `. Do not indent the comment marker. Keep all real electrical connections in the SPICE statements.

Common structures already used in this repository:
- `$DIFFERENTIAL_PAIR_N`, `$DIFFERENTIAL_PAIR_P`;
- `$CURRENT_MIRROR_N`, `$CURRENT_MIRROR_P`;
- `$BRANCH`, `$COMMON_SOURCE_AMPLIFIER`;
- `$SUPPLY_NET_SET`, `$GROUND_NET_SET`, `$BIAS_NET_SET`;
- `$PORT_LIST`, `@SELECT-NET`, `@ROUTE-NET`, `@ORDER`.

Only use definitions confirmed in the standard package reference. Never invent package symbols or semantic definitions.

## Validation workflow

Use the official RNL core 0.6.3 CLI. Verify downloaded binaries with the SHA256 file published alongside the release.

```bash
rnl --version
rnl check path/to/circuit.sp
rnl solve path/to/circuit.sp -o build/solved
rnl check build/solved/circuit.sp
rnl render build/solved/circuit.sp -o build/svg
```

Fix all errors, structural violations and warnings before marking a source as `rnl-checked`. Inspect rendered SVGs for:
- correct signal flow and device orientation;
- matched devices side by side;
- supply rails and bias nets;
- legible port names;
- no misleading crossings or floating pins.

## Status separation

| Status | Meaning |
|---|---|
| `schematic-source` | SPICE + RNL source has been authored |
| `rnl-checked` | CLI reports no errors or structural violations |
| `rnl-rendered` | Layout solved and SVG rendered |
| `electrically-validated` | Separately passed PDK simulation and design acceptance |

Do not infer one status from another.
