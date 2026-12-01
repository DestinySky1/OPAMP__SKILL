# CMFB — Continuous-Time Common-Mode Feedback

## 1. Definition

For fully differential outputs:
\[
V_{oc}=(V_{op}+V_{on})/2
\]

The CMFB loop senses output common-mode and adjusts a control node that changes the output-stage common-mode operating point. It must not suppress the intended differential signal.

## 2. Architecture choices

Common implementations include:
- resistive or MOS averaging network plus error amplifier;
- switched/resistive averaging with a continuous-time error amplifier;
- common-mode sensing embedded in output load branches.

The exact actuator may control tail current, output load current, source current, or a dedicated bias node. Document the actual circuit.

## 3. Design steps

1. Define target VOCM and allowed error.
2. Define sensing network and its loading on Vop/Von.
3. Select the actuator and establish correct feedback polarity.
4. Derive or simulate the common-mode plant.
5. Select CMFB amplifier gain and bandwidth.
6. Check CMFB output swing and control range.
7. Verify interaction with differential loop.
8. Run CMFB STB separately.

A lecture-note heuristic suggests beginning near 30% of differential-loop bandwidth in some continuous-time OTA applications. This is not a universal rule; the required CMFB bandwidth depends on common-mode disturbance, settling time, sampled-data timing and stability.

## 4. Error estimate

For a simplified current-error-to-voltage-control path:
\[
\Delta V_{oc}\approx\Delta I_D/g
\]
where g is the effective control transconductance in the simplified model. Derive the actual relation for the chosen CMFB circuit.

## 5. Verification

- VOCM accuracy;
- differential gain impact;
- common-mode settling;
- CMFB loop gain and PM;
- output swing at VOCM extremes;
- PVT and mismatch;
- common-mode disturbance rejection.
