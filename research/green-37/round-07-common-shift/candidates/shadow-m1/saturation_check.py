#!/usr/bin/env python3
"""Exact scalar controls for direct_saturation_proof.md (not a model check)."""
import sympy as sp

h, rho = sp.symbols("h rho", positive=True)
F = h**3 - 4*h + 2
q = 2 - rho
z0 = (h*q - 2*h + 1)/(h - 1)
# Upper bound obtained from 3h-2-y <= h(1+z0-y).
y_upper = sp.simplify((h*(1 + z0) - 3*h + 2)/(h - 1))
claimed_upper = h - F/(h - 1)**2 - h**2*rho/(h - 1)**2
assert sp.factor(y_upper - claimed_upper) == 0
assert sp.simplify(z0.subs(rho, 0) - 1/(h - 1)) == 0

b_old = 1 + 1/(h - 1) - h
a = 2*h - 2
delta = -F/(h*(h - 1))
assert sp.factor(b_old - a/h - delta) == 0
assert sp.factor(b_old - a/h) == sp.factor(delta)

R = (1 - 1/h)*a
w_u = 2*h - 3
assert sp.factor(R - w_u - (2 - h)/h) == 0
assert sp.factor(1 - R) == sp.factor((2*h - 1)*(2 - h)/h)
# At h=alpha, F=0 gives the exact required cap; below alpha delta is positive.
# Locate the root in (1,2) numerically only for the scope certificate.
roots = sp.nroots(F)
real_roots = sorted(float(sp.re(r)) for r in roots if abs(float(sp.im(r))) < 1e-12)
alpha_float = next(r for r in real_roots if 1 < r < 2)
assert abs(alpha_float - 1.675130870566646) < 1e-12
for x in (sp.Rational(6, 5), sp.Rational(3, 2), sp.Rational(5, 3)):
    assert x < alpha_float
    assert F.subs(h, x) < 0
    assert delta.subs(h, x) > 0
    assert (1 - R).subs(h, x) > 0

assert sp.simplify(delta.subs(h, sp.Rational(5, 3))) == sp.Rational(1, 30)
assert sp.simplify(b_old.subs(h, sp.Rational(5, 3))) == sp.Rational(5, 6)
assert sp.simplify((a/h).subs(h, sp.Rational(5, 3))) == sp.Rational(4, 5)
assert sp.simplify(R.subs(h, sp.Rational(5, 3))) == sp.Rational(8, 15)

print("PASS: second-cut upper bound and q=2 z0 identities are exact")
print("PASS: b_old-a/h=delta=-F/(h(h-1)); cubic gives exact margin")
print("PASS: 1-R=(2h-1)(2-h)/h and h=5/3 deficit is 1/30")
print("PASS: excluded r=u falls short by R-w_u=(2-h)/h")
print(f"PASS: cubic root alpha={alpha_float:.15f}; sampled below-cubic deficits positive")
print("SCOPE: scalar algebra only; no finite model or below-cubic counterexample")
