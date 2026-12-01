#!/usr/bin/env python3
"""First-order estimator for a two-stage OTA feedback model.

All capacitances are in farads, frequencies in Hz, transconductances in siemens,
gm/Id in 1/V, and currents in amperes.

This is a hand-calculation aid for the simplified two-node Miller model. It is
not a transistor-level simulator and must not be used as a substitute for
PDK-based gm/Id lookup or Cadence AC/STB verification.
"""

from __future__ import annotations

import argparse
import json
import math


def estimate(
    *,
    cf: float,
    cs: float,
    cgg1: float,
    cgg2: float,
    cl: float,
    cc: float,
    ug_bw_hz: float,
    non_dominant_pole_ratio: float,
    eta1_per_v: float,
    eta2_per_v: float,
    vdd: float,
) -> dict[str, float]:
    values = (cf, cs, cgg1, cgg2, cl, cc, ug_bw_hz, non_dominant_pole_ratio,
              eta1_per_v, eta2_per_v, vdd)
    if any(v <= 0 for v in values):
        raise ValueError("All inputs must be positive.")
    beta = cf / (cf + cs + cgg1)
    c_load_total = cl + (1.0 - beta) * cf
    c1 = cgg2
    c2 = c_load_total
    omega_u = 2.0 * math.pi * ug_bw_hz
    omega_p2 = non_dominant_pole_ratio * omega_u
    gm1 = omega_u * cc / beta
    gm2 = omega_p2 * (c1 + c2 + (c1 * c2 / cc))
    id1 = gm1 / eta1_per_v
    id2 = gm2 / eta2_per_v
    return {
        "beta": beta,
        "c_load_total_f": c_load_total,
        "omega_u_rad_per_s": omega_u,
        "omega_p2_target_rad_per_s": omega_p2,
        "gm1_s": gm1,
        "gm2_s": gm2,
        "id1_a": id1,
        "id2_a": id2,
        "estimated_two_branch_power_w": vdd * (2.0 * id1 + 2.0 * id2),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cf", type=float, required=True)
    parser.add_argument("--cs", type=float, required=True)
    parser.add_argument("--cgg1", type=float, required=True)
    parser.add_argument("--cgg2", type=float, required=True)
    parser.add_argument("--cl", type=float, required=True)
    parser.add_argument("--cc", type=float, required=True)
    parser.add_argument("--ugbw", type=float, required=True)
    parser.add_argument("--p2-ratio", type=float, default=3.0)
    parser.add_argument("--eta1", type=float, required=True)
    parser.add_argument("--eta2", type=float, required=True)
    parser.add_argument("--vdd", type=float, required=True)
    args = parser.parse_args()
    result = estimate(
        cf=args.cf, cs=args.cs, cgg1=args.cgg1, cgg2=args.cgg2,
        cl=args.cl, cc=args.cc, ug_bw_hz=args.ugbw,
        non_dominant_pole_ratio=args.p2_ratio,
        eta1_per_v=args.eta1, eta2_per_v=args.eta2, vdd=args.vdd,
    )
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
