# Topology Template — Folded Cascode First Stage

Status: TEMPLATE ONLY. This file is not a validated Folded-Cascode design recipe.

## 1. Intended use
Describe why a folded-cascode first stage is selected: input common-mode range, supply headroom, gain, noise, speed and power targets.

## 2. Exact transistor-level topology
Add the selected NMOS-input or PMOS-input folded-cascode schematic. Label input pair, folding devices, cascodes, current sources, output nodes and all bias voltages. Do not rely on a generic block diagram for device sizing.

## 3. DC current paths and headroom
For every branch, derive current relationships and list voltage-compliance inequalities at minimum/maximum input common-mode and output voltage.

## 4. Small-signal model
Derive output resistance for the actual folded branch, including folding device, cascode device, current-source output resistance and body effect where material.

## 5. Gain and bandwidth
Derive differential gain and dominant/non-dominant poles using the selected topology's nodes and parasitic capacitances.

## 6. gm/Id sizing
Specify which device groups share current, which devices set noise and transconductance, and which devices set output resistance. Provide PDK-specific gm/Id and ID/W lookups.

## 7. Bias network
Define every bias voltage/current and its generation method. Check startup, compliance and PVT.

## 8. Compensation and CMFB interaction
Explain how the first-stage output impedance and node capacitance affect the selected second stage, compensation and CMFB.

## 9. Simulation plan
List DC, AC, STB, transient, noise, swing and PVT tests.

## 10. Status gate
Do not change registry maturity from draft until the topology has:
- a reviewed transistor-level schematic;
- complete DC and small-signal derivation;
- PDK-based device sizing;
- passing simulations against a declared specification.
