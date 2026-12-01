# Reference Material Index

This directory records the source material used to establish the initial OTA design method. The original PDF binaries have not yet been committed to this repository; add them here if the repository should be self-contained.

## User-provided source documents

### 1. 第五章_基于跨导效率的模拟电路设计方法.pdf
Relevant topics:
- pp. 2–4: limitations of square-law/manual-only design and SPICE-derived design curves.
- pp. 8–12: current-density chart, bias-voltage lookup and SPICE verification.
- pp. 14–16: design sequence, L selection, gm/Id selection, gm and current calculation, ID/W-to-W mapping, VDS dependence.
- pp. 19: recommended process: characterize the PDK, perform hand calculation/optimization, then verify with SPICE.

### 2. 第十四章_运算放大器设计实践.pdf (11-page version)
Relevant topics:
- pp. 3–8: two-stage OTA manual iteration, Cgg1/Cgg2/Cc selection, UGB and non-dominant-pole estimates.
- pp. 9–11: continuous-time CMFB loop, bandwidth heuristic and common-mode error estimate.

### 3. 第十四章_运算放大器设计实践（新）.pdf (50-page version)
Relevant topics:
- pp. 18–29: fully differential two-stage OTA specification, gain/bandwidth/slew analysis and transistor-level topology.
- pp. 30–36: Cgg1/Cgg2/Cc optimization, gm1/gm2 calculation and noise constraint.
- pp. 37–38: CMFB design, including switched-capacitor CMFB.
- pp. 39–46: AC, STB, transient, noise and output swing simulation.
- pp. 47–50: workflow summary and power/noise/bandwidth/gain/swing trade-offs.

## Provenance rules

- Distinguish source-derived statements from new design recommendations.
- Do not assume the 40 nm / 1.1 V case applies to another PDK.
- The Class-AB module is a new modular design-method extension; it is not claimed to be fully derived from these three source documents.
