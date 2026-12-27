#!/usr/bin/env python3
"""Exact rational controls for the Green 37 common-shift identities."""
from fractions import Fraction as Q
from random import Random


def check_case(r, s, u, c, ell, p_r, p_s, d_c, t):
    r, s, u, c, ell = map(Q, (r, s, u, c, ell))
    p_r, p_s, d_c, t = map(Q, (p_r, p_s, d_c, t))
    assert r != s and r != u and c != 0
    lam = c * (r - s) / (r - u)

    def interpolate(r_, s_, p_r_, p_s_, ell_):
        return ((ell_ - s_) * p_r_ + (r_ - ell_) * p_s_) / (r_ - s_)

    p_ell = interpolate(r, s, p_r, p_s, ell)
    p_u = interpolate(r, s, p_r, p_s, u)
    # Direction convention of the audited identity: normalized P_s-P_r.
    d_a = (p_s - p_r) / (r - s)
    w = p_s + lam * d_c
    y = p_u + c * d_c
    alpha = (r - s) / (r - u)
    # Projective recovery: (Z_r,W_r) and (Z_r,Y) determine one another.
    assert w == alpha * y + (1 - alpha) * p_r
    assert y == p_r + (w - p_r) / alpha

    p_s_t = p_s + t
    p_ell_t = interpolate(r, s, p_r, p_s_t, ell)
    p_u_t = interpolate(r, s, p_r, p_s_t, u)
    d_a_t = (p_s_t - p_r) / (r - s)
    # Pinned strict.md instead uses P_l=a+l*d, hence the opposite direction.
    d_a_source = -d_a
    d_a_source_t = -d_a_t
    d_c_t = d_c - t / lam
    w_t = p_s_t + lam * d_c_t
    y_t = p_u_t + c * d_c_t

    assert p_ell_t == p_ell + (r - ell) * t / (r - s)
    assert d_a_t == d_a + t / (r - s)
    assert d_a_source_t == d_a_source - t / (r - s)
    assert d_c_t == d_c - t / lam
    assert w_t == w
    assert y_t == y
    assert p_u_t == p_u + (r - u) * t / (r - s)

    if t != 0:
        # The discarded direction sign is false. Changing d(A) alone leaves Y
        # untouched, so Y-invariance cannot catch that isolated typo.
        assert d_a - t / (r - s) != d_a_t
        assert p_u - (r - u) * t / (r - s) + c * d_c_t != y
        # Nor may the sign of d(C_t) be reversed while W_r is held fixed.
        assert p_s_t + lam * (d_c + t / lam) != w


def main():
    cases = [(7, 2, -1, 3, 4, 11, -5, 8, 6),
             (5, 1, 0, -2, 3, 4, 9, -7, -3)]
    rng = Random(3707)
    for _ in range(1000):
        r, s, u = rng.sample(range(-20, 21), 3)
        c = rng.choice([x for x in range(-5, 6) if x])
        cases.append((r, s, u, c, rng.randrange(-20, 21),
                      rng.randrange(-30, 31), rng.randrange(-30, 31),
                      rng.randrange(-30, 31), rng.randrange(-10, 11)))
    for case in cases:
        check_case(*case)
    print(f"PASS: {len(cases)} exact-rational common-shift cases")
    print("PASS: plus d(A) for P_l=a-l*d; minus d(A) for strict.md P_l=a+l*d")
    print("PASS: minus d(C), fixed Z_r/W_r, exact Y and projective recovery")
    print("PASS: inconsistent signs fail for nonzero t; isolated d(A) typo is Y-silent")


if __name__ == "__main__":
    main()
