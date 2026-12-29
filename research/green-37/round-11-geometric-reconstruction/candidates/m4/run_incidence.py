#!/usr/bin/env python3
"""Run exact legal-mass / same-J / Round-10 reservoir checks on genuine graphs."""
from fractions import Fraction
from oracle import Graph, Chain
from incidence import legal_mass_report, round10_reservoir_check
from checks import lv_sign_interval


def graph_from_scalar(dirs, avec):
    return Graph([((Fraction(a),), (Fraction(d),)) for d, a in zip(dirs, avec)])


def report_graph(ch, label, rhos):
    print(f"\n================ {label} ================")
    ok = True
    for rho in rhos:
        rep = legal_mass_report(ch, rho, label)
        print(f" rho={rho}: outputs={rep['colors']} nontrivial_fibers={rep['fibers']} Jvals={rep['Jvals']}")
        print(f"   T_r={rep['T']}  (approx {float(rep['T']):.10f})")
        print(f"   T_J={ {j: str(rep['T_J'][j]) for j in sorted(rep['T_J'])} }")
        print(f"   H(U|O_r)={rep['H(U|O)'].approx():.10f} bits   T>=2^-H: {rep['m1_T_ge_2neg']}")
        print(f"   H(Xi|O_r)={rep['H(Xi|O)'].approx():.10f}  E log L={rep['E log L'].approx():.10f}")
        print(f"   T_J >= 2^(-H(U|OJ)): {rep['m1_TJ_ge_2neg']}")
        if rep["m1_T_ge_2neg"][0] is not None and not (rep["m1_T_ge_2neg"][0] and rep["m1_T_ge_2neg"][1]):
            ok = False
        if rep["m1_TJ_ge_2neg"][0] is not None and not (rep["m1_TJ_ge_2neg"][0] and rep["m1_TJ_ge_2neg"][1]):
            ok = False
        res = round10_reservoir_check(ch, rho, Fraction(1, 10))
        if res.get("skipped"):
            print(f"   R10 Thm1 delta=1/10: SKIPPED at rho={rho} (scope r!=s; boundary: T_s=19/20 < 1=2^-H(U|O_s) on G1)")
            continue
        print(f"   R10 Thm1 delta=1/10: PrG={float(res['PrG']):.6f} n_good={res['n_good']}/{res['n_fibers']} "
              f"mass_bound={res['mass_bound']} coll={res['all_collision_ge']} max={res['all_maxatom_ge']} "
              f"transv={res['transversal_ge']}")
        if not (res["mass_bound"][0] and res["all_collision_ge"] and res["all_maxatom_ge"] and res["transversal_ge"][0]):
            ok = False
    print(f"[{label}] incidence/reservoir checks {'PASS' if ok else 'FAIL'}")
    return ok


def main():
    G1 = graph_from_scalar([-2, -1, 0, 1, 2], [0, -2, -2, 2, -1])
    ch1 = Chain(G1, 0, 1, 2, 1)
    ok1 = report_graph(ch1, "G1_witness5", [3, -1, 2, 0])

    G2 = graph_from_scalar(range(-3, 4), [d * d for d in range(-3, 4)])
    ch2 = Chain(G2, 0, 1, 2, 1)
    ok2 = report_graph(ch2, "G2_squares7", [3, -1, 2])

    U_VALUES = list(range(6))
    V_VALUES = [4 ** j for j in range(36)]
    lines = [((Fraction(u % 3), Fraction(0)), (Fraction(-u), Fraction(v)))
             for u in U_VALUES for v in V_VALUES]
    G3 = Graph(lines)
    ch3 = Chain(G3, 0, 1, 2, 2)
    ok3 = report_graph(ch3, "G3_round09_216", [1, -2, 2])

    print("\nINCIDENCE SUMMARY:", "ALL PASS" if (ok1 and ok2 and ok3) else "FAILURES")
    return 0 if (ok1 and ok2 and ok3) else 1


if __name__ == "__main__":
    raise SystemExit(main())
