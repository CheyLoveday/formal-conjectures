#!/usr/bin/env python3
"""Exact old-cap linear-law instance of the necessary diagonal condition.

This reuses m4's explicitly copied row-space construction after independently
replaying all 256 subset entropies. It is an abstract probability law, not a
geometric graph or a full-premise counterexample.
"""
from fractions import Fraction
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path

source = Path(__file__).with_name('linear_old_cap_realization.py')
spec = spec_from_file_location('linear_old_cap', source)
m = module_from_spec(spec)
spec.loader.exec_module(m)

U, Z, W, A, D = m.U8, m.Z8, m.W8, m.A8, m.D8
O = Z | W
assert m.linear_entropy(O) == 15
assert m.linear_entropy(A | D) == 18
assert m.linear_entropy(U | O) == 18
# A uniform rank-18 joint law over a rank-15 output has uniform three-bit
# fibers. Since (U,O) determines the joint atom, U has the same fiber law.
reverse_bits = m.linear_entropy(A | D) - m.linear_entropy(O)
assert reverse_bits == 3
collision = Fraction(1, 2**reverse_bits)
logM_bits = 6
T = Fraction(16, 5)       # R(h) log M = (8/15)*6 bits
w = Fraction(reverse_bits, 1)
delta = T-w                # 1/5 bit, normalized 1/30
threshold = T-delta/2      # 31/10 bits
mass_bound = delta/(2*T-delta)
assert delta == Fraction(1, 5)
assert threshold == Fraction(31, 10)
assert mass_bound == Fraction(1, 31)
# Actual genuine output mass is one; every output has collision 1/8.
assert 1 >= mass_bound
assert collision >= Fraction(1, 2)**threshold
assert 1-collision <= 1-Fraction(1, 2)**threshold
# The maximum posterior atom is also exactly 1/8 by fiber uniformity.
max_atom = collision
print('LINEAR OLD-CAP DIAGONAL CONTROL: PASS')
print(f'  every output: reverse entropy={reverse_bits} bits, collision=max atom={collision}')
print(f'  target threshold={threshold} bits; required genuine mass>={mass_bound}; actual mass=1')
print(f'  cross-U fraction=1-collision={1-collision}')
print('  normalized old profile: w=1/2, R=8/15, epsilon=1/30, K=0')
print('SCOPE: abstract linear probability law; no geometric graph, moving heights, global q, or legal middle support.')
