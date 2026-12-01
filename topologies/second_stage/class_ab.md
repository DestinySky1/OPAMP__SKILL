# Topology — Class-AB Second Stage

Status: design-method module. It defines the analysis contract and design workflow; it does not claim that one transistor-level Class-AB circuit is universal.

## 1. Why use Class-AB?

A Class-AB output stage can provide low quiescent current with substantially larger transient source/sink current than its quiescent current. It is useful when a two-stage OTA must drive a significant capacitive load or meet demanding slew-rate requirements without biasing the output devices at the full peak current continuously.

The cost is additional bias/driver complexity, nonlinear large-signal behavior, potential crossover distortion, extra internal nodes and more complicated stability analysis.

## 2. Choose the actual Class-AB family first

At least two common families must be distinguished:

### A. Complementary common-source push-pull stage
- PMOS pull-up device: source toward VDD, drain at output.
- NMOS pull-down device: source toward VSS, drain at output.
- The two gates are driven by a bias/driver network that establishes a small quiescent conduction overlap.
- The output node is the joined drain node.
- This family can provide voltage gain and large source/sink current, but gate drive and bias control are topology-dependent.

### B. Complementary source-follower push-pull buffer
- PMOS and NMOS output devices form a push-pull follower around the output node.
- Gate voltages are level-shifted/driven to establish Class-AB quiescent current.
- Voltage gain is usually near unity for a simple follower, while output resistance can be low.
- It is primarily a buffer/driver; do not assume it provides the same voltage gain as a common-source stage.

Other Class-AB schemes (local-feedback, adaptive-bias, flipped-voltage-follower, super-class-AB, etc.) require their own submodule and derivation.

**Do not mix the gain equations or bias equations of these families.** The user must provide a schematic or approve a specific family before transistor sizing begins.

## 3. Required topology definition

For the selected implementation, document:
- output PMOS/NMOS devices and their source/drain orientation;
- gate-driver and level-shift devices;
- AB bias generator;
- local feedback paths, if any;
- first-stage interface;
- output load and CMFB actuator;
- internal high-impedance nodes.

A generic block diagram is not enough for final device sizing.

## 4. Quiescent operating point

At the quiescent output voltage and zero differential input:
- determine PMOS and NMOS quiescent currents;
- determine whether both output devices conduct;
- calculate total quiescent supply current;
- verify no unintended shoot-through or cutoff;
- check device VDS/VSD headroom;
- check bias sensitivity to mismatch, temperature and process.

For a complementary common-source pair, define signed output current and solve the DC operating point from the actual device model. Do not use a universal Vbias formula: the required gate bias depends on threshold, body effect, topology, current density, source potentials and any level-shift circuitry.

The bias design objective is to set a controlled quiescent current and smooth transfer around zero crossing while preserving sufficient peak current.

## 5. Small-signal model and effective transconductance

Define the signed output current according to the chosen circuit, for example:
\[
i_{out}=i_p-i_n
\]

The stage effective transconductance is:
\[
\boxed{G_{m,AB}=\left.\frac{\partial i_{out}}{\partial v_x}\right|_{Q}}
\]

where vx is the actual input variable presented to the AB driver and Q is the quiescent operating point.

For a gate-driver network:
\[
G_{m,AB}=
\frac{\partial i_p}{\partial v_{gp}}\frac{\partial v_{gp}}{\partial v_x}
-
\frac{\partial i_n}{\partial v_{gn}}\frac{\partial v_{gn}}{\partial v_x}
\]
with current signs defined consistently. The derivatives and signs must be evaluated from the selected schematic.

Only for a simple complementary common-source implementation with suitable same-direction incremental contributions may the magnitude be approximated as a weighted sum of PMOS/NMOS gm terms. Do not assume it is always gm,p + gm,n.

For a voltage-gain common-source output stage:
\[
A_{v2}\approx G_{m,AB}R_{out,2}
\]
where Rout,2 is derived from the actual small-signal circuit and may include both output devices, local feedback, load and driver loading.

For a source-follower Class-AB buffer, use its follower small-signal model; the common-source gain formula above does not apply.

## 6. gm/Id design procedure

For each output device and driver device:
1. Choose L from gain, output resistance, fT and reliability constraints.
2. Set a target quiescent current consistent with power budget.
3. Select gm/Id from PDK curves at the actual VDS/VSD.
4. Determine gm and W using PDK ID/W data.
5. Extract actual gm, gds, Cgg, Cgd and junction capacitance.
6. Recalculate Gm,AB from the complete small-signal model.
7. Repeat at relevant output common-mode and bias corners.

Do not size output devices only from quiescent current. Also check peak source/sink current, safe operating area, current density, electromigration constraints and output transition behavior.

## 7. Large-signal source/sink capability

Define the maximum usable source and sink current from transient operating points:
\[
SR_+\approx\frac{I_{source,max}}{C_{eff}}
\]
\[
SR_-\approx\frac{I_{sink,max}}{C_{eff}}
\]

Use the actual effective capacitance at the output and any relevant internal compensation node. Include the possibility that the first stage or Miller capacitor, rather than the output devices, limits the slew rate.

Check:
- positive and negative slew rate separately;
- output current versus output voltage;
- current limiting at output swing extremes;
- settling from both polarities;
- load-step response if required.

## 8. Class-AB linearity and bias checks

At minimum, verify:
- quiescent current over PVT and mismatch;
- crossover region around zero output current;
- gm continuity around the quiescent point;
- THD/IMD if linearity is specified;
- output current asymmetry;
- transient overshoot and ringing;
- bias-generator stability and startup.

Class-AB does not automatically imply low distortion. Poor biasing can produce a dead zone, excessive overlap current or strong nonlinear gm variation.

## 9. Compensation and stability

The AB driver can introduce internal poles and zeros. The output stage may also have different effective transconductance and output impedance across signal levels.

Therefore:
1. Draw the complete small-signal model including AB driver and bias nodes.
2. Identify every high-impedance internal node.
3. Derive the transfer function or use simulator pole-zero analysis.
4. Determine whether Miller compensation is appropriate.
5. If using a Miller capacitor, derive its zero from the actual AB-stage transfer path; do not blindly substitute Gm,AB into a common-source RHP-zero formula.
6. Run differential STB at quiescent and relevant large-signal operating points where the simulator/testbench supports it.
7. Sweep output load, output common-mode, bias current and PVT.

## 10. CMFB interaction

In a fully differential Class-AB stage, CMFB may control:
- output-stage common-mode bias;
- AB driver common-mode;
- a dedicated current-source/bias branch;
- a preceding stage that indirectly sets output common-mode.

Select the actuator from the actual schematic. Ensure the CMFB control does not unintentionally collapse the AB quiescent bias or create excessive common-mode-to-differential conversion.

Analyze CMFB separately from the differential loop.

## 11. Simulation checklist

### DC
- Vop/Von and output common-mode;
- quiescent PMOS/NMOS currents per output;
- AB bias voltages;
- operating region and voltage headroom;
- total quiescent power.

### AC
- stage effective Gm and gain;
- output resistance;
- poles and zeros;
- loading from gate-driver and bias networks.

### STB
- differential loop stability;
- CMFB loop stability;
- load and PVT sensitivity.

### Transient
- positive and negative slew rate;
- large-signal settling;
- source/sink peak current;
- crossover behavior;
- output common-mode recovery.

### Noise and linearity
- output noise contribution;
- THD/IMD if specified;
- bias circuit noise coupling.

## 12. Design acceptance

Do not mark the Class-AB module as validated until:
- the exact transistor-level topology is documented;
- the DC quiescent point is stable over specified PVT/mismatch;
- Gm,AB and Rout are extracted from the actual circuit;
- both source and sink current requirements pass;
- differential and CMFB stability pass;
- settling, noise, swing and linearity pass the declared specification.

## 13. Required outputs

Produce:
- topology schematic and device map;
- quiescent bias table;
- gm/Id and W/L table;
- Gm,AB derivation;
- output resistance and gain derivation;
- source/sink current and slew calculations;
- compensation and CMFB analysis;
- DC/AC/STB/transient/noise/linearity results;
- iteration log and remaining risks.
