# Compensation — Miller and Series Rz-Cc

## 1. Scope

This module describes a common two-stage Miller-compensated OTA model. It is an initial analysis method, not a universal compensation formula for every second-stage topology. For Class-AB or local-feedback output stages, derive the complete small-signal transfer function before using these approximations.

## 2. Two-node model

Let:
- C1 be the total capacitance at the first-stage output node;
- C2 be the total capacitance at the output node;
- Cc be the Miller capacitor between the nodes;
- gm2 be the second-stage transconductance for the conventional common-source model.

A common approximation for the non-dominant pole is:
\[
\omega_{p2}\approx\frac{g_{m2}}{C_1+C_2+C_1C_2/C_c}
\]

The dominant pole and UGB depend on the first-stage output resistance, feedback factor and compensation network. In a common two-stage model:
\[
\omega_u\approx\beta g_{m1}/C_c
\]
Use the beta and capacitance definitions of the actual feedback configuration.

## 3. RHP zero and nulling resistor

For the conventional Miller capacitor without a series resistor, feed-forward through Cc can create an RHP zero, approximately:
\[
\omega_z\approx g_{m2}/C_c
\]

With series nulling resistor Rz, a simplified model gives:
\[
\omega_z\approx\frac{1}{C_c(1/g_{m2}-R_z)}
\]

Approximate interpretation:
- Rz < 1/gm2: RHP zero;
- Rz = 1/gm2: zero moves to infinity;
- Rz > 1/gm2: LHP zero.

These relations depend on the assumed common-source second stage and sign convention. They must not be blindly applied to Class-AB, source-follower or local-feedback stages.

## 4. Design workflow

1. Extract C1 and C2 from actual device operating points and load.
2. Include Cgd, Cdb, next-stage gate capacitance and routing estimates.
3. Select a target UGB and phase margin.
4. Estimate gm1 and gm2 from the chosen small-signal model.
5. Choose an initial Cc and Rz.
6. Rebuild the full circuit and run AC/STB.
7. Inspect pole-zero locations and phase contribution.
8. Iterate Cc, Rz and stage gm based on evidence.
9. Recheck slew rate and settling because Cc changes large-signal current demand.

## 5. Class-AB note

For Class-AB, the small-signal transconductance seen through the compensation path may be a function of the AB driver and quiescent point. Define Gm,eff from the actual circuit, but do not assume that replacing gm2 with Gm,AB in the conventional zero formula is always valid. Internal AB driver poles and bias-loop dynamics may dominate.

## 6. Acceptance

- differential loop meets phase-margin target;
- CMFB loop separately stable;
- no harmful RHP zero near crossover;
- UGB and settling pass;
- positive/negative slew rates pass;
- stability remains acceptable across load and PVT.

## SVG schematic preview

![Differential Miller Rz-Cc schematic](schematics/miller_rc_diff.svg)
