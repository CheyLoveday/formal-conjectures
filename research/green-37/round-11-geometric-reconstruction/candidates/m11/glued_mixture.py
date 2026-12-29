#!/usr/bin/env python3
"""Genuine glued chain: part 1 = matched-pencils family (v=r, lambda_r=1), part 2 = a small
single pencil placed with disjoint P_s- and P_v-sets. The chain law is the mixture with
weights N_j/N. Part 2 has singleton legal fibres, so T_r >= N_2/N stays constant while
H(U|O_r) grows with k: the max-atom route is strictly stronger than the entropy route."""
from fractions import Fraction
from math import log2
from g1_exact import Chain, Rat, matched_pencils
for k in (8, 16, 32):
    L = 2 * k + 4
    part1, _ = matched_pencils(k, 2, 2, L, Fraction(1))
    part2 = [((Fraction(500), Fraction(500)), (Fraction(x), Fraction(y + 7)))
             for x in range(1, 4) for y in range(1, 4)]
    lines = part1 + part2
    ch = Chain(lines, ring=Rat(), params=dict(logM=log2(4)), s=0, v=1, u=3, c=-2, r=1)
    out = ch.report(f'glued mixture k={k}')
    N2 = len(part2)
    print(f"k={k} N={out['N']} N2={N2} theta={N2/out['N']:.4f} T_r={out['T_r']:.4f} (>=theta? {out['T_r'] >= N2/out['N'] - 1e-12}) "
          f"H(U|O)={out['H_U_given_O']:.4f} 2^-H={out['two_minus_H']:.5f} ratio={out['T_over_2minusH']:.2f} "
          f"Lhist={out['L_histogram']} K={out['K']:.2e} assertions={all(v for kk, v in out['checks'].items() if isinstance(v, bool) and kk != 'Z_indep_W')}")
