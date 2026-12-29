#!/usr/bin/env python3
"""Driver: run the exact oracle suites on three genuine rational graphs."""
from fractions import Fraction
import time
from oracle import Graph, Chain
from checks import Suite, run_all_suites, shift_checks, lv_sign_interval, LogVec


def graph_from_scalar(dirs, avec):
    return Graph([((Fraction(a),), (Fraction(d),)) for d, a in zip(dirs, avec)])


def main():
    suites = []

    # 1. compact witness graph (5 lines) with both rho!=u and rho=u collisions,
    #    nonuniform s/v degrees, H(W)!=H(U), H(Y)!=H(W)
    G1 = graph_from_scalar([-2, -1, 0, 1, 2], [0, -2, -2, 2, -1])
    run_all_suites(suites, G1, "G1_witness5", 0, 1, 2, 1, 3, -1)

    # 2. squares graph d^2 on d=-3..3 (7 lines)
    G2 = graph_from_scalar(range(-3, 4), [d * d for d in range(-3, 4)])
    run_all_suites(suites, G2, "G2_squares7", 0, 1, 2, 1, 3, -1)

    # 3. round-09 216-line direction-unique graph (46,656 genuine walks)
    U_VALUES = list(range(6))
    V_VALUES = [4 ** j for j in range(36)]
    lines = [((Fraction(u % 3), Fraction(0)), (Fraction(-u), Fraction(v)))
             for u in U_VALUES for v in V_VALUES]
    G3 = Graph(lines)
    run_all_suites(suites, G3, "G3_round09_216", 0, 1, 2, 2, 1, -2)

    # 4. shift convention checks
    S = Suite("shift_convention")
    shift_checks(S)
    S.report()
    suites.append(S)

    print("\n================ SUMMARY ================")
    allok = all(not s.fails for s in suites)
    for s in suites:
        print(f"{s.name}: checks={s.n} fails={len(s.fails)}")
    print("ALL EXACT ORACLE CHECKS PASS" if allok else "FAILURES PRESENT")
    return 0 if allok else 1


if __name__ == "__main__":
    raise SystemExit(main())
