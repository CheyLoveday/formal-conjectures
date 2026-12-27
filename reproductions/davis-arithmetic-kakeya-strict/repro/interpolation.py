#!/usr/bin/env python3
"""Independent exact finite control for six-evaluation recovery on G^5."""
from itertools import product
from fractions import Fraction

# Four lines with distinct directions, in one rational coordinate.
G = [(Fraction(d*d + 1), Fraction(d)) for d in range(4)]
T = [Fraction(i) for i in range(6)]

def evaluate(lines, t):
    # sum_j t^j (a_j + t d_j)
    total = Fraction(0)
    for j, (a, d) in enumerate(lines):
        total += t**j * (a + t*d)
    return total

seen = {}
for lines in product(G, repeat=5):
    values = tuple(evaluate(lines, t) for t in T)
    assert values not in seen, (values, seen[values], lines)
    seen[values] = lines
assert len(seen) == len(G)**5 == 1024
print('PASS exact six-evaluation injection: 1024/1024 inputs have distinct output tuples')
print('Expected unique inputs: 1024; observed unique inputs:', len(seen))
