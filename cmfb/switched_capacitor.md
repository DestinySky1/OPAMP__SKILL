# CMFB — Switched-Capacitor Common-Mode Feedback

## 1. Use case

Switched-capacitor CMFB senses output common-mode through clocked sampling and charge sharing. It is suitable for sampled-data/SC amplifier contexts and may be useful where a continuous-time common-mode detector is difficult to implement under tight voltage headroom.

## 2. Functional sequence

1. During phase phi1, sampling capacitors connect to the output common-mode and/or reference according to the selected circuit.
2. During phase phi2, charge is transferred/shared with the feedback capacitor or control node.
3. The resulting control voltage adjusts a bias/current branch to drive output common-mode toward VOCM,ref.

The exact switch topology, capacitor polarity, reset sequence and control transfer must be documented from the actual schematic. Do not infer transistor-level connectivity from this generic sequence.

## 3. Design variables

- clock frequency;
- non-overlap interval;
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
