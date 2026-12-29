#!/usr/bin/env python3
"""Exact six-line shadow control for the legal max-atom degree formula.

This is a bounded countercontrol, not a Sat(h) realization or an asymptotic
computation.  All masses and posterior weights use Fraction arithmetic.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import floor, log2

G = [(-3, 0), (-3, 4), (-2, 1), (3, 2), (3, 3), (3, 5)]
N = len(G)
s, v, u, r, c = map(F, (0, 1, 2, 3, 1))
lam = c * (r - s) / (r - u)


def P(t, g):
    a, d = g
    return F(a) + t * F(d)


def floor_log2(n):
    assert n >= 1
    return n.bit_length() - 1


deg_s = {g: sum(P(s, h) == P(s, g) for h in G) for g in G}
deg_v = {g: sum(P(v, h) == P(v, g) for h in G) for g in G}
assert len({g[1] for g in G}) == N  # direction uniqueness

walks = []
for b in G:
    for a in G:
        if P(s, a) != P(s, b):
            continue
        for cc in G:
            if P(v, cc) != P(v, b):
                continue
            ds, dv = deg_s[b], deg_v[b]
            mass = F(1, N * ds * dv)
            U = P(s, a)
            V = P(v, b)
            D = F(cc[1])
            X = P(u, a)
            Y = X + c * D
            Z = P(r, a)
            W = U + lam * D
            walks.append({
                "A": a, "B": b, "C": cc, "mass": mass,
                "degs": (ds, dv), "degree_product": ds * dv,
                "J": (floor_log2(ds), floor_log2(dv)),
                "U": U, "V": V, "D": D, "X": X, "Y": Y,
                "Z": Z, "W": W, "O": (Z, W),
            })

assert sum((w["mass"] for w in walks), F(0)) == 1
assert all(P(s, w["A"]) == P(s, w["B"]) for w in walks)
assert all(P(v, w["C"]) == P(v, w["B"]) for w in walks)
# Mandatory affine recovery (W,Y) -> Z and the genuine-mass normalization.
alpha = (u - s) / (r - s)
beta = (r - u) / (r - s)
assert alpha != 0 and beta != 0 and r != u
for w in walks:
    assert w["Y"] == alpha * w["Z"] + beta * w["W"]
    assert w["Z"] == (w["Y"] - beta * w["W"]) / alpha

by_o = defaultdict(list)
by_oj = defaultdict(list)
for w in walks:
    by_o[w["O"]].append(w)
    by_oj[(w["O"], w["J"])].append(w)

T = F(0)
T_typo_max_degree = F(0)
EC = F(0)
for o, fibre in by_o.items():
    p = sum((w["mass"] for w in fibre), F(0))
    assert p > 0
    max_mass = max(w["mass"] for w in fibre)
    min_degree = min(w["degree_product"] for w in fibre)
    max_degree = max(w["degree_product"] for w in fibre)
    assert max_mass == F(1, N * min_degree)
    T += max_mass
    T_typo_max_degree += F(1, N * max_degree)
    EC += sum((w["mass"] ** 2 for w in fibre), F(0)) / p

T_J = F(0)
for (o, j), fibre in by_oj.items():
    p = sum((w["mass"] for w in fibre), F(0))
    T_J += max(w["mass"] for w in fibre)
    L = len(fibre)
    for w in fibre:
        pi = w["mass"] / p
        # Mandatory full-J bracket: |L_J| pi in (1/4,4), not [1/2,2].
        assert F(1, 4) < L * pi < 4

assert T * T <= EC <= T
assert T <= T_J

# The exhibited output O=(Z,W)=(9,9), equivalently (Z,Y)=(9,9).
key = (F(9), F(9))
fibre = by_o[key]
assert len(fibre) == 2
assert {w["degree_product"] for w in fibre} == {2, 3}
assert {w["mass"] for w in fibre} == {F(1, 12), F(1, 18)}
assert {w["J"] for w in fibre} == {(1, 0)}
assert all(w["Y"] == 9 for w in fibre)
p = sum((w["mass"] for w in fibre), F(0))
posteriors = sorted((w["mass"] / p for w in fibre), reverse=True)
assert posteriors == [F(3, 5), F(2, 5)]
correct_contribution = max(w["mass"] for w in fibre)
typo_contribution = F(1, N * max(w["degree_product"] for w in fibre))
assert correct_contribution == F(1, 12)
assert typo_contribution == F(1, 18)
assert correct_contribution != typo_contribution

print("graph lines:", N, "genuine walks:", len(walks))
print("exhibited output (Z,W)=(Z,Y)=(9,9)")
print("degree products:", sorted(w["degree_product"] for w in fibre))
print("walk masses:", sorted((str(w["mass"]) for w in fibre)))
print("full-J bin:", fibre[0]["J"], "L:", len(fibre))
print("full-J posterior:", [str(x) for x in posteriors])
print("correct max-atom contribution (min degree):", correct_contribution)
print("erroneous max-degree contribution:", typo_contribution)
print("T_r exact:", T, " T_r^(J) exact:", T_J, " E[C] exact:", EC)
print("erroneous all-output max-degree sum:", T_typo_max_degree)
print("guard checks: T_r^2 <= E[C] <= T_r and T_r <= T_r^(J): PASS")
print("full-J bracket (1/4,4) on every occurring cell: PASS")
print("EXACT SHADOW COUNTERCONTROL PASS (bounded finite control only)")
