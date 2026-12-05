#!/usr/bin/env python3
"""Independent exact controls; derived before reading smx9hxdu7 artifacts."""
from fractions import Fraction
from math import gcd, isqrt
import sympy as sp


def fac(n):
    assert n >= 1
    return sp.factorint(n)


def powerful(n):
    return n == 1 or all(e >= 2 for e in fac(n).values())


def full4(n):
    return n == 1 or all(e >= 4 for e in fac(n).values())


def odd_part(n):
    assert n > 0
    while n % 2 == 0:
        n //= 2
    return n


def show(label, n):
    print(f"{label}: {n} = {fac(n)}; powerful={powerful(n)}; 4-full={full4(n)}")


def inverse(D, E, C):
    """Return exact rationals, requiring the odd-D/even-E orientation."""
    assert D * D + E * E == C * C
    assert gcd(D, E) == 1 and C > abs(D) and E != 0
    assert D % 2 == 1 and E % 2 == 0
    a, b = Fraction(C - D, 2), Fraction(C + D, 2)
    assert a.denominator == b.denominator == 1
    a, b = int(a), int(b)
    assert 0 < a < b and gcd(a, b) == 1
    assert (a + b) % 2 == 1 and a % 2 != b % 2
    assert a + b == C and b - a == D and 4 * a * b == E * E
    return a, b


def quartic(X, Y):
    A = (X - Y) ** 4
    B = 8 * X * Y * (X * X + Y * Y)
    C = (X + Y) ** 4
    assert A + B == C
    return A, B, C


def squared_transfer(a, b):
    """The actual original-target map; no square-ab guard is needed here."""
    assert 0 < a < b and gcd(a, b) == 1 and a % 2 != b % 2
    c, d = a + b, b - a
    alpha, beta, gamma = 4 * a * b, d * d, c * c
    assert alpha + beta == gamma and alpha != beta and gcd(alpha, beta) == 1
    return alpha, beta, gamma


def main():
    x, y = sp.symbols("x y")
    assert sp.expand((x + y) ** 4 - (x - y) ** 4 - 8 * x * y * (x * x + y * y)) == 0
    print("PASS polynomial quartic identity (sympy exact expansion)")

    assert powerful(36) and not full4(36) and full4(36 ** 2)
    show("square/4-full control E=36", 36)
    show("E^2", 36 ** 2)

    # A 4-full integer need not be square: the raw display need not define E.
    a0, b0 = 32, 81
    c0, d0 = a0 + b0, b0 - a0
    n0 = 4 * a0 * b0
    assert gcd(a0, b0) == 1 and a0 % 2 != b0 % 2
    assert n0 == 10368 and fac(n0) == {2: 7, 3: 4}
    assert full4(n0) and isqrt(n0) ** 2 != n0
    assert d0 == 49 and powerful(d0) and d0 * d0 + n0 == c0 * c0
    alpha0, beta0, gamma0 = squared_transfer(a0, b0)
    assert full4(alpha0) and full4(beta0) and not full4(gamma0)
    show("nonsquare 4-full 4ab", n0)
    show("separate c guard in nonsquare control", c0)
    show("powerful d in nonsquare control", d0)
    print("PASS adverse square guard: 4ab is 4-full and d^2+4ab=c^2, but no integer E exists")

    # Original-target two-leg near miss and its Pythagorean image.
    a, b = 16, 81
    c, d = a + b, b - a
    show("near-miss a", a)
    show("near-miss b", b)
    show("near-miss c=a+b", c)
    show("near-miss d=b-a", d)
    show("near-miss 4ab", 4 * a * b)
    assert gcd(a, b) == 1 and a != b and full4(a) and full4(b) and not full4(c)
    assert full4(4 * a * b) and not powerful(c) and not powerful(d)
    assert d * d + 4 * a * b == c * c
    alpha, beta, gamma = squared_transfer(a, b)
    assert full4(alpha) and not full4(beta) and not full4(gamma)
    assert gcd(alpha, beta) == 1 and alpha != beta
    aa, bb = inverse(d, 72, c)
    assert (aa, bb) == (a, b)
    assert gcd(d, 72) == 1 and d % 2 == 1 and 72 % 2 == 0
    print("PASS inverse transfer on primitive (65,72,97), with expected powerful-c,d failure")

    # Standard primitive parameters recover squares, not generic summands.
    s, t = 9, 4
    D, E, C = s * s - t * t, 2 * s * t, s * s + t * t
    assert (D, E, C) == (65, 72, 97)
    assert inverse(D, E, C) == (t * t, s * s)
    print("PASS standard parameters (s,t)=(9,4) recover (a,b)=(t^2,s^2)=(16,81)")

    # Adverse orientation: halving with an even difference leg is nonintegral.
    try:
        inverse(72, 65, 97)
        raise AssertionError("even-D orientation was not rejected")
    except AssertionError as exc:
        assert str(exc) == "", f"unexpected assertion message: {exc}"
    assert Fraction(97 - 72, 2).denominator == 2
    assert Fraction(97 + 72, 2).denominator == 2
    print("PASS adverse even-D/odd-E orientation rejected; half-values are 25/2,169/2")

    # Exhaustive exact verification of the stated coprimality equivalence.
    for X in range(2, 61):
        for Y in range(1, X):
            A, B, C = quartic(X, Y)
            expected = gcd(X, Y) == 1 and X % 2 != Y % 2
            assert (gcd(A, B) == 1) == expected, (X, Y, A, B)
            if expected:
                assert A != B and full4(A) and full4(C)
                # In the coprime/opposite-parity regime, prove the executable
                # valuation split by testing it against complete factors.
                split = full4(X * X + Y * Y) and full4(odd_part(X)) and full4(odd_part(Y))
                assert full4(B) == split, (X, Y, A, B, C, fac(B))
                assert gcd(X * Y, X * X + Y * Y) == 1
                assert sp.multiplicity(2, B) == 3 + sp.multiplicity(2, X * Y)
    print("PASS quartic gcd and factor-split equivalences for all 1<=Y<X<=60")

    # Fourth-power Gaussian norm: only the sum factor is controlled.
    u, v = 2, 1
    R = u ** 4 - 6 * u * u * v * v + v ** 4
    I = 4 * u * v * (u * u - v * v)
    assert (R, I) == (-7, 24)
    assert R * R + I * I == (u * u + v * v) ** 4
    X, Y = 24, 7
    A, B, C = quartic(X, Y)
    assert (A, B, C) == (83521, 840000, 923521)
    show("Gaussian near-miss A", A)
    show("Gaussian near-miss B", B)
    show("Gaussian near-miss C", C)
    assert fac(A) == {17: 4} and fac(B) == {2: 6, 3: 1, 5: 4, 7: 1} and fac(C) == {31: 4}
    assert X * X + Y * Y == 5 ** 4 and full4(X * X + Y * Y)
    assert gcd(A, B) == 1 and A != B and full4(A) and full4(C) and not full4(B)
    assert fac(odd_part(X)) == {3: 1} and fac(odd_part(Y)) == {7: 1}
    print("PASS fourth-norm near miss fully factored; uncontrolled odd factors are 3^1 and 7^1")

    # Same-parity coprime inputs satisfy the identity but fail joint gcd.
    X, Y = 3, 1
    A, B, C = quartic(X, Y)
    show("same-parity A", A)
    show("same-parity B", B)
    show("same-parity C", C)
    assert (A, B, C) == (16, 240, 256)
    assert fac(B) == {2: 4, 3: 1, 5: 1}
    assert gcd(X, Y) == 1 and X % 2 == Y % 2 == 1 and gcd(A, B) == 16
    print("PASS adverse parity control: identity holds, gcd(A,B)=16")


if __name__ == "__main__":
    main()
