#!/usr/bin/env python3
"""Exact adverse information control; NOT a full-chain counterexample."""
from collections import defaultdict
from math import log2
from fractions import Fraction

# X,D independent uniform bits, Z=X, Y=X xor D.
rows = []
for x in (0, 1):
    for d in (0, 1):
        rows.append((Fraction(1, 4), x, d, x, x ^ d))  # p,X,D,Z,Y


def entropy(function, given=lambda row: ()):
    groups = defaultdict(Fraction)
    for row in rows:
        groups[given(row)] += row[0]
    answer = 0.0
    for key, mass in groups.items():
        conditional = defaultdict(Fraction)
        for row in rows:
            if given(row) == key:
                conditional[function(row)] += row[0] / mass
        answer += float(mass) * -sum(float(p) * log2(float(p))
                                     for p in conditional.values() if p)
    return answer


def mi(f, g, given=lambda row: ()):
    return (entropy(f, given) + entropy(g, given)
            - entropy(lambda row: (f(row), g(row)), given))

X = lambda row: row[1]
D = lambda row: row[2]
Z = lambda row: row[3]
Y = lambda row: row[4]
unconditional = mi(Z, D)
conditional = mi(Z, D, Y)
interaction = mi(Z, X, D) - mi(Z, Y)
assert unconditional == 0.0
assert conditional == 1.0
assert interaction == 1.0
print("PASS exact XOR control: I(Z;D)=0 but I(Z;D|Y)=1 bit")
print("PASS identity: I(Z;X|D)-I(Z;Y)=1 bit")
print("SCOPE: adverse scalar control only; no graph, outer caps, q-maximality,")
print("       moving heights, direction uniqueness, or full recovery model")
