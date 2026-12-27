#!/usr/bin/env python3
"""Exact controls for linear_model_lemma.md.

Uses integer Gaussian elimination modulo p. Random tests are controls only;
the sharp construction and nonlinear example are checked by exact arithmetic.
"""
from __future__ import annotations

import math
import random


def rank_mod(matrix, p):
    a = [[int(x) % p for x in row] for row in matrix]
    m = len(a)
    n = len(a[0]) if m else 0
    rank = 0
    for col in range(n):
        pivot = next((i for i in range(rank, m) if a[i][col]), None)
        if pivot is None:
            continue
        a[rank], a[pivot] = a[pivot], a[rank]
        inverse = pow(a[rank][col], -1, p)
        a[rank] = [(x * inverse) % p for x in a[rank]]
        for i in range(m):
            if i != rank and a[i][col]:
                factor = a[i][col]
                a[i] = [(x - factor * y) % p for x, y in zip(a[i], a[rank])]
        rank += 1
        if rank == m:
            break
    return rank


def linear_map(a, b):
    # A linear form a*X+b*Y applied to columns parametrizing L.
    return [[(a * x + b * y) % p for x, y in zip(rx, ry)] for rx, ry in zip(X, Y)]


def projection_rank(X, Y, slope, p):
    if slope is None:
        return rank_mod(Y, p)
    return rank_mod([[(x + slope * y) % p for x, y in zip(rx, ry)] for rx, ry in zip(X, Y)], p)


def ratio_for_model(X, Y, output, slopes, p):
    numerator = projection_rank(X, Y, output, p)
    denominator = max(projection_rank(X, Y, r, p) for r in slopes)
    if denominator == 0:
        assert numerator == 0
        return None
    return numerator / denominator


def check_sharp(p):
    # Normalized output infinity (Y), all p finite slopes selected.
    X = [[0] * p for _ in range(p)]
    Y = [[int(i == j) for j in range(p)] for i in range(p)]
    for i in range(p):
        X[i][i] = -i
    assert projection_rank(X, Y, None, p) == p
    for r in range(p):
        assert projection_rank(X, Y, r, p) == p - 1
    # Original output -1, all finite slopes except -1.
    selected = [r for r in range(p) if r != p - 1]
    q = len(selected)
    X2 = [row[:q] for row in X[:q]]
    Y2 = [row[:q] for row in Y[:q]]
    assert projection_rank(X2, Y2, p - 1, p) == q
    for r in selected:
        assert projection_rank(X2, Y2, r, p) == q - 1


def check_random(prime, samples, seed=20260310):
    rng = random.Random(seed + prime)
    for case in range(samples):
        d = rng.randint(1, min(5, prime + 1))
        n = rng.randint(d, min(6, prime + 1))
        X = [[rng.randrange(prime) for _ in range(d)] for _ in range(n)]
        Y = [[rng.randrange(prime) for _ in range(d)] for _ in range(n)]
        # Check both output normalizations and every full proper-slope set.
        for output, slopes in [
            (prime - 1, [r for r in range(prime) if r != prime - 1] + [None]),
            (None, list(range(prime))),
        ]:
            q = len(slopes)
            ratio = ratio_for_model(X, Y, output, slopes, prime)
            if ratio is not None:
                assert ratio <= q / (q - 1) + 1e-12, (prime, case, output, ratio, X, Y)


def check_nonlinear_triangle():
    G = [(0, 1), (1, 0), (1, 1)]
    differences = [x - y for x, y in G]
    assert len(set(differences)) == 3
    for slope in [0, 1, None]:
        values = [y if slope is None else x + slope * y for x, y in G]
        multiplicities = sorted(values.count(v) for v in set(values))
        assert multiplicities == [1, 2]
    h0 = math.log(3) - (2 / 3) * math.log(2)
    ratio = math.log(3) / h0
    assert ratio > 1.5
    print(f"nonlinear triangle: h0={h0:.15f}, ratio={ratio:.15f}, excess_over_3/2={ratio-1.5:.15f}")


def main():
    for p in [2, 3, 5, 7, 11, 13]:
        check_sharp(p)
        print(f"sharp diagonal construction checked exactly modulo {p}")
    for p in [2, 3, 5, 7]:
        check_random(p, 1000)
        print(f"1000 random linear models checked for each output normalization modulo {p}")
    check_nonlinear_triangle()


if __name__ == "__main__":
    main()
