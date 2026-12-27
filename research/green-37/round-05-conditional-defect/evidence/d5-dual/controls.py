#!/usr/bin/env python3
"""Exact scalar controls for proof.md; these do not test the entropy asymptotics."""
from fractions import Fraction
from itertools import product
import sympy as sp

h, q, rho, r, s, u, v, t, c, lam = sp.symbols("h q rho r s u v t c lam")
F = h**3 - 4*h + 2
a = 2*h - 2
z0_at_2 = 1/(h - 1)
beta = 1 + z0_at_2 - h

# The endpoint comparison and its exact below-cubic gap.
gap = sp.factor(beta - a/h)
assert gap == sp.factor(-F/(h*(h - 1)))
numer = sp.numer(sp.together(beta - a/h))
assert sp.rem(sp.Poly(numer, h), sp.Poly(F, h)).as_expr() == 0
for value in (sp.Rational(3, 2), sp.Rational(5, 3)):
    assert sp.simplify(gap.subs(h, value)) > 0

# The upper second cut and the saturation residual (5.2)--(5.3).
z0 = (h*q - 2*h + 1)/(h - 1)
upper = sp.factor((h*z0 - 2*h + 2)/(h - 1))
expected_upper = h - F/(h - 1)**2 - h**2*rho/(h - 1)**2
assert sp.simplify(upper.subs(q, 2-rho) - expected_upper) == 0
residual = sp.factor((h-rho - expected_upper)*(h-1)**2)
assert residual == sp.expand(F + (2*h-1)*rho)

# Y = (u-s)/(r-s) Z_r + (r-u)/(r-s) W_r.
lam_r = c*(r-s)/(r-u)
coef_r = (u-s)/(r-s)
coef_w = (r-u)/(r-s)
# Compare constant, direction, and D coefficients in the line expansion.
assert sp.simplify(coef_r + coef_w - 1) == 0
assert sp.simplify(coef_r*r + coef_w*s - u) == 0
assert sp.simplify(coef_w*lam_r - c) == 0

# First-cut projective identity (3.2). Expand around P_v(B)=P_v(C).
tp = v + lam*(t-v)/(t-s)
coef_t = (s-v)/(t-v)
coef_tp = (t-s)/(t-v)
assert sp.simplify(coef_t + coef_tp - 1) == 0       # P_v coefficient
assert sp.simplify(coef_t*(t-v) - (s-v)) == 0       # d(B) coefficient
assert sp.simplify(coef_tp*(tp-v) - lam) == 0       # D coefficient

# Exact rational-height bound (4.3), exhaustively checked on small fractions.
def height(x: Fraction) -> int:
    return max(abs(x.numerator), x.denominator)

values = sorted(set(Fraction(p, d) for p in range(-4, 5)
                    for d in range(1, 5)))
checked = 0
for rr, ss, uu, cc in product(values, repeat=4):
    if cc == 0 or rr == ss or rr == uu:
        continue
    ll = cc*(rr-ss)/(rr-uu)
    bound = 4*height(cc)*height(rr)**2*height(ss)*height(uu)
    assert height(ll) <= bound, (rr, ss, uu, cc, ll, bound)
    checked += 1

roots = sp.nroots(F)
alpha = next(sp.re(x) for x in roots
             if abs(sp.im(x)) < 1e-14 and 1 < sp.re(x) < 2)
print("cubic comparison:", gap)
print("saturation residual:", residual)
print("projective identities: PASS")
print(f"rational-height controls: PASS ({checked} tuples)")
print("alpha =", alpha)
print("a =", sp.N(a.subs(h, alpha)))
print("beta = a/h =", sp.N(beta.subs(h, alpha)))
print("target lower exponent =", sp.N((a-a/h).subs(h, alpha)))
print("ALL SCALAR CONTROLS PASS")
