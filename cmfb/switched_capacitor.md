# CMFB — Switched-Capacitor Common-Mode Feedback

## 1. Use case

Switched-capacitor CMFB senses output common-mode through clocked sampling and charge sharing. It is suitable for sampled-data/SC amplifier contexts.

## 2. RNL reference circuit

RNL source: [switched_capacitor_cmfb.sp](schematics/switched_capacitor_cmfb.sp).

- S1/S2 sample VOP/VON onto matched C1/C2 during PHI1.
- S3/S4 connect the sampled capacitor plates to the common sampling node during PHI2.
- CH holds the charge-shared common-mode sample.
- EERR is an idealized error interface, not a transistor-level CMFB amplifier.

This is a reference sampler and charge-sharing front end, not a complete closed-loop switched-capacitor CMFB. The non-overlap clock generator, reference reset, actuator and loop compensation must be designed for the target sampled-data system.

## 3. Design variables

- clock frequency and phase non-overlap;
- sampling and hold capacitances;
- charge-sharing ratio;
- switch on-resistance;
- charge injection and clock feedthrough;
- kT/C noise;
- CMFB control-node capacitance;
- output common-mode ripple.

## 4. Analysis

For DC/AC small-signal approximations, an idealized averaged model may be used only if its assumptions are stated. Validate the actual switched circuit with transient simulation and clock phases.

## 5. Verification

- correct phase sequence and no clock overlap;
- convergence to target VOCM;
- common-mode ripple;
- settling after common-mode disturbance;
- charge injection/feedthrough;
- sampled noise;
- CMFB stability in the appropriate sampled-data model;
- interaction with differential loop.

## 6. RNL drawing

Open the [SC-CMFB sampler](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Fcmfb%2Fschematics%2Fswitched_capacitor_cmfb.sp).

## SVG schematic preview

![Switched-capacitor CMFB sampler schematic](schematics/switched_capacitor_cmfb.svg)
