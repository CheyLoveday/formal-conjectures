"""Certify the last quartic case by interpolation of a fixed-size resultant."""
from fractions import Fraction as Q
from itertools import permutations
import json
from math import prod

COEFF = [12575949455360, -17993400582144, 13111030185984, -8538273742848,
         5105574899712, -2043214709760, 465871560000, -58579488000,
         5161860000, -332750000, 12478125]


def at(c, a):
    h = 25-11*c*c
    u = Q(-5*a-72, 11)
    v = 450-72*c-10*a*u
    b = (2*a*u-90)*h+5*v
    f = 121*(3*c*a*v-3*c*b*u-9*c*c*h-9*h+240*c*h)
    g = 121*(-2*a*h*h-4*c*b*v-10*c*c*u*h*h-180*c*h*h)
    assert f.denominator == g.denominator == 1
    return int(f), int(g)


def interpolate(vals):
    # Newton forward differences at 0,1,...,n. Return descending coefficients.
    res, basis = [Q(0)]*len(vals), [Q(1)]
    for i in range(len(vals)):
        for j, val in enumerate(basis):
            res[j] += vals[0]*val
        basis = [(a-i*b)/(i+1) for a,b in zip([Q(0)]+basis, basis+[Q(0)])]
        vals = [b-a for a,b in zip(vals, vals[1:])]
    assert all(v.denominator == 1 for v in res)
    return [int(v) for v in res[::-1]]


def result(c):
    f, g = zip(*(at(c, a) for a in range(5)))
    rows = []
    for p, n in ((interpolate(f[:4]), 4), (interpolate(g), 3)):
        rows.extend([0]*i + p + [0]*(n-1-i) for i in range(n))
    det = 0
    for perm in permutations(range(7)):
        term = prod(row[j] for row, j in zip(rows, perm))
        if term:
            parity = sum(x > y for i,x in enumerate(perm) for y in perm[i+1:])
            det += (-1)**parity * term
    return det


def check():
    # The c degree is at most 4*4 + 3*6 = 34.
    for c in range(35):
        pal = sum(z*c**(10-i)*(c*c+1)**i for i,z in enumerate(COEFF))
        assert result(c) == -86815346805000000*c**3*(11*c*c-25)**4*pal
    residues = [sum(z*t**i for i,z in enumerate(COEFF))%13 for t in range(13)]
    assert COEFF[-1]%13 and 0 not in residues
    return dict(samples=35, trace_polynomial_ascending=COEFF, values_mod_13=residues)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    print(json.dumps(check(), indent=2))
