#!/usr/bin/env python3
"""Exact finite controls for the collision identity and averaging bottleneck."""
from fractions import Fraction
from itertools import combinations

P = 5
# One line per direction d; a nonlinear intercept law makes the control non-pencil.
lines = [(d, (d * d + 2) % P) for d in range(P)]  # (direction, intercept)
weights = [Fraction(i + 1, 15) for i in range(P)]  # nonuniform law, sums to 1
assert sum(weights) == 1
assert len({d for d, _ in lines}) == P


def projection(line, r):
    d, intercept = line
    return (intercept + r * d) % P


def collision(r):
    return sum((weights[i] * weights[j]
                for i in range(P) for j in range(P)
                if projection(lines[i], r) == projection(lines[j], r)),
               Fraction(0))


def offdiagonal_union(parameters):
    total = Fraction(0)
    for i, j in combinations(range(P), 2):
        mass = 2 * weights[i] * weights[j]
        if any(projection(lines[i], r) == projection(lines[j], r)
               for r in parameters):
            total += mass
    return total


delta = sum(w * w for w in weights)
subsets = [(), (0,), (1, 3), tuple(range(P))]
for parameters in subsets:
    lhs = sum((collision(r) - delta for r in parameters), Fraction(0))
    rhs = offdiagonal_union(parameters)
    assert lhs == rhs, (parameters, lhs, rhs)
    assert 0 <= lhs <= 1
    print(f"R={parameters}: sum(C_r-Delta)={lhs}, off-diagonal union={rhs}")
assert sum((collision(r) - delta for r in range(P)), Fraction(0)) == 1 - delta

# Scalar averaging control only: n bad slopes have value 1, the rest tau.
# Its average tends to tau while the number of bad slopes tends to infinity.
tau = Fraction(4, 5)
for n in (4, 9, 16):
    N = n * n
    k = n
    epsilon = (1 - tau) * Fraction(k, N)
    average = tau + epsilon
    assert average == (Fraction(k) + (N - k) * tau) / N
    print(f"scalar N={N}, bad={k}, average={average}, excess={epsilon}, N*excess={N * epsilon}")
print("PASS: exact collision identities; scalar average control is not a graph realization")
