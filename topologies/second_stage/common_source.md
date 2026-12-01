# Topology — Common-Source Second Stage

Status: reference-case method.

## 1. Structure

The reference two-stage fully differential OTA uses two symmetric common-source gain branches. In the documented example, PMOS devices are the second-stage amplifying devices and NMOS devices act as current-source loads. Other polarities are possible and must be analyzed separately.

## 2. First-order gain

For one output branch:
\[
A_{v2}\approx -g_{m,amp}(r_{o,amp}\parallel r_{o,load}\parallel R_L)
\]

For a differential pair of symmetric branches, define the differential gain consistently with the half-circuit convention. Do not add an unexplained factor of two.

## 3. Output resistance and load

\[
R_{out,2}\approx r_{o,amp}\parallel r_{o,load}\parallel R_L
\]

The output capacitance must include:
- external load;
- next-stage input capacitance;
- drain junction capacitances;
- routing and pad parasitics when available;
- compensation capacitor loading as seen at that node.

## 4. gm/Id sizing

1. Obtain required gm2 from non-dominant pole and drive constraints.
2. Choose L from gain and output resistance.
3. Select gm/Id based on current and fT.
4. Calculate ID = gm2/(gm/Id).
5. Calculate W from target PDK ID/W.
6. Recheck actual Cgg/Cgd and output current.

## 5. Slew and load drive

For each output direction:
\[
SR\approx I_{available}/C_{eff}
\]
Use the actual current path and polarity. Check positive and negative transitions independently.

## 6. Compensation interaction

The common-source stage is a conventional starting point for Miller compensation. The familiar RHP-zero expression is valid only for the corresponding simplified two-stage model. Use compensation/miller.md and verify with actual AC/STB.

## 7. Limitations

- Output current is generally tied to the available branch bias/current capability.
- Large capacitive loads can require substantial static current.
- Output swing depends on the current-source load compliance and output common-mode.

## SVG schematic preview

![Differential common-source second-stage schematic](schematics/common_source_diff.svg)
