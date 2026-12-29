#!/usr/bin/env python3
"""Matched-pencil family with v=r=1 and lambda_r=1 (u=3, c=-2): every direction is legal
at every s-pencil, so a W_r-value w=U_j+D is represented by every s-pencil j' whose
shifted direction D+(j-j')L e1 stays in range. Exact independence K_r=0 holds (matched),
legal fibres are mixed, and we report T_r, H(U|O_r), w_r and their ratio as k grows."""
from fractions import Fraction
from math import log2
from g1_exact import Chain, Rat, matched_pencils
import sys
for k, m, mp_, L in [(4, 2, 2, 6), (6, 2, 2, 8), (8, 2, 2, 10), (12, 2, 2, 16), (16, 2, 2, 20), (24, 2, 3, 32)]:
    lines, kw = matched_pencils(k, m, mp_, L, Fraction(1))
    kw = dict(s=0, v=1, u=3, c=-2, r=1)
    ch = Chain(lines, ring=Rat(), params=dict(logM=log2(m * mp_)), **kw)
    out = ch.report(f'matched v=r lambda=1 k={k}')
    print(f"k={k} N={out['N']} walks={out['walks']} outputs={out['outputs']} Lhist={out['L_histogram']} "
          f"K={out['K']:.3e} indep={out['checks']['Z_indep_W']} T_r={out['T_r']:.4f} H(U|O)={out['H_U_given_O']:.4f} "
          f"2^-H={out['two_minus_H']:.4f} ratio={out['T_over_2minusH']:.3f} w_r={out['w_r']:.4f} h={out['h']:.3f} x_r={out['x_r']:.3f} "
          f"z_r={out['z_r']:.3f} a={out['a_norm']:.3f} I(U;W)/logM={out['I_UW_norm']:.4f} E_invL={out['E_invL_J']:.4f} nullity={out['pencil_matrix_nullity']} shape={out['pencil_matrix_shape']}")
