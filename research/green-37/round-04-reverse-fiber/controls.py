#!/usr/bin/env python3
"""Finite controls for the reverse-fiber information identities."""
from fractions import Fraction as F
from math import log2
from random import Random
import sympy as sp


def H(rows, keys):
    counts = {}
    for row in rows:
        key = tuple(row[k] for k in keys)
        counts[key] = counts.get(key, 0) + 1
    total = F(len(rows))
    return -sum((F(n)/total) * F(log2(F(n)/total)) for n in counts.values())


def I(rows, a, b):
    return H(rows, a) + H(rows, b) - H(rows, a+b)


def conditional_I(rows, z, d, y):
    # I(Z;D|Y) = H(D|Y)-H(D|Z,Y).
    return (H(rows, d+y) - H(rows, y)) - (H(rows, z+d+y) - H(rows, z+y))


# Random finite distribution checks of I(Z;D|Y)=H(D|Y)-H(D|Z,Y)
# and I(Z;D|Y)=I(Z;D)+I(Z;X|D)-I(Z;Y).
rng = Random(404)
rows = []
for _ in range(64):
    rows.append((rng.randrange(3), rng.randrange(3), rng.randrange(3)))
# columns Z,X,D,Y, with Y=X+D mod 3 (c=1).
rows = [(z, x, d, (x+d) % 3) for z, x, d in rows]
lhs = conditional_I(rows, [0], [2], [3])
direct = H(rows, [2, 3]) - H(rows, [3]) - (H(rows, [0, 2, 3]) - H(rows, [0, 3]))
assert lhs == direct
identity = (I(rows, [0], [2]) + conditional_I(rows, [0], [1], [2]) - I(rows, [0], [3]))
# conditional_I with roles Z=D? Use the explicit formula directly instead.
interaction = H(rows, [0, 2]) + H(rows, [1, 2]) - H(rows, [0, 1, 2]) - H(rows, [2]) - I(rows, [0], [3])
assert lhs == I(rows, [0], [2]) + interaction
print('random finite conditional-information identities: PASS')

# Exact XOR counterexample: X,D independent fair bits, Z=X, Y=X xor D.
xor_rows = [(x, x, d, x ^ d) for x in (0, 1) for d in (0, 1)]
unconditional = I(xor_rows, [0], [2])
conditional = conditional_I(xor_rows, [0], [2], [3])
assert unconditional == 0 and conditional == 1
assert H(xor_rows, [2, 3]) - H(xor_rows, [3]) == 1
assert H(xor_rows, [0, 2, 3]) - H(xor_rows, [0, 3]) == 0
print('XOR counterexample: I(Z;D)=0 but I(Z;D|Y)=1: PASS')

h = sp.symbols('h', positive=True)
R = 2*(h-1)**2/h
assert sp.factor((1-R)*h - (-2*h**2+5*h-2)) == 0
assert sp.factor(-2*h**2+5*h-2 + (2*h-1)*(h-2)) == 0
print('endpoint: 1-R = -(2h-1)(h-2)/h >= 0 for 1<h<2: PASS')
