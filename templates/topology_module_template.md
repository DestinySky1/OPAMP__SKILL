# Topology Module — <TOPOLOGY_NAME>

Status: draft | method | validated
Owner/source: <SOURCE_OR_AUTHOR>
Applicable process: <PDK_OR_PROCESS_IF_KNOWN>

## 1. Purpose and use cases
Describe the target application, benefits, costs and conditions where the topology is unsuitable.

## 2. Exact transistor-level topology
Provide schematic, transistor labels, node names, device polarities, body connections, bias nodes, signal paths and loads. A functional block diagram alone is insufficient for final sizing.

## 3. DC current paths and headroom
Derive branch currents, voltage-compliance inequalities, input common-mode range and output swing. List assumptions and operating regions.

## 4. Small-signal model
Draw/describe the small-signal equivalent circuit. Define all gm, gds, capacitances and test conditions.

## 5. Gain derivation
Derive stage gain, output resistance and total gain. State single-ended/differential conventions and approximations.

## 6. Frequency response
Derive relevant poles, zeros, UGB and phase-margin constraints. Include internal nodes and parasitics.

## 7. gm/Id sizing
For each device group, specify:
- target gm/Id range;
- required gm or current;
- L selection from gm/gds;
- W calculation from ID/W;
- fT and capacitance checks.

## 8. Bias design
Define bias voltages/currents, reference generation, current ratios, startup and PVT sensitivity.

## 9. Compensation and CMFB interaction
Explain compensation compatibility and common-mode actuator. Link to compensation/ and cmfb/ modules.

## 10. Large-signal behavior
Derive/measure slew rate, peak current, output swing, settling and linearity limits.

## 11. Simulation plan
List DC, AC, STB, transient, noise, swing, PVT and Monte Carlo tests.

## 12. Limitations and known failure modes
List topology-specific pitfalls and formula validity boundaries.

## 13. Evidence and status
List PDK, model version, corner, temperature, simulation setup and measured results. Do not set status to validated without reproducible simulation evidence.
