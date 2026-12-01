# Topology — Class-AB Second Stage

Status: design-method module. RNL files are explicit reference output-stage cores; they do not claim one universal transistor-level Class-AB circuit.

## 1. Purpose and topology family

Class-AB can provide low quiescent current with larger transient source/sink current. Costs include bias/driver complexity, crossover distortion risk, internal poles and more complex stability.

Select the actual family before sizing:

### A. Complementary common-source push-pull
- PMOS pull-up and NMOS pull-down drains join at the output.
- Gates are driven by a bias/driver network that establishes quiescent overlap.
- Can provide voltage gain and large source/sink current.
- Bias equations and small-signal gain depend on the actual gate driver and local feedback.

RNL source: [class_ab_common_source.sp](schematics/class_ab_common_source.sp).

### B. Complementary source-follower push-pull
- NMOS drain is at VDD and source is at OUT.
- PMOS drain is at VSS and source is at OUT.
- Typically provides low output resistance and near-unity voltage gain.
- Primarily a buffer; do not apply common-source gain equations to it.

RNL source: [class_ab_source_follower.sp](schematics/class_ab_source_follower.sp).

### C. Replica branch for quiescent-current control
The [class_ab_replica_branch.sp](schematics/class_ab_replica_branch.sp) file shows a matched PMOS/NMOS output-device branch and a zero-volt current-sense source. The replica gates are driven by an external bias servo/floating level shifter. This is the replica branch, not a complete error amplifier or servo.

## 2. Required schematic definition

Document transistor polarity, source/drain orientation, body connections, output node, driver, level shifter, bias generator, local feedback, CMFB actuator, first-stage interface and load. A block diagram alone is insufficient for final sizing.

## 3. Quiescent point and bias

At zero differential input, determine (I_{Q,p}), (I_{Q,n}), total supply current, output common-mode, device conduction, headroom and PVT/mismatch sensitivity.

For a simplified complementary common-source pair:

\[
V_{GN}\approx V_{SS}+V_{GS,n}(I_Q)
\]

\[
V_{GP}\approx V_{DD}-V_{SG,p}(I_Q)
\]

\[
V_{GP}-V_{GN}\approx V_{DD}-V_{SS}-V_{SG,p}-V_{GS,n}
\]

These are only a simplified KVL illustration. If the implementation has level shifters, source followers, driver stacks or feedback, derive the gate voltages from that actual schematic. There is no universal Class-AB Vbias equation.

Bias options:
1. Fixed Vbias/diode-connected devices: simple, but potentially PVT-sensitive.
2. Floating voltage level shifter: sets the gate-to-gate bias while allowing dynamic drive.
3. Replica branch + error amplifier: regulates replica current and adjusts floating bias to stabilize (I_Q). Match L, current density, VDS/VSB and layout conditions as closely as possible; verify startup and bias-loop stability.

First-order replica scaling, only under matched operating conditions:

\[
I_{Q,main}\approx\frac{(W/L)_{main}}{(W/L)_{rep}}I_{Q,rep}
\]

## 4. Effective transconductance and gain

Define the signed output current consistently, e.g.:

\[
i_{out}=i_p-i_n
\]

The effective stage transconductance at quiescent point Q is:

\[
G_{m,AB}=\left.\frac{\partial i_{out}}{\partial v_x}\right|_Q
\]

where (v_x) is the actual signal input to the AB driver. For a gate-driver network:

\[
G_{m,AB}=
\frac{\partial i_p}{\partial v_{gp}}\frac{\partial v_{gp}}{\partial v_x}
-
\frac{\partial i_n}{\partial v_{gn}}\frac{\partial v_{gn}}{\partial v_x}
\]

Signs must follow the selected current convention. Only for a suitable complementary common-source topology may the magnitude be approximated by a weighted sum of device gm terms. Do not assume (g_{m,p}+g_{m,n}) universally.

For a voltage-gain common-source stage:

\[
A_{v2}\approx G_{m,AB}R_{out,2}
\]

Derive (R_{out,2}) from the complete small-signal network. For a source follower, use the follower model instead.

## 5. gm/Id sizing

For every output and driver device:
1. Choose L from gain, output resistance, speed and reliability.
2. Set quiescent current from power and crossover requirements.
3. Select gm/Id from target PDK tables at actual VDS/VSD and VSB.
4. Use PDK ID/W to calculate W.
5. Extract gm, gds, Cgg, Cgd and junction capacitance.
6. Recalculate (G_{m,AB}) from the full circuit.
7. Check peak current, output swing, SOA, current density and EM.

\[
I_D=\frac{g_m}{g_m/I_D},\qquad W=\frac{I_D}{I_D/W}
\]

Long-channel square-law equations may be used for intuition only, not final sizing.

## 6. Output-current and slew budget

For a sinusoidal output (v_o=V_{pk}\sin(\omega t)) driving parallel (R_L,C_L):

\[
I_{load,pk}=V_{pk}\sqrt{(1/R_L)^2+(\omega C_L)^2}
\]

For a slew-limited capacitive load:

\[
I_{C,pk}=C_L\cdot SR
\]

Add the worst-case resistive load current for the relevant output voltage. Calculate source and sink paths separately.

\[
SR_{out,+}\approx\frac{I_{source,max}}{C_{eff}},\qquad
SR_{out,-}\approx\frac{I_{sink,max}}{C_{eff}}
\]

Do not claim Class-AB automatically improves total op-amp SR. In a Miller-compensated two-stage amplifier, the first stage may still limit:

\[
SR_{int,+/-}\approx\frac{I_{1,max,+/-}}{C_C}
\]

The system is limited by the weakest actual current path.

## 7. Compensation and stability

The AB driver can introduce internal poles/zeros. Output-stage (G_m) and Rout can vary with bias and signal level.

1. Build the full small-signal model including driver and bias nodes.
2. Identify all high-impedance nodes.
3. Derive transfer function/zeros for the chosen topology.
4. Do not blindly apply the common-source Miller RHP-zero formula to a source-follower or locally-feedback Class-AB stage.
5. Run differential STB at quiescent and relevant operating points.
6. Sweep load, output common-mode, bias current and PVT.

For fully differential circuits, analyze CMFB independently. Ensure CMFB does not collapse AB quiescent bias or convert common-mode disturbance into differential error.

## 8. Simulation plan

### DC
- Output common-mode and static operating point;
- PMOS/NMOS quiescent currents;
- bias voltages and total power;
- device region and voltage headroom.

### AC
- (G_{m,AB}), stage gain and output resistance;
- internal poles/zeros and driver loading.

### STB
- Differential loop;
- CMFB loop;
- replica-bias loop;
- load and PVT sensitivity.

### Transient
- Positive/negative slew;
- source/sink peak current;
- large-signal settling and overshoot;
- crossover region around zero;
- output common-mode recovery.

### Noise/linearity
- Bias network noise coupling;
- THD/IMD under specified amplitude, frequency and load;
- mismatch effects on crossover and quiescent current.

## 9. Failure diagnosis

| Symptom | Likely cause | First action |
|---|---|---|
| (I_Q) too high/low | Incorrect gate bias or replica scaling | Sweep bias and verify replica conditions |
| PVT drift | Fixed Vbias or mismatched replica VDS | Use static replica feedback; improve matching |
| Crossover distortion | Insufficient overlap or discontinuous driver | Tune (I_Q), level shift and driver transfer |
| Source/sink asymmetry | PMOS/NMOS strength or headroom mismatch | Optimize devices and drive paths separately |
| SR low | Output current or first-stage compensation current limited | Check (C_L SR) and (I_1/C_C) independently |
| PM low | Output pole, internal driver pole, bias/CMFB coupling | Re-derive model; tune compensation and loop bandwidth |

## 10. Acceptance

Do not mark validated until exact topology, DC bias, PDK sizing, (G_{m,AB})/Rout extraction, source/sink current, swing, THD, differential stability, CMFB stability, bias-loop stability and PVT are evidenced.

## 11. RNL drawing links

- [Common-source Class-AB](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fclass_ab_common_source.sp)
- [Source-follower Class-AB](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fclass_ab_source_follower.sp)
- [Replica output branch](https://rich-netlist.github.io/rnl/viewer/?url=https%3A%2F%2Fraw.githubusercontent.com%2FDestinySky1%2FOPAMP__SKILL%2Fmain%2Ftopologies%2Fsecond_stage%2Fschematics%2Fclass_ab_replica_branch.sp)

The RNL files contain generic transistor models and placeholder W/L. The VGP/VGN bias generator, error amplifier and servo loop are not included in the output-stage core diagrams.

## 12. References

- Pereira-Rial et al., ICECS 2020, robust Class-AB output stage: https://doi.org/10.1109/ICECS49266.2020.9294975
- Design of Two-Stage Class AB CMOS Buffers, ETRI Journal 2011: https://doi.org/10.4218/etrij.11.0110.0465
- Carrillo et al., rail-to-rail constant-gm opamp, 2004: https://doi.org/10.1016/j.vlsi.2003.09.003

## SVG previews

![Class-AB common-source push-pull schematic](schematics/class_ab_common_source.svg)

![Class-AB source-follower push-pull schematic](schematics/class_ab_source_follower.svg)

![Class-AB replica branch schematic](schematics/class_ab_replica_branch.svg)
