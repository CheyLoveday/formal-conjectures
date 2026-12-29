#!/usr/bin/env python3
"""Run every G1 control and print a compact exact/diagnostic summary."""
import sys
from fractions import Fraction
from math import log2
from g1_exact import Chain, Rat, Modp, round09_graph, varying_degree_graph, single_pencil, m2_nonlinear, matched_pencils

def show(out):
    keys = ['label', 'N', 'walks', 'outputs', 'T_r_exact', 'T_r', 'two_minus_H', 'T_over_2minusH',
            'E_invL_J', 'E_collision_given_O', 'Q_eps', 'L_histogram', 'H_U_given_O', 'E_log_LJ',
            'Z_indep_W', 'worst_balance_deviation', 'pencil_matrix_shape', 'pencil_matrix_nullity',
            'x_r', 'z_r', 'a_norm', 'z_r_minus_a', 'I_UW_norm', 'K_norm', 'J_norm', 'w_r', 'h',
            'I_ZU_given_W', 'check_z=a+I(U;W)/logM', 'check_w=h-x-J', 'x_s', 'check_I(Z;U)=x+x_s-h', 'check_I(Z;U|W)=x+x_s-h-K',
            'H(Z,W)-h_minus_true', 'T_J', 'fullJ_loss', 'I_A_Y_given_Z', 'window', 'posteriors_uniform', 'H_o_values', 'T_equals_2^-H']
    c = out['checks']
    print('==', out['label'])
    print('   exact checks:', {k: v for k, v in c.items() if k != 'worst_balance_deviation'},
          '| worst balance deviation', c['worst_balance_deviation'])
    for k in keys[1:]:
        if k in out:
            print(f'   {k}: {out[k]}')

rows = []
lines, kw, params = round09_graph(); rows.append(Chain(lines, ring=Rat(), params=params, **kw).report('round09 r=1 (matched s-pencils, k=3)'))
lines, kw = varying_degree_graph(); rows.append(Chain(lines, ring=Rat(), params=dict(logM=log2(11)), **kw).report('varying-degree graph (ker N_r = 0)'))
lines, kw = single_pencil(3, 3); rows.append(Chain(lines, ring=Rat(), params=dict(logM=log2(9)), **kw).report('single pencil (ker N_r = 0, A ⟂ W_r)'))
lines, kw, params = m2_nonlinear(3); rows.append(Chain(lines, ring=Modp(3), params=params, **kw).report('m2 nonlinear family p=3 (finite-field control)'))
for k in (6, 16):
    lines, _ = matched_pencils(k, 2, 2, 2 * k + 4, Fraction(1))
    kw = dict(s=0, v=1, u=3, c=-2, r=1)
    rows.append(Chain(lines, ring=Rat(), params=dict(logM=log2(4)), **kw).report(f'matched v=r lambda=1 k={k}'))
for out in rows:
    show(out)
OBSERVATIONAL = {'Z_indep_W'}  # reported observations, not assertions
ok = all(all(v for k_, v in o['checks'].items() if isinstance(v, bool) and k_ not in OBSERVATIONAL) for o in rows)
print('ALL EXACT ASSERTIONS PASSED' if ok else 'SOME ASSERTION FAILED')
print('observed independence Z_r ⟂ W_r per graph:', [o['checks']['Z_indep_W'] for o in rows])
