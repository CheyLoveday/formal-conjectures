#!/usr/bin/env python3
"""Exact (U,V) legal-middle-completion weighted-incidence check.

For a finite direction-unique graph G (lines (a,d) in a rational vector
space), genuine chain at s,v and output O_r=(Z_r,Y), r not in {s,u}, c!=0,
this verifies on every occurring output o=(z,y) that the posterior on U is
    pi_o(u) = q_o(u) / sum_{u'} q_o(u'),
where q_o(u) = 1_{A_{u,z} in G} * 1_{B_{u,z,w} in G} * 1_{D_u in d(G)}
               / (deg_s(u) deg_v(V_u)),
with d_u=(w-u)/lambda_r, lambda_r=c(r-s)/(r-u), C_u the unique line of
direction d_u, V_u=P_v(C_u), and B_u the unique ambient line with
P_s(B_u)=u, P_v(B_u)=V_u; and Pr(O_r=o) = (1/N) sum_u q_o(u).
This is the exact weighted-incidence representation through (U,V).
"""
from collections import defaultdict
from fractions import Fraction
from math import log2
import sys
sys.path.append('.')
from transversal_checks import (Chain, graph_216, graph_round07_m3,
                                vadd, vsub, vmul)


def solve_line_from_projections(t1, val1, t2, val2):
    """Unique ambient line (a,d) with P_{t1}=val1, P_{t2}=val2."""
    t1 = Fraction(t1); t2 = Fraction(t2)
    assert t1 != t2
    # d = (val2 - val1)/(t2-t1); a = val1 - t1 d
    d = vmul(Fraction(1, 1) / (t2 - t1), vsub(val2, val1))
    a = vsub(val1, vmul(t1, d))
    return (a, d)


def check_uv(ch, r, u, c):
    r = Fraction(r); u = Fraction(u); c = Fraction(c)
    s, v = ch.s, ch.v
    lam = c * (r - s) / (r - u)
    alpha = (u - s) / (r - s)
    beta = (r - u) / (r - s)
    N = ch.N
    # map direction -> unique line
    dir_to_line = {d: (a, d) for (a, d) in ch.lines}
    line_set = set(ch.lines)
    P_s_values = list({ch.proj(s, i) for i in range(N)})
    # direct output distribution
    direct_O = defaultdict(Fraction)
    direct_UO = defaultdict(Fraction)
    for w, p in zip(ch.walks, ch.wmass):
        o = ch.obs(r, w, u, c)
        direct_O[(o['Z'], o['Y'])] += p
        direct_UO[(o['Z'], o['Y'], o['U'])] += p
    # (U,V) incidence for every occurring output
    outputs = list(direct_O.keys())
    max_abs_err = 0.0
    n_legal_u_total = 0
    for (z, y) in outputs:
        wval = vmul(Fraction(1, 1) / beta, vsub(y, vmul(alpha, z)))
        q = {}
        for uu in P_s_values:
            # A_{uu,z} unique line with P_s=uu, P_r=z
            A = solve_line_from_projections(s, uu, r, z)
            if A not in line_set:  # membership in G
                continue
            d_u = vmul(Fraction(1, 1) / lam, vsub(wval, uu))
            if d_u not in dir_to_line:
                continue
            C = dir_to_line[d_u]
            V_u = ch.P(v, C[0], C[1])
            # B unique with P_s=uu, P_v=V_u
            B = solve_line_from_projections(s, uu, v, V_u)
            if B not in line_set:
                continue
            # degrees
            deg_s = len(ch.sfiber[uu])
            deg_v = len(ch.vfiber[V_u])
            q[uu] = Fraction(1, deg_s * deg_v)
        if not q:
            raise AssertionError(("occurring output has no q", z, y))
        Q = sum(q.values(), Fraction())
        # compare masses
        assert Q / N == direct_O[(z, y)], (z, y, "mass mismatch")
        for uu, qv in q.items():
            assert qv / Q == direct_UO[(z, y, uu)] / direct_O[(z, y)]
            n_legal_u_total += 1
        max_abs_err = max(max_abs_err, abs(float(Q / N - direct_O[(z, y)])))
    return dict(outputs=len(outputs), legal_u_entries=n_legal_u_total,
                max_abs_mass_error=max_abs_err)


def main():
    print("216-line graph:")
    ch = Chain(graph_216(), s=0, v=1)
    for r in [1, -2, 3, Fraction(1, 2)]:
        res = check_uv(ch, r, u=2, c=2)
        print(f"  r={r}: {res}")
    print("round-07 outer-only family:")
    ch7 = Chain(graph_round07_m3(), s=0, v=1)
    for r in [3, -2, Fraction(1, 2)]:
        res = check_uv(ch7, r, u=2, c=1)
        print(f"  r={r}: {res}")
    print("UV WEIGHTED-INCIDENCE CHECK PASS")


if __name__ == "__main__":
    main()
