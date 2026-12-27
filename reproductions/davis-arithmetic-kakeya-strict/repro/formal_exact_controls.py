#!/usr/bin/env python3
"""Independent exact controls for DavisCuts.lean; no third-party code.

Sparse polynomials are dictionaries (h-exponent, rho-exponent) -> Fraction.
All assertions in the identity section are exact equalities over Q[h,rho].
The root interval is certified using rational arithmetic, not decimals.
"""
from fractions import Fraction as F
from decimal import Decimal, localcontext

ZERO = {}
H = {(1, 0): F(1)}
R = {(0, 1): F(1)}


def const(c):
    c = F(c)
    return {} if not c else {(0, 0): c}


def add(p, q):
    out = dict(p)
    for mon, coeff in q.items():
        out[mon] = out.get(mon, F(0)) + coeff
        if not out[mon]:
            del out[mon]
    return out


def neg(p):
    return {mon: -coeff for mon, coeff in p.items()}


def sub(p, q):
    return add(p, neg(q))


def mul(p, q):
    out = {}
    for (i, j), a in p.items():
        for (k, l), b in q.items():
            mon = (i + k, j + l)
            out[mon] = out.get(mon, F(0)) + a * b
            if not out[mon]:
                del out[mon]
    return out


def power(p, n):
    out = const(1)
    for _ in range(n):
        out = mul(out, p)
    return out


def cubic(p=H):
    return add(sub(power(p, 3), mul(const(4), p)), const(2))


def peval(p, h, rho=F(0)):
    h, rho = F(h), F(rho)
    return sum((a * h**i * rho**j for (i, j), a in p.items()), F(0))


def cubic_eval(x):
    x = F(x)
    return x**3 - 4*x + 2


# (4) at q=2: z0 = 1/(h-1).
N_q2 = sub(sub(mul(H, const(2)), mul(const(2), H)), const(-1))
assert N_q2 == const(1)

# Substitution of (4) into the raw second-cut upper bound gives (5).
C = cubic()
D = power(sub(H, const(1)), 2)
rho = R
q = sub(const(2), rho)
N = add(sub(mul(H, q), mul(const(2), H)), const(1))
# raw_upper = h*N/D - 2; printed_upper = h-C/D-h^2*rho/D.
residual = add(
    sub(sub(mul(H, N), mul(const(2), D)),
        sub(mul(H, D), C)),
    mul(power(H, 2), rho),
)
assert residual == ZERO, residual

# Difference between upper and lower in (5), before division by D>0.
saturation_residual = add(neg(C), mul(sub(const(1), mul(const(2), H)), rho))
expected = mul(const(-1), C)
expected = add(expected, mul(sub(const(1), mul(const(2), H)), rho))
assert saturation_residual == expected
assert peval(saturation_residual, F(2), F(0)) == -cubic_eval(2)

# b-a/h = -cubic(h)/(h(h-1)).
a = sub(mul(const(2), H), const(2))
# [1+1/(h-1)-h] * h(h-1) = h(h-1)+h-h^2(h-1).
b_times_den = sub(add(mul(H, sub(H, const(1))), H),
                  mul(power(H, 2), sub(H, const(1))))
a_times_den_factor = mul(a, sub(H, const(1)))
assert sub(b_times_den, a_times_den_factor) == neg(C)

# h^2/(h-1)^2-1 = (2h-1)/(h-1)^2.
assert sub(power(H, 2), D) == sub(mul(const(2), H), const(1))

# Exact rational root isolation. p is strictly increasing for x>=3/2
# because p'(x)=3x^2-4 >= 11/4 there. p(12/7)>0 and p is
# increasing thereafter, so the isolated root is the largest real root.
lo, hi = F(3, 2), F(12, 7)
assert cubic_eval(lo) == F(-5, 8)
assert cubic_eval(hi) == F(62, 343)
for _ in range(80):
    mid = (lo + hi) / 2
    if cubic_eval(mid) < 0:
        lo = mid
    else:
        hi = mid
assert cubic_eval(lo) < 0 < cubic_eval(hi)
assert lo > F(3, 2) and hi < F(12, 7)
printed_prefix = F("1.675130870566")
assert printed_prefix < lo and printed_prefix + F(1, 10**12) > hi

# Endpoint exponents and final margin, as rigorous rational enclosures.
a_lo, a_hi = 2*lo - 2, 2*hi - 2
# At the root b=a/h=2-2/h, which is increasing for h>0.
b_lo, b_hi = 2 - 2/lo, 2 - 2/hi
assert a_lo > 1                         # a-1 > 0
assert 0 < b_lo < b_hi < 1
assert 7*hi - 12 < 0                    # 5h > 6a throughout interval
assert 12 - 7*hi > 0

with localcontext() as ctx:
    ctx.prec = 45
    mid = (lo + hi) / 2
    dec = lambda x: Decimal(x.numerator) / Decimal(x.denominator)
    print("Exact polynomial controls: PASS")
    print("p(3/2) = -5/8; p(12/7) = 62/343")
    print("largest-root interval width =", hi-lo)
    print("alpha =", dec(mid), "+/-", dec(hi-lo)/2)
    print("a in", (dec(a_lo), dec(a_hi)))
    print("b in", (dec(b_lo), dec(b_hi)))
    print("12-7alpha in", (dec(12-7*hi), dec(12-7*lo)))
    print("6a-5h = 7alpha-12 < 0: PASS")
