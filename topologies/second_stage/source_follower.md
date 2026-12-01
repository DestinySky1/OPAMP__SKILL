# Topology — Source Follower Second Stage / Buffer

Status: reference-method module. RNL source: [source_follower_buffer.sp](schematics/source_follower_buffer.sp).

## 1. Structure

The reference cell is an NMOS source follower with a current-sink load:
- M1: NMOS follower, drain at VDD, gate driven by the preceding stage, source at OUT;
- M2: NMOS current sink from OUT to VSS;
- the bias current and output common-mode are set by the selected bias network.

This is a buffer example, not a high-voltage-gain common-source stage.

## 2. Small-signal relations

For a simplified source follower with effective load (R_L'):

\[
A_v\approx\frac{g_mR_L'}{1+g_mR_L'}
\]

\[
R_{out}\approx\frac{1}{g_m+g_{mb}+g_{load}}
\]

Use the complete small-signal model to include body effect, finite output resistance, load and bias-device conductance.

## 3. Design considerations

- Input/output DC level shift is approximately set by VGS and the bias current.
- Output swing is limited by the follower VGS and current-sink compliance.
- The source follower can isolate a high-impedance first-stage node from a capacitive load, but its gate capacitance loads the preceding stage.
- Complementary source followers can extend drive capability, but require a suitable bias network and crossover control.

## 4. gm/Id sizing

1. Select target bias current from load and power.
2. Choose L from output resistance, fT and matching.
3. Select gm/Id from the target PDK.
4. Calculate W from ID/W.
5. Check actual output resistance, VGS, VDSAT, Cgg and Cgd.
6. Sweep output current and output voltage under the intended load.

## 5. Verification

- DC transfer and output common-mode;
- output resistance;
- load-step transient;
- positive/negative slew;
- AC stability with the preceding stage;
- PVT and mismatch.

## 6. RNL drawing

Open the [source-follower buffer schematic in RNL Viewer](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fsource_follower_buffer.sp). The source is a generic reference cell, not a PDK-sized implementation.

## SVG schematic preview

![NMOS source-follower buffer schematic](schematics/source_follower_buffer.svg)
