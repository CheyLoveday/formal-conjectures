#!/usr/bin/env python3
"""Exact scalar controls for the two-scale recursion obstruction.

These are symbolic algebra checks, not a graph construction or an asymptotic proof.
"""
import sympy as sp

h, eta, rho, z = sp.symbols("h eta rho z", nonzero=True)
g = h - eta
q = 2 - rho
F = h**3 - 4*h + 2
C = h**2 + 3*h - 2

# Generalized first and second cuts, with x_s=x_u=x_v=1.
Z = (h*q - 2*g + 1)/(h - 1)
L = g + q - 2
U = (h - 3*g + 2 + h*Z)/(h - 1)
U_closed = (h**2*(q + 1) + 2*h - 2 + g*(3 - 5*h))/(h - 1)**2
assert sp.simplify(U - U_closed) == 0

sigma_max = (-F + C*eta - h**2*rho)/(h - 1)**2
assert sp.simplify(U - (g + sigma_max)) == 0
assert sp.simplify(L - (g - rho)) == 0
cut_slack = (C*eta - F - (2*h - 1)*rho)/(h - 1)**2
assert sp.simplify(U - L - cut_slack) == 0

# The small-sum cap from the same cuts is exactly a strengthened first cut.
Z_required = (g - 1)*(h + 2)/h
assert sp.simplify(U - g - h*(Z - Z_required)/(h - 1)) == 0
z_star = h + 1 - 2/h
assert sp.simplify(Z_required.subs(eta, 0) - z_star) == 0
z_old = 1/(h - 1)
assert sp.simplify(Z.subs({eta: 0, rho: 0}) - z_old) == 0
assert sp.simplify(z_old - z_star + F/(h*(h - 1))) == 0

# Original below-cubic cap arithmetic.
a = 2*h - 2
b_old = 1 + 1/(h - 1) - h
b_star = a/h
R = 2*(h - 1)**2/h
delta = -F/(h*(h - 1))
assert sp.simplify(b_old - b_star - delta) == 0
assert sp.simplify(a - b_star - R) == 0
assert sp.simplify(a - b_old - (R - delta)) == 0
g_old = sp.factor(a/b_old)
eta_old = sp.factor(h - g_old)
assert sp.simplify(g_old - 2*(h - 1)**2/(h*(2 - h))) == 0
assert sp.simplify(eta_old + F/(h*(2 - h))) == 0

rho_consistent = (C*eta - F)/(2*h - 1)
rho_small_sum = (C*eta - F)/h**2
assert sp.simplify((rho_consistent - rho_small_sum)
                   - (C*eta - F)*(h - 1)**2/(h**2*(2*h - 1))) == 0

# Exact h=5/3 values.
H = sp.Rational(5, 3)
vals = {
    "R": R,
    "old_reverse": R - delta,
    "a": a,
    "b_old": b_old,
    "b_star": b_star,
    "delta": delta,
    "g_old": g_old,
    "eta_old": eta_old,
    "z_old": z_old,
    "z_star": z_star,
}
expected = {
    "R": sp.Rational(8, 15),
    "old_reverse": sp.Rational(1, 2),
    "a": sp.Rational(4, 3),
    "b_old": sp.Rational(5, 6),
    "b_star": sp.Rational(4, 5),
    "delta": sp.Rational(1, 30),
    "g_old": sp.Rational(8, 5),
    "eta_old": sp.Rational(1, 15),
    "z_old": sp.Rational(3, 2),
    "z_star": sp.Rational(22, 15),
}
for name, want in expected.items():
    got = sp.simplify(vals[name].subs(h, H))
    assert got == want, (name, got, want)
    print(f"h=5/3 {name} = {got}")

for label, eta_expr, expected_pair in [
    ("target", sp.Integer(0), (sp.Rational(1, 63), sp.Rational(1, 75))),
    ("old", eta_old, (sp.Rational(19, 105), sp.Rational(19, 125))),
]:
    rc = sp.simplify(rho_consistent.subs({h: H, eta: eta_expr.subs(h, H)}))
    rss = sp.simplify(rho_small_sum.subs({h: H, eta: eta_expr.subs(h, H)}))
    assert (rc, rss) == expected_pair
    print(f"h=5/3 {label}: rho_consistent={rc}, rho_small_sum={rss}")

sig_target_q2 = sp.simplify(sigma_max.subs({h: H, eta: 0, rho: 0}))
sig_old_q2 = sp.simplify(sigma_max.subs({h: H, eta: eta_old.subs(h, H), rho: 0}))
assert sig_target_q2 == sp.Rational(1, 12)
assert sig_old_q2 == sp.Rational(19, 20)
print(f"h=5/3 target q=2 small-sum overshoot = {sig_target_q2}")
print(f"h=5/3 old-scale q=2 small-sum overshoot = {sig_old_q2}")

# A scalar point inside the target-scale window: cuts hold and U<h, but rho>0.
rr = sp.Rational(1, 70)
LL = sp.simplify(L.subs({h: H, eta: 0, rho: rr}))
UU = sp.simplify(U.subs({h: H, eta: 0, rho: rr}))
y_choice = H - sp.Rational(1, 100)
assert LL < y_choice < UU < H
print(f"scalar-only target-window point: L={LL}, y={y_choice}, U={UU}")

# P_l=a+l*d shift convention and exact Y,W invariance.
a0, d0, ell, r, s, t, u, c, D0, PsB = sp.symbols(
    "a0 d0 ell r s t u c D0 PsB", nonzero=True
)
d_shift = d0 - t/(r - s)
a_shift = a0 + r*t/(r - s)
P_original = a0 + ell*d0
P_shift = sp.expand(a_shift + ell*d_shift)
assert sp.simplify(P_shift - (P_original + (r - ell)*t/(r - s))) == 0
lam = c*(r - s)/(r - u)
D_shift = D0 - t/lam
X_shift = (r - u)*t/(r - s)
Y_change = sp.simplify(X_shift + c*(D_shift - D0))
W_change = sp.simplify(t + lam*(D_shift - D0))
assert Y_change == 0 and W_change == 0
print("P_l=a+l*d shift sign and exact Y,W invariance: PASS")
print("ALL EXACT SCALAR CONTROLS PASS")
print("SCOPE: no fresh graph chain, growing-height model, legal-walk bound, or counterexample is constructed")
