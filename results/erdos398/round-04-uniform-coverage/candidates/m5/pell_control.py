#!/usr/bin/env python3
"""Exact controls for Route E: factorial kernels and Pell/Lucas indices.

SymPy is used only for exact integer factorization and prime enumeration.
All assertions in the algebraic controls use Python integers. Logarithms in
the final diagnostic growth table are floating point and prove no asymptotic.
"""
from fractions import Fraction
from math import factorial, isqrt, log
import platform
import sympy as sp


def vp_factorial(n, p):
    e = 0
    q = p
    while q <= n:
        e += n // q
        q *= p
    return e


def factorial_kernel(n):
    """Return squarefree D and y with n! = D*y^2, checked exactly."""
    f = factorial(n)
    d = 1
    for p in sp.primerange(2, n + 1):
        if vp_factorial(n, p) % 2:
            d *= p
    q, r = divmod(f, d)
    assert r == 0
    y = isqrt(q)
    assert d * y * y == f
    return d, y


def fundamental_pell(d):
    """First positive solution of X^2-dY^2=1 by continued fractions."""
    a0 = isqrt(d)
    assert a0 * a0 < d
    m, den, a = 0, 1, a0
    p_prev, p = 1, a0
    q_prev, q = 0, 1
    for _ in range(10000):
        if p * p - d * q * q == 1:
            return p, q
        m = den * a - m
        den = (d - m * m) // den
        a = (a0 + m) // den
        p_prev, p = p, a * p + p_prev
        q_prev, q = q, a * q + q_prev
    raise AssertionError("continued-fraction period bound unexpectedly exceeded")


def quad_mul(x1, y1, x2, y2, d):
    return x1 * x2 + d * y1 * y2, x1 * y2 + y1 * x2


def quad_pow(x, y, d, e):
    rx, ry = 1, 0
    bx, by = x, y
    while e:
        if e & 1:
            rx, ry = quad_mul(rx, ry, bx, by, d)
        e >>= 1
        if e:
            bx, by = quad_mul(bx, by, bx, by, d)
    return rx, ry


def lucas_u(u, v, d, top):
    """U_m for alpha=u+v*sqrt(d), beta=u-v*sqrt(d), up to m=top."""
    out = [0, 1]
    for _ in range(2, top + 1):
        out.append(2 * u * out[-1] - out[-2])
    assert (u * u - d * v * v) == 1
    for m in range(1, top + 1):
        x, y = quad_pow(u, v, d, m)
        assert y == v * out[m]
    return out


def vp(n, p):
    e = 0
    while n % p == 0:
        e += 1
        n //= p
    return e


def cofactor_data(m):
    f = sp.factorint(m)
    return max(f.values()), len(f), f


print("python", platform.python_version(), "sympy", sp.__version__)
print("CONTROL A: exact Brocard search, 1 <= n <= 6531")
hits = []
f = 1
for n in range(1, 6532):
    f *= n
    x = isqrt(f + 1)
    if x * x == f + 1:
        hits.append((n, x))
print("hits", hits)
assert hits == [(4, 5), (5, 11), (7, 71)]

print("CONTROL B: known-solution kernels, fundamental units, and power indices")
for n, x in hits:
    d, y = factorial_kernel(n)
    u, v = fundamental_pell(d)
    cx, cy = 1, 0
    found = None
    for j in range(1, 101):
        cx, cy = quad_mul(cx, cy, u, v, d)
        if cx == x:
            assert cy == y
            found = j
            break
        assert cx < x
    assert found is not None
    assert found <= n // 2 + 1
    km, om, fm = cofactor_data(x - 1)
    kp, op, fp = cofactor_data(x + 1)
    print({"n": n, "x": x, "D": d, "y": y, "u": u, "v": v,
           "j": found, "D*y^2=n!": d * y * y == factorial(n),
           "u^2-D*v^2": u * u - d * v * v,
           "x-1": fm, "(K,omega)-": (km, om),
           "x+1": fp, "(K,omega)+": (kp, op)})

assert hits[0] == (4, 5)
assert cofactor_data(10)[0] == 1 and cofactor_data(12)[0] == 2
assert len(sp.factorint(4)) == 1 and len(sp.factorint(6)) == 2
assert 71 % 15 == 11 and 71 % 15 not in (1, 14)
print("sign controls: x=11 has squarefree x-1 but not x+1; x=5 has omega(4)=1, omega(6)=2")
print("composite-sign control: 71 mod 15 =", 71 % 15, "(neither +1 nor -1)")
print("product adverse control: n=6,x=5 has gcd(4,6)=2 but 4*6=", 4 * 6,
      "!= 6!=", factorial(6))
assert (5 - 1) * (5 + 1) != factorial(6)

print("CONTROL C: good-reduction primitive divisors at j=13,14")
for d in (2, 3, 5, 6, 30, 35):
    u, v = fundamental_pell(d)
    us = lucas_u(u, v, d, 14)
    discriminant = 4 * d * v * v
    for j in (13, 14):
        fac = sp.factorint(us[j])
        primitive = []
        for p in fac:
            if discriminant % p == 0:
                continue
            if all(us[i] % p != 0 for i in range(1, j)):
                primitive.append(p)
        assert primitive, (d, j, "no primitive divisor")
        for p in primitive:
            assert us[j] % p == 0
            assert (p - 1) % j == 0 or (p + 1) % j == 0
            assert (v * us[j]) % p == 0
        print({"D": d, "j": j, "U_j": us[j], "factorization": fac,
               "good_primitive": primitive,
               "all_p_pm_1_mod_j": True})

print("CONTROL D: bad-reduction adverse model; this is NOT a Brocard counterexample")
d = 5
u, v = fundamental_pell(d)
assert (u, v) == (9, 4)
us = lucas_u(u, v, d, 5)
discriminant = 4 * d * v * v
p = 5
assert us[5] == 104005
assert discriminant % p == 0 and d % p == 0
assert all(us[i] % p != 0 for i in range(1, 5)) and us[5] % p == 0
assert (p - 1) % 5 != 0 and (p + 1) % 5 != 0
y5 = v * us[5]
big_n = d * y5 * y5
print({"D": d, "(u,v)": (u, v), "Delta": discriminant,
       "U_1,...,U_5": us[1:], "U_5_factorization": sp.factorint(us[5]),
       "p divides D and Delta": True,
       "no earlier U_i divisible by p": True,
       "5 divides U_5 but rank congruence fails": True,
       "D*y_5^2": big_n, "v_5(D*y_5^2)": vp(big_n, 5)})
assert vp(big_n, 5) == 3

print("CONTROL E: exact factorial-kernel identities for every 4 <= n <= 50")
for n in range(4, 51):
    d, y = factorial_kernel(n)
    assert d * y * y == factorial(n)
    assert all(vp_factorial(n, p) % 2 == 1 for p in sp.factorint(d))
print("verified D*y^2=n! for all 47 values; D contains precisely the odd-valuation primes")

print("DIAGNOSTIC F (floating logs only; no asymptotic claim): log(D_n)/n")
for n in (10, 100, 1000, 10000, 100000):
    logd = sum(log(p) for p in sp.primerange(2, n + 1)
               if vp_factorial(n, p) % 2)
    print(n, format(logd / n, ".12f"), "log2=", format(log(2), ".12f"))
print("exact rational alternating sums entering the kernel asymptotic")
for k in (1, 3, 5, 9, 19):
    s = sum((Fraction(1, q) - Fraction(1, q + 1))
            for q in range(1, k + 1, 2))
    print("K=", k, "S_K=", s, "decimal=", format(float(s), ".12f"))
print("ALL CONTROLS PASSED")
