# Topology — Telescopic Cascode First Stage

Status: reference-case method. The exact transistor mapping must follow the selected schematic and PDK.

## 1. Use case and trade-offs

Telescopic cascode OTA is suitable when high first-stage gain and low internal node count are important. Its main limitation is voltage headroom because several devices are stacked between the supply rails. Input common-mode range and output swing are constrained by the stacked device overdrive and saturation requirements.

## 2. Functional structure

A common fully differential implementation contains:
- NMOS differential input pair;
- NMOS cascode devices;
- PMOS cascode devices;
- PMOS current-source loads;
- tail current source;
- symmetric high-impedance outputs X+ and X-.

The exact placement and device labels vary by schematic. Never infer pin-level wiring from this functional list alone.

## 3. First-order differential gain

For a symmetric half-circuit:
\[
A_{v1}\approx g_{m,in}R_{out,1}
\]

The output resistance is the parallel combination of the upper and lower cascode branch resistances:
\[
R_{out,1}\approx R_{up}\parallel R_{down}
\]

For a simple common-source device cascoded by a common-gate device, a long-channel first-order estimate is:
\[
R_{cas}\approx r_{o,cas}+r_{o,in}+g_{m,cas}r_{o,cas}r_{o,in}
\]
This is only a starting approximation; finite body effect, short-channel effects, device mismatch and bias-dependent gds require PDK operating-point extraction.

## 4. Headroom and operating-point constraints

For each stacked device, check its actual VDS/VSD against the required saturation/headroom at the intended current. Do not allocate a universal fixed VDSsat value.

Check:
- input common-mode minimum and maximum;
- output node minimum and maximum;
- cascode gate bias range;
- current-source compliance;
- all device operating regions at output extremes.

## 5. gm/Id design

For input pair and cascode devices:
- choose L from gm/gds and gain budget;
- choose gm/Id from noise, current and fT constraints;
- use PDK ID/W to calculate W;
- separately characterize current-source devices;
- ensure the chosen operating point is achievable at the available VDS.

## 6. Bias design

Generate input-pair tail bias and NMOS/PMOS cascode biases from a reference-current network where possible. Bias voltages must track threshold and process variation. Verify branch current and internal node voltages in DC simulation.

## 7. Limitations

- Limited output swing and input common-mode range due to stacked devices.
- Not suitable when supply voltage cannot support required stack headroom.
- High gain does not guarantee adequate slew rate or load drive.
- Actual gain must be calculated from the extracted gds values and verified in AC.

## 8. Required validation

- DC: all devices in intended region across common-mode and output range.
- AC: first-stage gain and poles.
- Transient: differential slew and settling.
- Noise: input pair and load/cascode contributions.
- PVT: bias and headroom margins.

## SVG previews

![Telescopic cascode OTA schematic](schematics/telescopic_ota.svg)
