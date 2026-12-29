#!/usr/bin/env python3
"""Same-J dyadic endpoint-degree stratum checks on genuine rational controls."""
from fractions import Fraction
from collections import defaultdict
from oracle import Graph, Chain, LogVec, int_logvec
from incidence import Jlabel


def same_j_report(ch, rho, label, dps=80):
    rho = Fraction(rho)
    keyf = (lambda w: ch.OU(w)) if rho == ch.u else (lambda w: ch.O(w, rho))
    # (o, J) fibers
    groups = defaultdict(list)
    for i, w in enumerate(ch.rows):
        groups[(keyf(w), Jlabel(ch, w))].append(i)
    Jvals = sorted({Jlabel(ch, w) for w in ch.rows})
    E_logL = LogVec()
    distL = defaultdict(int)   # L -> total mass numerator
    distLJ = defaultdict(int)
    all_uniform = True
    for (o, j), idxs in groups.items():
        wsum = sum(ch.rows[i]["w"] for i in idxs)
        L = len(idxs)
        E_logL = E_logL + int_logvec(L).scale(Fraction(wsum, ch.D))
        distL[L] += wsum
        # within (o,j), are posterior weights uniform? (weights proportional to row w)
        ws = {ch.rows[i]["w"] for i in idxs}
        if len(ws) > 1:
            all_uniform = False
    H_Xi_OJ = (ch.Hfun(lambda w: (keyf(w), Jlabel(ch, w), (w["A"], w["B"], w["C"])))
               - ch.Hfun(lambda w: (keyf(w), Jlabel(ch, w))))
    H_U_OJ = (ch.Hfun(lambda w: (keyf(w), Jlabel(ch, w), w["U"]))
              - ch.Hfun(lambda w: (keyf(w), Jlabel(ch, w))))
    H_J = ch.Hfun(lambda w: Jlabel(ch, w))
    H_J_given_O = H_J - (ch.Hfun(lambda w: (keyf(w), Jlabel(ch, w))) - ch.Hfun(keyf))
    # weighted legal-walk count E log L_{o,j} and exact comparison
    eq = (E_logL == H_Xi_OJ)
    print(f"  [{label}] rho={rho}: J bins={Jvals} (o,J) fibers={len(groups)} "
          f"uniform-on-(o,J)={all_uniform}")
    print(f"     L histogram (mass numerators): { {k: str(Fraction(v, ch.D)) for k,v in sorted(distL.items())} }")
    print(f"     E log L_(o,J)={E_logL.approx():.9f}  H(Xi|O_r,J)={H_Xi_OJ.approx():.9f}  equal={eq}")
    print(f"     H(U|O_r,J)={H_U_OJ.approx():.9f}  H(J)={H_J.approx():.9f} "
          f"H(J|O_r)={H_J_given_O.approx():.9f}")
    return eq, all_uniform


if __name__ == "__main__":
    def scalar_graph(dirs, avec):
        return Graph([((Fraction(a),), (Fraction(d),)) for d, a in zip(dirs, avec)])

    G1 = scalar_graph([-2, -1, 0, 1, 2], [0, -2, -2, 2, -1])
    ch1 = Chain(G1, 0, 1, 2, 1)
    ok1a, _ = same_j_report(ch1, 3, "G1_witness5")
    ok1b, _ = same_j_report(ch1, 2, "G1_witness5")

    G2 = scalar_graph(range(-3, 4), [d * d for d in range(-3, 4)])
    ch2 = Chain(G2, 0, 1, 2, 1)
    ok2a, _ = same_j_report(ch2, 3, "G2_squares7")

    U_VALUES = list(range(6)); V_VALUES = [4 ** j for j in range(36)]
    lines = [((Fraction(u % 3), Fraction(0)), (Fraction(-u), Fraction(v)))
             for u in U_VALUES for v in V_VALUES]
    G3 = Graph(lines); ch3 = Chain(G3, 0, 1, 2, 2)
    ok3a, _ = same_j_report(ch3, 1, "G3_round09_216")

    print("\nSAME-J SUMMARY:", "ALL PASS" if all([ok1a, ok1b, ok2a, ok3a]) else "FAIL")
