#!/usr/bin/env python3
"""Exact algebra controls for independent_review.md (not a graph counterexample)."""
import sympy as sp

h, q, y = sp.symbols("h q y", nonzero=True)
cubic = h**3 - 4*h + 2
z0_general = (h*q - 2*h + 1)/(h - 1)
z0 = sp.simplify(z0_general.subs(q, 2))
a = 2*h - 2
b = 1 + z0 - h
R = sp.simplify((1 - 1/h)*a)

# Reduce rational-function identities modulo Davis's cubic.
def numerator_remainder_zero(expr):
    expr = sp.together(sp.expand(expr))
    return sp.rem(sp.numer(expr), cubic, h) == 0

assert z0 == 1/(h - 1)
assert numerator_remainder_zero(h*b - a)
assert numerator_remainder_zero(b - a/h)
assert numerator_remainder_zero((a - b) - R)
assert sp.simplify(R - 2*(h - 1)**2/h) == 0

# Check the second-cut upper-bound substitution and the excluded r=u control.
rho = 2 - q
derived_upper = (h*z0_general - 2*h + 2)/(h - 1)
written_upper = h - cubic/(h - 1)**2 - h**2*rho/(h - 1)**2
assert sp.simplify(derived_upper - written_upper) == 0
w_u = 2*h - 3
assert sp.simplify(R - w_u - (2 - h)/h) == 0

# In the q=2, y=h, x_s=x_u=x_v=1 branch, compare the old joint cap
# with the exact joint cap demanded by the reverse-fiber target.
old_joint = 1 + 1/(h - 1)
required_joint = h + a/h
individual_W_requirement = required_joint - 1
delta = sp.simplify(old_joint - required_joint)
assert sp.simplify(required_joint - (h + 2 - 2/h)) == 0
assert sp.simplify(individual_W_requirement - (h + 1 - 2/h)) == 0
assert sp.simplify(z0 - individual_W_requirement - delta) == 0
assert sp.simplify(delta + cubic/(h*(h - 1))) == 0
assert sp.simplify(delta.subs(h, sp.Rational(5, 3)) - sp.Rational(1, 30)) == 0

alpha = next(root for root in sp.real_roots(cubic) if root.evalf() > 1)
alpha_f = float(alpha.evalf(40))
assert 1 < alpha_f < 2
vals = {s: float(sp.N(expr.subs(h, alpha), 30)) for s, expr in
        [("a_y", a), ("z_0", z0), ("b", b), ("R", R)]}
assert abs(vals["b"] - vals["a_y"]/alpha_f) < 1e-12
assert abs(vals["R"] - (1 - 1/alpha_f)*vals["a_y"]) < 1e-12
assert 0 < vals["R"] < 1  # b_u=1 at saturation
w_u_f = float(sp.N(w_u.subs(h, alpha), 30))
assert w_u_f < vals["R"]

print(f"alpha = {alpha_f:.15f}")
print("  ".join(f"{key}={value:.15f}" for key, value in vals.items()))
print("Cubic reductions: h*b=a_y, b=a_y/h, a_y-b=(1-1/h)*a_y: PASS")
print("Endpoint information budget: b_u=1 and 0<R<b_u: PASS")
print(f"Excluded endpoint control: w_u={w_u_f:.15f}<R; R-w_u=(2-h)/h: PASS")
print("Second-cut upper-bound substitution: PASS")
print("Below-alpha control: old_joint-required_joint=delta=-F/(h*(h-1)); delta(5/3)=1/30: PASS")
print("Individual W cap is recorded as sufficient for the one-W route, not necessary for the target")
print("ALL INDEPENDENT ALGEBRA CHECKS PASS")
