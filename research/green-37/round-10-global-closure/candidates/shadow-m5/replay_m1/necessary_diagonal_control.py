#!/usr/bin/env python3
"""Exact-mass/float-entropy control for the necessary diagonal-domination law.

The checked round-09 legal-chain module supplies the 46,656 genuine walks.
The entropy threshold and mass bound are checked directly on every output
fiber. Floating point is used only for Shannon entropies, never for support,
output masses, recovery, or collision identities.
"""
from collections import Counter
from importlib.util import module_from_spec, spec_from_file_location
from math import log2
from pathlib import Path

SOURCE = Path('../../../research/green-37/round-09-cross-fiber/candidates/m1/controls.py').resolve()
spec = spec_from_file_location('round09_controls', SOURCE)
m = module_from_spec(spec)
spec.loader.exec_module(m)

for which in ('r', 't'):
    rows = []
    for o, indices in m.groups[which].items():
        mass = sum(m.states[i]['weight'] for i in indices)
        assert mass > 0
        square = sum(m.states[i]['weight'] ** 2 for i in indices)
        collision = square / (mass * mass)
        # Exact U-posterior collision equals full-walk collision.
        by_u = Counter()
        for i in indices:
            by_u[m.states[i]['U']] += m.states[i]['weight']
        assert sum(x*x for x in by_u.values()) == square
        entropy = -sum((m.states[i]['weight']/mass) *
                       log2(m.states[i]['weight']/mass) for i in indices)
        max_atom = max(m.states[i]['weight'] for i in indices)/mass
        assert collision <= max_atom
        rows.append({'o': o, 'mass': mass, 'H': entropy, 'C': collision,
                     'max_atom': max_atom,
                     'max_weight': max(m.states[i]['weight'] for i in indices)})
    w = sum(row['mass']*row['H'] for row in rows)/m.DEN
    # Arbitrary strict target above the actual value; this checks the finite
    # theorem without pretending that the toy graph has Davis saturation.
    T = w + 0.375
    delta = T - w
    threshold = T - delta/2
    predicted_mass = delta/(2*T-delta)
    good = [row for row in rows if row['H'] <= threshold + 1e-12]
    actual_mass = sum(row['mass'] for row in good)/m.DEN
    assert actual_mass + 1e-12 >= predicted_mass
    for row in good:
        assert row['C'] + 1e-12 >= 2**(-threshold)
        # Gamma_o/p_o^2 = 1-C_o, so diagonal domination is necessary.
        assert 1-row['C'] <= 1-2**(-threshold)+1e-12
        assert row['max_atom'] + 1e-12 >= 2**(-threshold)
    section_mass = sum(row['max_weight'] for row in good)/m.DEN
    assert section_mass + 1e-12 >= predicted_mass*2**(-threshold)
    print(f'NECESSARY DIAGONAL CONTROL base={which}: outputs={len(rows)}')
    print(f'  w={w:.12g} bits, T={T:.12g}, delta={delta:.12g}')
    print(f'  entropy<={threshold:.12g} on genuine mass {actual_mass:.12g} >= {predicted_mass:.12g}')
    print(f'  every selected posterior has collision >= 2^(-threshold)={2**(-threshold):.12g}')
    print(f'  popular-witness transversal mass {section_mass:.12g} >= {predicted_mass*2**(-threshold):.12g}')

# Exact constants for the sharpest old profile at h=5/3.
# R=8/15, w_old=1/2, epsilon=1/30, so epsilon/(2R-epsilon)=1/31
# and R-epsilon/2=31/60.
from fractions import Fraction
h = Fraction(5,3)
R = 2*(h-1)**2/h
w_old = Fraction(1,2)
eps = R-w_old
assert R == Fraction(8,15)
assert eps == Fraction(1,30)
assert eps/(2*R-eps) == Fraction(1,31)
assert R-eps/2 == Fraction(31,60)
print('SHARPEST OLD PROFILE CONSTANTS: mass >= 1/31; collision exponent >= 31/60')
print('ALL NECESSARY-DIAGONAL CONTROLS PASS')
print('SCOPE: exact finite legal-chain controls, not an asymptotic Sat(h) realization.')
