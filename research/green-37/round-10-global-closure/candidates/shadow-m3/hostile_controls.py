#!/usr/bin/env python3
"""Exact adverse controls for the round-10 review.

These are abstract output/channel and quantifier controls, NOT graph sequences,
NOT full-premise counterexamples, and NOT computational coverage of a primary
artifact.  They test proposed implications used in a proof.
"""
from fractions import Fraction as F
from math import log, log2


def exponent_budget():
    h = F(5, 3)
    a = 2*h - 2
    cap = h + a/h
    R = 2*(h-1)**2/h
    delta = (h-1)*(2-h)/h
    assert (cap, R, delta) == (F(37, 15), F(8, 15), F(2, 15))
    assert 3*h - 2 - cap == R
    assert h - 1 - R == delta
    residuals = [F(5, 2)-cap, R-F(1, 2), F(5, 6)-F(4, 5),
                 F(1, 6)-delta, F(1, 30)-F(0)]
    assert residuals == [F(1, 30)]*5
    print("PASS exponent budget: cap=37/15 R=8/15 Delta=2/15; five residuals=1/30")


def aggregate_collision_control():
    """Global cross-U fraction -> 1 does not imply typical domination."""
    for n in range(2, 1001):
        pb, pg = F(1, 2*n*n), F(1, 2*n)
        C = n*n*pb**2 + n*pg**2
        gamma = n*pg**2*(1-F(1, n))
        expected_C = F(1, 2)*1 + F(1, 2)*F(1, n)
        weighted_cross = n*(pg**2*(1-F(1, n)))/pg
        assert C == F(n+1, 4*n*n)
        assert gamma == F(n-1, 4*n*n)
        assert gamma/C == F(n-1, n+1)
        assert expected_C == F(n+1, 2*n)
        assert weighted_cross == F(n-1, 2*n)
        assert 1-weighted_cross == expected_C
        # Bad outputs have exactly half the genuine mass and Gamma_o=0.
        assert n*n*pb == F(1, 2)
    print("PASS aggregate control for n=2..1000: Gamma/C=(n-1)/(n+1)->1")
    print("  but bad genuine mass=1/2, E C_o=(n+1)/(2n)->1/2, H(U|O)=log(n)/2")


def large_shannon_control():
    """Growing Shannon entropy is compatible with nonvanishing collision."""
    previous = None
    for n in (2, 3, 10, 100, 10**6):
        probs = [F(1, 2)] + [F(1, 2*(n-1))]*(n-1) if n <= 100 else None
        collision = F(1, 4) + F(1, 4*(n-1))
        entropy_nats = log(2) + log(n-1)/2
        entropy_bits = 1 + log2(n-1)/2
        if probs is not None:
            assert sum(probs) == 1
            assert sum(p*p for p in probs) == collision
            direct = -sum(float(p)*log(float(p)) for p in probs)
            assert abs(direct-entropy_nats) < 1e-12
        if previous is not None:
            assert entropy_nats > previous
        previous = entropy_nats
        print("  n=%d H=%.9f bits collision=%s" % (n, entropy_bits, collision))
    print("PASS large-Shannon control: H grows while collision->1/4")


def defect_signature_control():
    """Signed scalar windows; only the sharpest defect forces K=0."""
    h = F(5, 3); a = 2*h-2; R = 2*(h-1)**2/h
    cap = h+a/h; z0 = F(3, 2); delta = F(1, 30)
    assert cap == F(37, 15) and R == F(8, 15)
    assert 1+z0-h == F(5, 6)
    assert 1+z0-h-a/h == delta
    assert z0-delta == F(22, 15)
    for eps in (F(1, 300), F(1, 60), F(1, 30)):
        for K in (F(0), (delta-eps)/2, delta-eps):
            x = F(1)
            z = cap+eps+K-x
            joint = x+z-K
            w = 3-joint
            b = joint-h
            assert F(0) <= K <= delta-eps
            assert joint == cap+eps and w == R-eps and b == a/h+eps
            assert x >= 1-delta+eps+K
            assert z >= z0-delta+eps+K
            gA = a/(a/h+eps)
            assert gA < h
    eps, K = F(1, 60), F(1, 120)
    x, z = F(1), F(179, 120)
    assert x+z-K == cap+eps and K > 0 and eps < delta
    # Uniform lower bound on rho_B over every possible defect.
    rho_bound = h-(h-1)*delta/(2-z0+delta)
    assert rho_bound == F(13, 8)
    print("PASS defect windows: eps<=1/30, 0<=K<=1/30-eps, near-saturated x,z")
    print("  nonsharp scalar example eps=1/60,K=1/120 survives; only eps=delta forces K=0")
    print("  g_A<h and uniform rho_B>=13/8; scalar feasibility is NOT graph realization")


def moving_height_quantifier_control():
    """Pointwise eventual repair does not imply uniformity over moving r."""
    defect = F(1, 30)
    for N in range(2, 100):
        # At stage N only r=N is bad.  Each fixed r is eventually good.
        defects = {r: (defect if r == N else F(0)) for r in range(1, N+1)}
        assert max(defects.values()) == defect
        for fixed_r in range(1, N):
            assert defects[fixed_r] == 0
    print("PASS abstract moving-height control: fixed-r eventual defect=0 but sup_r defect=1/30")


def xor_conditioning_control():
    """Unconditional independence does not survive sum conditioning."""
    # Z=X, with X,D independent uniform bits and Y=X xor D.
    joint = {(x, d): F(1, 4) for x in (0, 1) for d in (0, 1)}
    # I(Z;D)=0 is immediate from the product law.  Given Y, Z determines D.
    for y in (0, 1):
        atoms = [(x, d) for (x, d) in joint if x ^ d == y]
        assert len(atoms) == 2
        for x, d in atoms:
            assert x ^ y == d
    print("PASS XOR control: I(Z;D)=0 but I(Z;D|Y)=1 bit")


def affine_recovery_control():
    """Exact samples of all pair maps among Z,W,Y and T,S,Y."""
    samples = [(5, 1, 2, 3, 7, 11, 13), (7, -2, 3, -5, 2, 17, 19)]
    for r, s, u, c, U, D, X in map(lambda v: tuple(map(F, v)), samples):
        assert len({r, s, u}) == 3 and u != s and c != 0
        alpha = F(u-s, r-s); beta = F(r-u, r-s)
        lam = c*F(r-s, r-u)
        Z = (X-beta*U)/alpha
        W = U+lam*D
        Y = X+c*D
        assert Y == alpha*Z+beta*W
        assert (Y-beta*W)/alpha == Z
        assert (Y-alpha*Z)/beta == W
        # A second page uses the same derivation with renamed variables.
        T, S = Z, W
        assert (Y-beta*S)/alpha == T
    print("PASS exact sampled recoveries: (W,Y)->Z and (S,Y)->T")


if __name__ == "__main__":
    exponent_budget()
    aggregate_collision_control()
    large_shannon_control()
    defect_signature_control()
    moving_height_quantifier_control()
    xor_conditioning_control()
    affine_recovery_control()
    print("ALL ABSTRACT HOSTILE CONTROLS PASS")
    print("SCOPE: no graph realization, saturation sequence, or full-premise counterexample is claimed")
