#!/usr/bin/env python3
"""Lead countercontrol for the m14 engine's x_r/K_r weighting scope.

Directly enumerates the p=3 lift with exact Fraction walk masses.  It shows
that the genuine Z marginal equals the uniform-A marginal, but differs from
the engine's unweighted-walk-count histogram.  Thus x_r/K_r are excluded from
the scoped acceptance; the mass-weighted H(U|O), H(O), w_r and T_r are not.
"""
from collections import defaultdict
from fractions import Fraction
from math import log

p = 3
G = [(l, m, n, a, b) for l in range(p) for m in range(p)
     for n in range(p) for a in range(p) for b in range(p)]
N = len(G)

def P0(g):
    l, m, n, a, b = g
    return (2*l, m, n)

def P1(g):
    l, m, n, a, b = g
    return (a, b, l+a*m+b*n)

def P2(g):
    l, m, n, a, b = g
    return (2*a, 2*b, 2*(a*m+b*n), -m, -n)

f0, f1 = defaultdict(list), defaultdict(list)
for i, g in enumerate(G):
    f0[P0(g)].append(i)
    f1[P1(g)].append(i)

z_count, z_mass = defaultdict(Fraction), defaultdict(Fraction)
total = Fraction(0)
walks = 0
for B in G:
    d0, d1 = len(f0[P0(B)]), len(f1[P1(B)])
    for ia in f0[P0(B)]:
        z = P2(G[ia])
        for _ in f1[P1(B)]:
            w = Fraction(1, N*d0*d1)
            z_count[z] += 1
            z_mass[z] += w
            total += w
            walks += 1
assert total == 1

def H(dist):
    return -sum(float(p)*log(float(p)) for p in dist.values())

za = defaultdict(Fraction)
for g in G:
    za[P2(g)] += Fraction(1, N)
count_dist = {z: Fraction(n, walks) for z, n in z_count.items()}
print("walks", walks, "mass total", total)
print("H(Z) from genuine walk mass = H(Z) from uniform A =", H(z_mass), H(za))
print("H(Z) from unweighted walk counts =", H(count_dist))
print("absolute defect =", abs(H(z_mass)-H(count_dist)))
print("mass histogram equals uniform-A histogram:", z_mass == za)
print("count histogram equals uniform-A histogram:",
      all(z_count[z] == za[z]*walks for z in za))
assert z_mass == za
assert z_mass != count_dist
