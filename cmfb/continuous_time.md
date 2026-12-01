# CMFB — Continuous-Time Common-Mode Feedback

## 1. Definition

For fully differential outputs:

\[
V_{oc}=(V_{op}+V_{on})/2
\]

The CMFB loop senses output common-mode and adjusts a control node that changes the output-stage common-mode operating point. It must not suppress the intended differential signal.

## 2. RNL reference circuit

RNL source: [continuous_time_cmfb.sp](schematics/continuous_time_cmfb.sp).

- R1/R2 form a matched resistive averaging network for VOP/VON.
- M1/M2 compare the sensed common-mode with VCM_REF.
- M3/M4 form a PMOS current-mirror load.
- VCM_CTRL drives the selected output common-mode actuator.

This is a reference sensing/error-amplifier core. The actuator connection and loop compensation depend on the output stage; verify feedback polarity before closing the loop. Values and W/L are illustrative only.

## 3. Architecture choices

Common implementations include:
- resistive or MOS averaging network plus error amplifier;
- switched/resistive averaging with a continuous-time error amplifier;
- common-mode sensing embedded in output load branches.

The exact actuator may control tail current, output load current, source current, or a dedicated bias node. Document the actual circuit.

## 4. Design steps

1. Define target VOCM and allowed error.
2. Define sensing network and its loading on VOP/VON.
3. Select the actuator and establish correct feedback polarity.
4. Derive or simulate the common-mode plant.
5. Select CMFB amplifier gain and bandwidth.
6. Check CMFB output swing and control range.
7. Verify interaction with differential loop.
8. Run CMFB STB separately.

A lecture-note heuristic suggests beginning near 30% of differential-loop bandwidth in some continuous-time OTA applications. This is not a universal rule.

## 5. Verification

- VOCM accuracy;
- differential gain impact;
- common-mode settling;
- CMFB loop gain and PM;
- output swing at VOCM extremes;
- PVT and mismatch;
- common-mode disturbance rejection.

## 6. RNL drawing

Open the [continuous-time CMFB sensing amplifier](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Fcmfb%2Fschematics%2Fcontinuous_time_cmfb.sp).

## SVG schematic preview

![Continuous-time CMFB schematic](schematics/continuous_time_cmfb.svg)
