#!/usr/bin/env python3
"""Finite exact controls for proof.md (not an asymptotic graph model)."""
from fractions import Fraction as Q
from itertools import product
from math import log
import sympy as sp


def add(x, y):
    return x + y


def project(line, ell, convention):
    """convention=+1: P_l=a+l*d; convention=-1: P_l=a-l*d."""
    a, d = line
    return a + convention * ell * d


def shifted_first_line(A, s, r, t, convention):
    a, d = A
    if convention == 1:
        dt = d - t / (r - s)
    else:
        dt = d + t / (r - s)
    at = a + t + convention * s * (d - dt)
    return at, dt


def shift_control():
    s, r, u, ell = Q(0), Q(2), Q(3), Q(-1)
    c = Q(5)
    A = (Q(7), Q(11))
    D = Q(13)
    t = Q(4)
    lam = c * (r - s) / (r - u)
    for convention in (1, -1):
        At = shifted_first_line(A, s, r, t, convention)
        assert project(At, r, convention) == project(A, r, convention)
        assert project(At, s, convention) == project(A, s, convention) + t
        assert project(At, ell, convention) == (
            project(A, ell, convention) + (r - ell) * t / (r - s)
        )
        expected_d = A[1] - convention * t / (r - s)
        assert At[1] == expected_d
        Dt = D - t / lam
        Y = project(A, u, convention) + c * D
        Yt = project(At, u, convention) + c * Dt
        assert Yt == Y
        xi = project(A, s, convention)
        Z = project(A, r, convention)
        W = xi + lam * D
        assert Y == (u - s) / (r - s) * Z + (r - u) / (r - s) * W
    # Pinned strict.md is convention=+1 and forces the MINUS direction sign.
    # The opposite convention is only a standalone algebraic observation.
    assert shifted_first_line(A, s, r, t, 1)[1] == A[1] - t / (r - s)
    assert shifted_first_line(A, s, r, t, -1)[1] == A[1] + t / (r - s)
    print("source shift/interpolation/Y controls: PASS (P_l=a+l*d, d_t=d-t/(r-s))")
    print("optional opposite-convention algebraic sign check: PASS")


def scalar_control():
    h = sp.symbols("h", positive=True)
    a = 2 * h - 2
    ell = (1 - 1 / h) * a
    assert sp.expand(ell - 2 * (h - 1) ** 2 / h) == 0
    assert sp.factor(h - 1 - ell - (h - 1) * (2 - h) / h) == 0
    bstar = 1 + 1 / (h - 1) - h
    F = h**3 - 4 * h + 2
    assert sp.simplify(h * bstar - a + F / (h - 1)) == 0
    delta = -F / (h * (h - 1))
    assert sp.factor(bstar - a / h - delta) == 0
    val = {h: sp.Rational(5, 3)}
    assert sp.simplify(a.subs(val)) == sp.Rational(4, 3)
    assert sp.simplify(ell.subs(val)) == sp.Rational(8, 15)
    assert sp.simplify(delta.subs(val)) == sp.Rational(1, 30)
    assert sp.simplify((h - 1 - ell).subs(val)) == sp.Rational(2, 15)
    print("scalar exponent/cubic/deficit controls: PASS")


def entropy(probabilities):
    return -sum(float(p) * log(float(p)) for p in probabilities if p)


def fiber_control():
    # Distinct scalar directions; repeated P_0 fibers have sizes 2,2,1.
    lines = [(Q(0), Q(1)), (Q(0), Q(2)), (Q(1), Q(3)),
             (Q(1), Q(4)), (Q(2), Q(0))]
    assert len({d for _, d in lines}) == len(lines)
    fibers = {}
    for line in lines:
        fibers.setdefault(project(line, 0, 1), []).append(line)
    sizes = {z: len(fiber) for z, fiber in fibers.items()}
    N = len(lines)
    lhs = sum(Q(n, N) * log(n) for n in sizes.values())
    rhs = log(N) - entropy([Q(n, N) for n in sizes.values()])
    assert abs(lhs - rhs) < 1e-14
    # Reconstruct every A-only shift from its two anchors.
    original = lines[0]
    xi0 = project(original, 1, 1)
    z = project(original, 0, 1)
    reconstructed = set()
    for candidate in fibers[z]:
        t = project(candidate, 1, 1) - xi0
        At = shifted_first_line(original, 1, 0, t, 1)
        assert At == candidate
        reconstructed.add(t)
    assert len(reconstructed) == sizes[z]
    # Explicit small-fiber probability bound at delta=1/2 (finite instance).
    delta = Q(1, 2)
    threshold = Q(N) * Q(2) ** (-1)  # use integer M=2 in this finite check
    small_mass = sum(Q(n, N) for n in sizes.values() if n < threshold)
    assert small_mass <= len(fibers) * Q(2) ** (-1) + 1e-12
    print("A-fiber expectation/reconstruction control: PASS")
    print("  fiber sizes:", sorted(sizes.values()), "; E log n =", lhs)


def meeting_parameter(g, h):
    """P_r=a+r*d; return the unique rational meeting parameter if it occurs."""
    a, d = g
    b, e = h
    if g == h:
        return None
    assert d != e
    # Equality at r=0 proves a=b; then no second distinct parameter exists.
    if d == e:
        return None
    # In a one-dimensional ambient vector space every nonparallel pair meets.
    return (b - a) / (d - e)


def collision_control():
    lines = [(Q(0), Q(1)), (Q(0), Q(2)), (Q(1), Q(3)),
             (Q(1), Q(4)), (Q(2), Q(0))]
    weights = [Q(1, 15), Q(2, 15), Q(3, 15), Q(4, 15), Q(5, 15)]
    assert sum(weights) == 1
    R = {Q(0), Q(1), Q(2)}
    delta = sum((p * p for p in weights), Q(0))
    total = Q(0)
    rhs = Q(0)
    for r in sorted(R):
        atoms = {}
        for line, p in zip(lines, weights):
            z = project(line, r, 1)
            atoms[z] = atoms.get(z, Q(0)) + p
        Cr = sum((p * p for p in atoms.values()), Q(0))
        total += Cr - delta
    for i, j in product(range(len(lines)), repeat=2):
        if i == j:
            continue
        theta = meeting_parameter(lines[i], lines[j])
        if theta in R:
            rhs += weights[i] * weights[j]
    assert total == rhs
    assert total <= 1
    # Also check the ordered-pair form for every subset of R.
    for mask in range(8):
        RR = [r for k, r in enumerate(sorted(R)) if mask & (1 << k)]
        lhs = Q(0)
        rhs2 = Q(0)
        for r in RR:
            atoms = {}
            for line, p in zip(lines, weights):
                z = project(line, r, 1)
                atoms[z] = atoms.get(z, Q(0)) + p
            lhs += sum((p * p for p in atoms.values()), Q(0)) - delta
        for i, j in product(range(len(lines)), repeat=2):
            if i != j and meeting_parameter(lines[i], lines[j]) in RR:
                rhs2 += weights[i] * weights[j]
        assert lhs == rhs2
    print("weighted distinct-projection collision control: PASS")
    print("  diagonal collision =", delta, "; retained off-diagonal mass =", total)


def roster_control():
    # Positive and negative rationals each have at most T^2 representations;
    # zero contributes one.  This verifies the bound by brute force at small T.
    for T in range(1, 9):
        values = {Q(p, q) for p in range(-T, T + 1)
                  for q in range(1, T + 1)}
        assert len(values) <= 2 * T * T + 1
    print("height-roster upper-bound control: PASS (T=1,...,8)")


if __name__ == "__main__":
    shift_control()
    scalar_control()
    fiber_control()
    collision_control()
    roster_control()
    print("ALL FINITE CONTROLS PASS")
