#!/usr/bin/env python3
"""Exact rational/symbolic checks of the threshold identities used in THEOREM.md.
SymPy verifies the general identities in h (and gamma); Fractions verify the h=5/3 values.
Exit 0 iff all pass."""
from fractions import Fraction as F
import sympy as sp

h, g, Q, xv = sp.symbols('h gamma Q x_v')
a = 2*h - 2
T = h + a/h
R = a - a/h
z0 = 1/(h - 1)
delta = sp.simplify(1 + z0 - T)
checks = []
def chk(name, expr):
    e = sp.simplify(sp.expand(expr))
    ok = e == 0
    checks.append(ok); print(f"{name}: residual {e} -> {'PASS' if ok else 'FAIL'}")
chk("delta(h) = (4h-2-h^3)/(h(h-1))", delta - (4*h - 2 - h**3)/(h*(h - 1)))
chk("1 + z0 - h - a/h = delta(h)", 1 + z0 - h - a/h - delta)
chk("1 - delta = a/h + h - z0", 1 - delta - (a/h + h - z0))
chk("z0 - delta = a/h + h - 1", z0 - delta - (a/h + h - 1))
chk("R(h) = a - a/h = 2(h-1)^2/h", R - 2*(h-1)**2/h)
eps = sp.simplify(delta*(h - 1)/h)
chk("eps(h) = delta(h)(h-1)/h = (4h-2-h^3)/h^2", eps - (4*h - 2 - h**3)/h**2)
chk("z0 - z0(h,Q,xv) = (h(2-Q)+(1-xv))/(h-1)", z0 - (h*Q - 2*h + xv)/(h - 1) - (h*(2 - Q) + (1 - xv))/(h - 1))
chk("z0(h,2-eps,1) = z0 - delta", (h*(2 - eps) - 2*h + 1)/(h - 1) - (z0 - delta))
# gamma-dependent forced near-attainment threshold (second cut, Sat scalars, x_v=1)
zeta = a/g + h - 1
eps_g = sp.simplify(2 - ((g - 1)*zeta + 2*h - 1)/g)
chk("limit_{gamma->h} eps_gamma(h) = eps(h)", sp.simplify(sp.limit(eps_g, g, h)) - eps)
# exact values at h=5/3
H = F(5, 3)
vals = dict(a=2*H-2, T=H+(2*H-2)/H, R=2*(H-1)**2/H, z0=1/(H-1), delta=(4*H-2-H**3)/(H*(H-1)), eps=(4*H-2-H**3)/H**2)
expect = dict(a=F(4, 3), T=F(37, 15), R=F(8, 15), z0=F(3, 2), delta=F(1, 30), eps=F(1, 75))
for k in vals:
    ok = vals[k] == expect[k]; checks.append(ok)
    print(f"h=5/3: {k} = {vals[k]} (expected {expect[k]}) -> {'PASS' if ok else 'FAIL'}")
extra = [("1-delta", 1 - vals['delta'], F(29, 30)), ("z0-delta", vals['z0'] - vals['delta'], F(22, 15)),
         ("a/h", vals['a']/H, F(4, 5)), ("delta(h-1)", vals['delta']*(H-1), F(1, 45)), ("h*eps/(h-1)=delta", H*vals['eps']/(H-1), vals['delta'])]
for name, got, exp in extra:
    ok = got == exp; checks.append(ok); print(f"h=5/3: {name} = {got} -> {'PASS' if ok else 'FAIL'}")
# eps_gamma at gamma = h+0.01, h+0.1: exact rationals; the threshold decreases to eps(h) from ABOVE
vals_e = []
for dd in (F(1, 1000), F(1, 100), F(1, 10)):
    gg = H + dd
    zeta_g = vals['a']/gg + H - 1
    e_g = 2 - ((gg - 1)*zeta_g + 2*H - 1)/gg
    vals_e.append((dd, e_g))
    ok = e_g > vals['eps']
    checks.append(bool(ok)); print(f"h=5/3, gamma=h+{dd}: eps_gamma={e_g} (~{float(e_g):.6f}) > eps(h)=1/75 (~{float(vals['eps']):.6f}) -> {'PASS' if ok else 'FAIL'}")
mono = vals_e[0][1] < vals_e[1][1] < vals_e[2][1]
checks.append(bool(mono)); print(f"h=5/3: eps_gamma decreasing as gamma downarrow h: {mono} -> {'PASS' if mono else 'FAIL'}")
# symbolic: eps_gamma - eps(h) has a positive leading coefficient in (gamma-h) on 3/2<h<alpha (checked at sample points)
d = sp.symbols('d', positive=True)
diff = sp.simplify(eps_g.subs(g, h + d) - eps)
lead = sp.simplify(sp.expand(sp.series(diff, d, 0, 2).removeO()))
samples = [float(lead.subs(h, hh).subs(d, 0.001)) for hh in (1.55, 1.6, 5/3, 1.67)]
ok = all(v > 0 for v in samples); checks.append(ok)
print(f"eps_gamma-eps(h) ~ coeff*d with coeff {sp.simplify(lead/d)} ; samples {samples} -> {'PASS' if ok else 'FAIL'}")
print("ALL_THRESHOLDS_PASS" if all(checks) else "THRESHOLD_FAILURE")
raise SystemExit(0 if all(checks) else 1)
