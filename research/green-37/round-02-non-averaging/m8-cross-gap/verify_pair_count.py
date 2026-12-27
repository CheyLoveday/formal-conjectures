#!/usr/bin/env python3
"""Exhaustive/random controls for the cross-gap AP-cover pair lemmas.

These are finite checks of the proved injectivity statements, not an
asymptotic proof of Green's Problem 37.
"""

from itertools import product
from math import ceil, comb, gcd
from random import Random


def make_cover(n, k, starts):
    a = {d: starts[d - 1] for d in range(1, n + 1)}
    A = {a[d] + j * d for d in a for j in range(k)}
    return a, A


def band_pairs(n, k, a):
    pairs = set()
    expected = 0
    for g in range(1, k):
        ds = [d for d in range(1, n + 1) if g * d > (g - 1) * n]
        assert len(ds) == ceil(n / g)
        expected += (k - g) * len(ds)
        for d in ds:
            assert (g - 1) * n < g * d <= g * n
            for j in range(k - g):
                pair = (a[d] + j * d, a[d] + (j + g) * d)
                assert pair not in pairs
                pairs.add(pair)
    assert len(pairs) == expected
    return pairs, expected


def primes_up_to(n):
    sieve = [True] * (n + 1)
    if n >= 0:
        sieve[0] = False
    if n >= 1:
        sieve[1] = False
    for p in range(2, n + 1):
        if sieve[p]:
            for q in range(p * p, n + 1, p):
                sieve[q] = False
    return [p for p in range(2, n + 1) if sieve[p]]


def rough_pairs(n, k, a):
    primes = primes_up_to(k - 1)
    ds = [d for d in range(1, n + 1) if all(d % p for p in primes)]
    pairs = set()
    for g in range(1, k):
        for d in ds:
            for j in range(k - g):
                pair = (a[d] + j * d, a[d] + (j + g) * d)
                # gd determines its (k-1)-smooth part g and rough part d.
                assert pair not in pairs
                pairs.add(pair)
    expected = len(ds) * k * (k - 1) // 2
    assert len(pairs) == expected
    return pairs, expected


def priority_pairs(n, k, a):
    # g_min(delta), or None when there is no admissible representation.
    g_min = {}
    for delta in range(1, (k - 1) * n + 1):
        for g in range(1, k):
            if delta % g == 0 and delta // g <= n:
                g_min[delta] = g
                break
    expected = sum(k - g for g in g_min.values())
    pairs = set()
    for delta, g in g_min.items():
        d = delta // g
        for j in range(k - g):
            pair = (a[d] + j * d, a[d] + (j + g) * d)
            assert pair[1] - pair[0] == delta
            assert pair not in pairs
            pairs.add(pair)
    assert len(pairs) == expected
    return pairs, expected, g_min


def check_instance(n, k, starts):
    a, A = make_cover(n, k, starts)
    bp, be = band_pairs(n, k, a)
    rp, re = rough_pairs(n, k, a)
    pp, pe, _ = priority_pairs(n, k, a)
    assert bp <= pp
    assert be <= pe
    assert all(x < y and x in A and y in A for x, y in pp | rp)
    assert be >= n * (k * sum(1 / g for g in range(1, k)) - k + 1) - 1e-9
    assert comb(len(A), 2) >= max(pe, re)
    return len(A), be, pe, re


def main():
    # Every choice of starts in a small box for small N,k.
    tested = 0
    for n in range(1, 5):
        for k in range(2, 5):
            for starts in product(range(-2, 3), repeat=n):
                check_instance(n, k, starts)
                tested += 1

    # Larger random controls, including negative and nonmonotone starts.
    rng = Random(3701097)
    for k in range(2, 12):
        for n in (1, 2, 3, 7, 15, 31, 100):
            for _ in range(20):
                starts = [rng.randrange(-200, 201) for _ in range(n)]
                check_instance(n, k, starts)
                tested += 1

    # Printed coefficients are exact controls for the harmonic corollary.
    for k in range(2, 8):
        coeff = k * sum(1 / g for g in range(1, k)) - k + 1
        print(f"k={k}: harmonic pair coefficient = {coeff:.12f}")
    print(f"PASS: {tested} selected-AP instances; band, rough, and priority counts exact")


if __name__ == "__main__":
    main()
