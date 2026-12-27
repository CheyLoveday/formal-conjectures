#!/usr/bin/env python3
"""Finite exact checks for the anchored-dilation countermodel.

The asymptotic argument is in report.md. This script checks the finite
multiplicative templates and unique-factorization amplification. It is a
control, not a universal AP-cover lower-bound proof.
"""
from itertools import product
from math import prod
from sympy import factorint, primerange


def template(k: int, t: int):
    primes = list(primerange(2, k))  # primes p <= k-1
    V = {p: max((factorint(j).get(p, 0) for j in range(1, k)), default=0)
         for p in primes}
    T = [prod(p ** e for p, e in zip(primes, exponents))
         for exponents in product(range(t), repeat=len(primes))]
    Vbox = [prod(p ** f for p, f in zip(primes, exponents))
            for exponents in product(*(range(t + V[p]) for p in primes))]
    U = {j * d for j in range(1, k) for d in T}
    assert U <= set(Vbox)
    assert len(T) == t ** len(primes)
    assert len(U) <= prod(t + V[p] for p in primes)
    B = max(Vbox)
    assert max(U) <= B
    return T, U, B, V


def amplify(k: int, t: int, R: int):
    """Check prime amplification for one small instance."""
    T, U, B, V = template(k, t)
    Q = B + 1
    while len(list(primerange(B + 1, Q + 1))) < R:
        Q = max(Q + 1, 2 * Q)
    P = list(primerange(B + 1, Q + 1))[:R]
    D = {p * d for p in P for d in T}
    W = {p * u for p in P for u in U}
    assert len(D) == R * len(T)
    assert len(W) == R * len(U)
    assert W == {j * d for j in range(1, k) for d in D}
    A = {0} | W
    for d in D:
        assert all(j * d in A for j in range(k))
    return D, W, A, B, Q


def main():
    for k in (2, 3, 4, 5, 8):
        for t in (2, 3, 5):
            T, U, B, V = template(k, t)
            ratio_bound = prod((t + V[p]) / t for p in V)
            print(f"k={k} t={t} |T|={len(T)} |U|={len(U)} "
                  f"ratio={len(U)/len(T):.6f} box_bound={ratio_bound:.6f} B={B}")
    for k, t, R in ((3, 4, 3), (4, 3, 3), (5, 3, 2), (8, 2, 2)):
        D, W, A, B, Q = amplify(k, t, R)
        print(f"amplified k={k} t={t} R={R}: |D|={len(D)} "
              f"|W|/|D|={len(W)/len(D):.6f}, B={B}, Q={Q}; AP checks passed")


if __name__ == "__main__":
    main()
