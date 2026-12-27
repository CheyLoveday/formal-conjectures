#!/usr/bin/env python3
"""Exact finite graph/probability controls for the coset-transport audit.

The model is G={(Lx,x): x in F_p^3}, L=diag(0,-1,-2). Every probability
assertion is checked by integer multiplicities. Logs are used only to print
diagnostics; PASS assertions themselves are exact integer or Fraction tests.
"""
from __future__ import annotations

import argparse
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product

Vec = tuple[int, int, int]


def add(x: Vec, y: Vec, p: int) -> Vec:
    return tuple((a + b) % p for a, b in zip(x, y))  # type: ignore[return-value]


def sub(x: Vec, y: Vec, p: int) -> Vec:
    return tuple((a - b) % p for a, b in zip(x, y))  # type: ignore[return-value]


def scale(k: int, x: Vec, p: int) -> Vec:
    return tuple((k * a) % p for a in x)  # type: ignore[return-value]


def run(p: int) -> None:
    if p < 5 or p % 2 == 0:
        raise ValueError("use an odd prime >= 5 (so 0,1,2 and 1/2 are distinct)")
    vectors = list(product(range(p), repeat=3))

    # A line is (intercept,direction)=(Lx,x). P_t(a,d)=a+t*d.
    def L(x: Vec) -> Vec:
        return (0, -x[1] % p, -2 * x[2] % p)

    def direction(x: Vec) -> Vec:
        return x

    def P(t: int, x: Vec) -> Vec:
        return add(L(x), scale(t, x, p), p)

    lines = {(L(x), direction(x)): x for x in vectors}
    assert len(lines) == p**3
    assert len({d for _, d in lines}) == p**3
    assert {x for _, x in lines.items()} == set(vectors)
    for t, size in ((0, p**2), (1, p**2), (2, p**2)):
        assert len({P(t, x) for x in vectors}) == size
    assert len({P(3, x) for x in vectors}) == p**3  # global outer cap fails at t=3

    s, u, v, r, c = 0, 1, 2, 2, 1
    lam = 2  # c*(r-s)/(r-u)=2 in every characteristic != 2
    inv2 = (p + 1) // 2

    # Independent coordinates of the genuine chain. B is uniform; given B,
    # A and C are uniform and independent in the P_0 and P_2 joining fibers.
    chains = []
    for b1, b2, b3, a1, c3 in product(range(p), repeat=5):
        B = (b1, b2, b3)
        A = (a1, b2, b3)
        C = (b1, b2, c3)
        assert P(s, A) == P(s, B)
        assert P(v, C) == P(v, B)
        chains.append((A, B, C))
    assert len(chains) == p**5
    by_B = defaultdict(list)
    for A, B, C in chains:
        by_B[B].append((A, C))
    assert len(by_B) == p**3
    for B, pairs in by_B.items():
        assert len(pairs) == p**2
        a_set = {A for A, _ in pairs}
        c_set = {C for _, C in pairs}
        assert len(a_set) == len(c_set) == p
        assert set(pairs) == set(product(a_set, c_set))

    def X_of(A: Vec) -> Vec:
        return P(u, A)

    def D_of(C: Vec) -> Vec:
        return direction(C)

    def Y_of(A: Vec, C: Vec) -> Vec:
        return add(X_of(A), scale(c, D_of(C), p), p)

    def Z_of(A: Vec) -> Vec:
        return P(r, A)

    def W_of(B: Vec, C: Vec) -> Vec:
        return add(P(s, B), scale(lam, D_of(C), p), p)

    def counts(fn):
        return Counter(fn(A, B, C) for A, B, C in chains)

    def is_uniform(count: Counter, image_size: int, fiber_size: int) -> bool:
        return len(count) == image_size and set(count.values()) == {fiber_size}

    x_count = counts(lambda A, B, C: X_of(A))
    d_count = counts(lambda A, B, C: D_of(C))
    y_count = counts(lambda A, B, C: Y_of(A, C))
    xd_count = counts(lambda A, B, C: (X_of(A), D_of(C)))
    ad_count = counts(lambda A, B, C: (A, D_of(C)))
    xv_count = counts(lambda A, B, C: (X_of(A), P(v, B)))
    abc_count = counts(lambda A, B, C: (A, B, C))
    ay_count = counts(lambda A, B, C: (A, Y_of(A, C)))
    a_count = counts(lambda A, B, C: A)

    assert is_uniform(x_count, p**2, p**3)
    assert is_uniform(d_count, p**3, p**2)
    assert is_uniform(y_count, p**3, p**2)
    assert is_uniform(xd_count, p**5, 1)
    assert is_uniform(xv_count, p**4, p)
    assert is_uniform(abc_count, p**5, 1)
    assert is_uniform(ay_count, p**5, 1)
    assert is_uniform(ad_count, p**5, 1)

    # X,D have full product support; A,D do not. This directly rejects the
    # erroneous product assertion when the coset label T is trivial.
    assert set(xd_count) == set(product(set(x_count), set(d_count)))
    assert set(ad_count) != set(product(set(a_count), set(d_count)))

    # Every restricted sum D+lambda X is uniform on F_p^3, including lambda=0.
    for ell in range(p):
        ell_count = counts(lambda A, B, C, ell=ell: add(D_of(C), scale(ell, X_of(A), p), p))
        assert is_uniform(ell_count, p**3, p**2), ell

    # Recovery maps and projective W/Y equivalence. Each decoder is written
    # out explicitly; no assertion is hidden in a comment or entropy identity.
    for A, B, C in chains:
        X, D, Y, Z, W = X_of(A), D_of(C), Y_of(A, C), Z_of(A), W_of(B, C)
        U, V = P(s, A), P(v, C)
        assert D == sub(Y, X, p)                       # (X,Y) -> D
        assert C == D                                  # direction recovery
        assert P(s, A) == P(s, B) and P(v, C) == P(v, B)
        # (A,Y) -> (A,B,C).
        b1_rec = (Y[0] - A[0]) % p
        b2_rec = Y[1]
        b3_rec = A[2]
        c3_rec = (Y[2] + b3_rec) % p
        assert (b1_rec, b2_rec, b3_rec) == B
        assert (b1_rec, b2_rec, c3_rec) == C
        # (Z,X) -> A and (U,Z) -> A.
        a_from_zx = (inv2 * Z[0] % p, Z[1], -X[2] % p)
        a_from_uz = (inv2 * Z[0] % p, Z[1], -inv2 * U[2] % p)
        assert a_from_zx == A == a_from_uz
        # (U,W) -> (B,C), and (B,W) -> C.
        d_from_uw = scale(inv2, sub(W, U, p), p)
        assert d_from_uw == D == scale(inv2, sub(W, P(s, B), p), p)
        c_from_uw = d_from_uw
        v_rec = P(v, c_from_uw)
        b_from_uw = (inv2 * v_rec[0] % p, -U[1] % p, -inv2 * U[2] % p)
        assert c_from_uw == C and b_from_uw == B
        # (A,W) recovers the same full chain through D and Y.
        y_from_aw = add(X, scale(c, d_from_uw, p), p)
        assert y_from_aw == Y
        # (Z,Y) <-> (Z,W), with alpha=beta=1/2 and lambda=2.
        assert Z == P(r, A)
        assert add(scale(inv2, Z, p), scale(inv2, W, p), p) == Y
        assert W == sub(scale(2, Y, p), Z, p)
        assert Z == sub(scale(2, Y, p), W, p)  # (W,Y) -> Z
        assert W == W_of(B, C)
        assert X == add(scale(inv2, Z, p), scale(inv2, U, p), p)

    # Two genuinely distinct base lines in every output fiber. Every (Z,Y)
    # output has p legal candidates and a uniform genuine posterior.
    output = defaultdict(list)
    for A, B, C in chains:
        output[(Z_of(A), Y_of(A, C))].append((A, B, C))
    assert len(output) == p**4
    assert {len(vs) for vs in output.values()} == {p}
    for (Z, Y), candidates in output.items():
        assert len({A for A, _, _ in candidates}) == p
        assert len({P(s, A) for A, _, _ in candidates}) == p
        assert Fraction(1, p**5) / Fraction(1, p**4) == Fraction(1, p)
        for A, B, C in candidates:
            assert Z_of(A) == Z and Y_of(A, C) == Y
            assert P(s, A) == P(s, B) and P(v, C) == P(v, B)

    # Exact scalar diagnostics: log M=2 log p and h=3/2.
    h = Fraction(3, 2)
    a = 2 * h - 2
    R = 2 * (h - 1) ** 2 / h
    assert (a, R) == (Fraction(1), Fraction(1, 3))
    assert Fraction(1, 2) > R  # w/log M in this control

    # The main campaign's distinct h=5/3 budget is checked separately. This
    # graph is an h=3/2 auxiliary control and is NOT an h=5/3 realization.
    h5 = Fraction(5, 3)
    a5 = 2 * h5 - 2
    bold5 = 1 + 1 / (h5 - 1) - h5
    bstar5 = a5 / h5
    R5 = 2 * (h5 - 1) ** 2 / h5
    z05 = 1 / (h5 - 1)
    assert (a5, bold5, bstar5) == (Fraction(4, 3), Fraction(5, 6), Fraction(4, 5))
    assert (h5 + bold5, h5 + bstar5) == (Fraction(5, 2), Fraction(37, 15))
    assert (a5 - bold5, R5) == (Fraction(1, 2), Fraction(8, 15))
    assert bold5 - bstar5 == Fraction(1, 30)
    assert 1 + z05 - h5 - bstar5 == Fraction(1, 30)  # sharp target K
    assert h5 - a5 == Fraction(1, 3)                 # separate exact-product gap

    print(f"p={p}: lines={p**3}, chain atoms={p**5}, output fibers={p**4}")
    print("exact exponents: h=3/2, q=2, y=h, x_s=x_u=x_v=1, a=1")
    print("D is uniform on the whole direction space; coset T is trivial")
    print("I(A;D|T)=I(A;D)=log p, normalized 1/2 = 2-h (nonzero)")
    print("every (Z,Y) fiber has p distinct legal A-lines and uniform posterior")
    print("normalized w=1/2, exact h=3/2 target R=1/3 (control satisfies it)")
    print("h=5/3 budget: joint 5/2 vs 37/15; reverse 1/2 vs 8/15; K 0 vs 1/30")
    print("PASS: graph law, saturation, restricted sums, recoveries, two-base posterior")
    print("PASS: erroneous assertion A independent D | T is explicitly rejected")
    print("SCOPE: finite-field local control only; no growing-height/global-q claim")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--p", type=int, default=5)
    args = parser.parse_args()
    run(args.p)
