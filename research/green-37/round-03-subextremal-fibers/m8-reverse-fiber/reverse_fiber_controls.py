#!/usr/bin/env python3
"""Exact controls for below_cubic_reverse_fiber.md.

The scalar block checks the refined-cut arithmetic.  The graph block builds a
restricted, non-extremal graph-chain realization of the same low-b_u profile.
It is NOT a control for source (2), source (3), or global q-maximality.
"""
from collections import Counter
from fractions import Fraction
from math import isclose, log
import sympy as sp


def scalar_controls():
    h, q, xs, xu, xv, y = map(sp.Rational, (sp.Rational(3, 2), 2,
                                           sp.Rational(1, 2), 1, 1,
                                           sp.Rational(5, 2)))
    rho = 2 - q
    d = h - 1
    F = h**3 - 4*h + 2
    zhat = (xv - h*rho)/d
    z0 = (1 - h*rho)/d
    L = h + q - xu - xv
    U = h*zhat/d + (xs + xv - 2*h)/d
    J = 3*h - xs - xv
    a = J - y
    bhat = 1 + zhat - y
    b0 = 1 + z0 - y
    bu = h + q - xv - y
    k = 2*h - xs - q
    residual = (F + (2*h - 1)*rho + d*(1 - xs)
                + d**2*(1 - xu) + h**2*(1 - xv))
    assert F == sp.Rational(-5, 8)
    assert zhat == z0 == 2
    assert (L, U) == (sp.Rational(3, 2), sp.Rational(3))
    assert L < y < U
    assert residual == -sp.Rational(3, 8) == sp.expand(d**2*(L-U))
    assert (J, a, bhat, b0) == (3, sp.Rational(1, 2),
                                sp.Rational(1, 2), sp.Rational(1, 2))
    assert (bu, k) == (0, sp.Rational(1, 2))
    assert a == bu + k
    assert a/h == sp.Rational(1, 3)
    assert k > a/h
    assert h*bhat - a == sp.Rational(1, 4)
    assert bhat > a/h
    assert k == h - max(xu, xv)
    necessary_y_cap = h + q - xv - (h-1)*k
    assert necessary_y_cap == sp.Rational(9, 4) < y < U
    print("scalar controls: PASS")
    print("  (L,y,U)=", (L, y, U), " (a,bhat,a/h,bu,k)=",
          (a, bhat, a/h, bu, k))
    print("  refined residual=", residual,
          "; necessary y-cap for (A)=", necessary_y_cap)


def entropy_counts(values):
    """Entropy in nats for a uniformly sampled list (with multiplicities)."""
    counts = Counter(values)
    total = len(values)
    return -sum((v/total)*log(v/total) for v in counts.values())


def graph_chain_control(N):
    assert N >= 2
    # M=N^2, |U|=N=M^(1/2), |V|=N^2=M.  Base 4 makes R+2W injective.
    U = list(range(N))
    V = [4**i for i in range(N*N)]
    lines = [(U0, V0) for U0 in U for V0 in V]  # labels for g(U,V)

    def line(label):
        u, v = label
        # intercept (U,0), direction (-U,V) in Z^2
        return (u, 0), (-u, v)

    def proj(label, r):
        (a0, a1), (d0, d1) = line(label)
        return (a0+r*d0, a1+r*d1)

    assert len({line(g)[1] for g in lines}) == len(lines)  # unique directions

    # Independent U,S in U and R,V in V.  A=g(U,R), B=g(U,V), C=g(S,V).
    # Thus A,B join at 0 and B,C join at 1, with A,C independent given B.
    samples = [(u, r, s, v) for u in U for r in V for s in U for v in V]
    A = [(u, r) for u, r, s, v in samples]
    B = [(u, v) for u, r, s, v in samples]
    C = [(s, v) for u, r, s, v in samples]
    assert samples
    for T in (A, B, C):
        cnt = Counter(T)
        assert len(cnt) == len(lines) and len(set(cnt.values())) == 1

    # Joining and conditional-independence structure.
    assert all(proj(a, 0) == proj(b, 0) for a, b in zip(A, B))
    assert all(proj(b, 1) == proj(c, 1) for b, c in zip(B, C))
    # A and C are independent product marginals; B is determined by (A,C).
    ac = Counter(zip(A, C))
    ca, cc = Counter(A), Counter(C)
    total = len(samples)
    assert all(ac[a, c]*total == ca[a]*cc[c] for a, c in ac)
    assert len({(a, c): (u, v) for (u, r, s, v), a, c
                in zip(samples, A, C)}) == len(ac)

    X = [proj(a, 1) for a in A]
    D = [line(c)[1] for c in C]
    Y = [(x[0]+2*d[0], x[1]+2*d[1]) for x, d in zip(X, D)]
    # Y=(-2S,R+2V) determines S,R,V: base-4 digits give R+2V uniquely.
    # It has N^5 values, each with multiplicity N from the free U-coordinate.
    assert len(set(Y)) == N**5
    assert len(set(zip(X, D))) == N**5
    assert set(Y) == {(-2*s, r+2*v) for u in U for r in V for s in U for v in V}

    norm = 2*log(N)  # log M
    # Exact entropy identities for the low-b_u profile.
    assert isclose(entropy_counts(Y), log(N**5), rel_tol=0, abs_tol=1e-10)
    assert isclose(entropy_counts(list(zip(X, D))), log(N**5), rel_tol=0, abs_tol=1e-10)
    assert isclose(entropy_counts(list(zip(A, D))), log(N**6), rel_tol=0, abs_tol=1e-10)
    assert isclose(entropy_counts(list(zip(A, Y))), log(N**6), rel_tol=0, abs_tol=1e-10)
    # Since (A,Y) and (X,D) have equal entropy, k=1/2 in log-M units.
    a_exp = (entropy_counts(list(zip(A, Y)))-entropy_counts(Y))/norm
    bu_exp = (entropy_counts(list(zip(X, D)))-entropy_counts(Y))/norm
    k_exp = (entropy_counts(list(zip(A, D)))
             - entropy_counts(list(zip(X, D))))/norm
    assert abs(a_exp-Fraction(1, 2)) < 1e-12
    assert abs(bu_exp) < 1e-12
    assert abs(k_exp-Fraction(1, 2)) < 1e-12

    # For every tested r != u=1, (P_r(A),Y) recovers A (indeed the full tuple).
    for r in (-2, 0, 2, 3):
        joint = list(zip((proj(a, r) for a in A), Y))
        assert len(set(joint)) == len(samples)
        br_exp = (entropy_counts(joint)-entropy_counts(Y))/norm
        assert abs(br_exp-Fraction(1, 2)) < 1e-12

    # First-cut cap: Z=(U-lambda*S,lambda*W) has at most N^4 values.
    for lam in (-3, 1, 4):
        Z = [(u-lam*s, lam*v) for u, r, s, v in samples]
        assert len(set(Z)) <= N**4

    # Certify failure of (3), and an unrestricted (not available-q) comparison.
    assert len({proj(g, 2) for g in lines}) == len(lines) == N**3
    assert N**3 > N**2  # outer cap at scale M=N^2 fails at r=2
    q_chosen = entropy_counts(list(zip((proj(a, 1) for a in A),
                                      (proj(b, 1) for b in B))))/norm
    q_other = entropy_counts(list(zip((proj(a, 2) for a in A),
                                     (proj(b, 2) for b in B))))/norm
    assert abs(q_chosen-2) < 1e-12
    assert abs(q_other-Fraction(5, 2)) < 1e-12

    print(f"graph-chain control N={N}: PASS ({len(lines)} lines, "
          f"{len(samples)} chain samples)")
    print("  exponents (a,b_u,k,b_r for r!=1)=(1/2,0,1/2,1/2); "
          "target a/h=1/3")
    print("  chosen Q=2, unrestricted other Q=5/2; |P_2(G)|=N^3>M=N^2 "
          "(global premises deliberately fail)")


if __name__ == "__main__":
    scalar_controls()
    for n in (2, 3):
        graph_chain_control(n)
    print("ALL CONTROLS PASS")
