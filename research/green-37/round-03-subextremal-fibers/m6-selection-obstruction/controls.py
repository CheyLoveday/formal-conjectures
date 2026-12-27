#!/usr/bin/env python3
"""Exact and finite controls for selection_obstruction.md.

The SymPy checks are exact algebra. The small cyclic model checks only the
biregular sampling identities; it is not evidence for the asymptotic theorem.
"""

import random
from collections import Counter

import sympy as sp

h = sp.Rational(8, 5)
a = 2 * h - 2
b = 1 + 1 / (h - 1) - h
F = h**3 - 4 * h + 2
gamma = sp.Rational(16, 9)
c0 = h / gamma

assert a == sp.Rational(6, 5)
assert b == sp.Rational(16, 15)
assert F == sp.Rational(-38, 125) and F < 0
assert a / h == sp.Rational(3, 4)
assert b - a / h == sp.Rational(19, 60)
assert h * b - a == sp.Rational(38, 75)
assert b > 1
assert gamma > h
assert c0 == sp.Rational(9, 10)
assert c0 - a / h == sp.Rational(3, 20)
assert a - 1 == sp.Rational(1, 5) > 0

# If an extremal piece has scale exponent e and r has entropy c >= c0,
# h*e <= e + a-c and c >= c0 give e <= e_max and size <= piece_size.
e_max = (a - c0) / (h - 1)
piece_size = h * e_max
assert e_max == sp.Rational(1, 2)
assert piece_size == sp.Rational(4, 5)
assert piece_size < a

full_cover_deficit = a - piece_size
outer_cover_deficit = 1 - piece_size
best_union_exponent = piece_size + 5 * outer_cover_deficit
interpolation_threshold = 5 * h / 6
assert full_cover_deficit == sp.Rational(2, 5)
assert outer_cover_deficit == sp.Rational(1, 5)
assert best_union_exponent == sp.Rational(9, 5)
assert interpolation_threshold == sp.Rational(4, 3)
assert best_union_exponent - interpolation_threshold == sp.Rational(7, 15)
assert 5 * h - 6 * a == sp.Rational(4, 5)
assert 5 * h - 6 * best_union_exponent == sp.Rational(-14, 5)

# For varying piece-size exponent s <= piece_size, outer coverage requires
# delta+s >= 1. The generous mixed-sum counting exponent 5*delta+s is
# minimized at delta=1-s and at the largest allowed s.
s = sp.symbols("s", real=True)
assert sp.expand(5 * (1 - s) + s) == 5 - 4 * s
assert 5 - 4 * piece_size == best_union_exponent

print("Exact below-cubic controls")
print(f"h={h}, a={a}, b={b}, F(h)={F}")
print(f"a/h={a/h}, b-a/h={b-a/h}, hb-a={h*b-a}")
print(f"gamma={gamma}, guaranteed outer projection entropy c0={c0}")
print(f"uniform projection gap c0-a/h={c0-a/h}")
print(f"piece scale<={e_max}, piece size<={piece_size}")
print(f"full-cover deficit={full_cover_deficit}, outer-cover deficit={outer_cover_deficit}")
print(f"best generous union exponent={best_union_exponent}")
print(f"5h/6={interpolation_threshold}, adverse gap={best_union_exponent-interpolation_threshold}")
print(f"interpolation signs: 5h-6a={5*h-6*a}, 5h-6*(union)={5*h-6*best_union_exponent}")


def check_cyclic_model(X=3, n=12, Q=5, k=2, seed=20261223):
    """Check row/column degrees and the abstract linear-form entropy pattern."""
    rng = random.Random(seed)
    R = Q * n
    offsets = [sorted(rng.sample(range(n), k)) for _ in range(X)]
    lines = [(x, j) for x in range(X) for j in range(n)]
    degree = Counter()
    rows = []
    for y in range(R):
        row = [
            (x, j)
            for x in range(X)
            for j in range(n)
            if (j - y) % n in offsets[x]
        ]
        assert len(row) == X * k
        assert Counter(x for x, _ in row) == Counter({x: k for x in range(X)})
        degree.update(row)
        rows.append(row)

    assert sum(map(len, rows)) == R * X * k
    assert set(degree) == set(lines)
    assert all(degree[line] == Q * k for line in lines)
    assert R * X * k == (X * n) * (Q * k)

    # X is uniform on {0,...,X-1} independently of uniform Y on Z_R.
    # For D=Y-X and integer lambda, D+lambda*X=Y+(lambda-1)*X is uniform.
    for lam in (-3, -1, 1, 2, 4):
        values = Counter(
            (y + (lam - 1) * x) % R
            for y in range(R)
            for x in range(X)
        )
        assert len(values) == R
        assert all(values[z] == X for z in range(R))

    print(
        "Finite cyclic control: "
        f"R={R}, lines={len(lines)}, row size={X*k}, column degree={Q*k}; "
        "all degree and integer-linear-form checks passed"
    )


check_cyclic_model()
print("All controls passed.")
