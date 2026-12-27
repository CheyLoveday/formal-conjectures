#!/usr/bin/env python3
"""Exact controls for subextremal_structure.md.

The finite tests check the injection and graph axioms on small examples.
They are not universal proofs; the report contains the general arguments.
"""
from itertools import product
import math
import sympy as sp


def subset_masks(n):
    for mask in range(1, 1 << n):
        yield [i for i in range(n) if mask >> i & 1]


def weighted_sum_size_1d(indices, u, base):
    values = [base**i for i in indices]
    powers = [u**j for j in range(5)]
    sums = {
        sum(powers[j] * values[j] for j in range(5))
        for values in product(values, repeat=5)
    }
    return len(sums)


def weighted_sum_size_product(indices, u, base, n, arity):
    # indices select vectors in {base^i: 0 <= i < n}^arity.
    vectors = []
    for flat in indices:
        digits = []
        x = flat
        for _ in range(arity):
            digits.append(x % n)
            x //= n
        vectors.append(tuple(base**i for i in digits))
    powers = [u**j for j in range(5)]
    sums = set()
    for chosen in product(vectors, repeat=5):
        sums.add(tuple(
            sum(powers[j] * chosen[j][coordinate] for j in range(5))
            for coordinate in range(arity)
        ))
    return len(sums)


def check_injections():
    u, base, n = 2, 32, 4
    assert base == 1 + sum(u**j for j in range(5))
    tested = 0
    for indices in subset_masks(n):
        got = weighted_sum_size_1d(indices, u, base)
        assert got == len(indices)**5, (indices, got)
        tested += 1

    # Coordinatewise extension used for Cartesian graph powers.
    n = 2
    arity = 2
    for indices in subset_masks(n**arity):
        got = weighted_sum_size_product(indices, u, base, n, arity)
        assert got == len(indices)**5, (indices, got)
        tested += 1
    return tested


def check_graph():
    u, base, n, K = 2, 32, 3, 2
    lines = []
    for i in range(n):
        for k in range(K):
            direction = 1 + i + n*k
            intercept = base**i - u*direction
            lines.append((intercept, direction))
    assert len(lines) == n*K
    assert len({d for _, d in lines}) == len(lines)

    def projection(t):
        return {a + t*d for a, d in lines}

    assert projection(u) == {base**i for i in range(n)}
    for i in range(n):
        assert sum(a + u*d == base**i for a, d in lines) == K
    for t in range(-3, 5):
        assert len(projection(t)) <= len(lines)
    return len(lines)


def check_scalar_algebra():
    h = sp.symbols("h", real=True)
    F = h**3 - 4*h + 2
    a = 2*h - 2
    b = h*(2-h)/(h-1)
    assert sp.factor(a-b) == (3*h**2-6*h+2)/(h-1)
    assert sp.simplify(sp.factor(h*b-a) + F/(h-1)) == 0
    assert sp.expand(5*h-6*a) == 12-7*h

    h_star = 1 + 1/math.sqrt(3)
    alpha = 1.6751308705666462
    assert 1.5 < h_star < alpha < 12/7
    for x in (1.5, 1.55, h_star):
        av, bv = float(a.subs(h, x)), float(b.subs(h, x))
        assert 1 <= av <= bv
        assert av < 5
        assert av/bv < x  # genuine subextremality below alpha
    av, bv = float(a.subs(h, 1.5)), float(b.subs(h, 1.5))
    assert (av, bv, av/bv) == (1.0, 1.5, 2/3)
    return h_star


if __name__ == "__main__":
    tested = check_injections()
    graph_size = check_graph()
    h_star = check_scalar_algebra()
    print(f"base-digit injection: {tested} nonempty subsets passed (1D and product)")
    print(f"finite graph control: {graph_size} lines; distinct directions and fiber caps passed")
    print(f"scalar range: 3/2 <= h <= {h_star:.15f}; interpolation margin 12-7h")
    print("ALL CONTROLS PASSED (finite tests plus exact scalar identities)")
