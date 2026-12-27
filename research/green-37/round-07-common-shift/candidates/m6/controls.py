#!/usr/bin/env python3
"""Exact scalar/projective controls for direct_entropy.md.

These checks do not test the asymptotic graph-entropy premises or construct a
below-cubic common-shift reservoir.
"""
import sympy as sp

h, q, r, s, u, c, t, sigma = sp.symbols("h q r s u c t sigma", nonzero=True)
X, Z, xi, D = sp.symbols("X Z xi D")

# Projective identity (2.5).
alpha = (u-s)/(r-s)
beta = (r-u)/(r-s)
lam = c*(r-s)/(r-u)
# Interpolation on A: xi=P_s(A)=((r-s)X+(s-u)Z)/(r-u).
xi_from_X_Z = ((r-s)*X+(s-u)*Z)/(r-u)
W = xi + lam*D
expr = alpha*Z + beta*W - (X+c*D)
assert sp.simplify(expr.subs(xi, xi_from_X_Z)) == 0
assert sp.simplify(alpha*Z + beta*xi_from_X_Z - X) == 0
print("projective Y identity and interpolation: PASS")

# Both direction conventions P_l=a+sigma*l*d, sigma^2=1.
# The projection interpolation and anchors determine d_t-d=-sigma*t/(r-s).
d, a = sp.symbols("d a", nonzero=True)
d_t = d-sigma*t/(r-s)
a_t = a+r*t/(r-s)  # uses sigma^2=1 after fixing P_r
for ell in [r, s, u]:
    P = a+sigma*ell*d
    P_t = a_t+sigma*ell*d_t
    expected = P+(r-ell)*t/(r-s)
    # sigma is a formal sign; reduce modulo sigma^2-1.
    diff = sp.rem(sp.expand((P_t-expected)*sigma), sigma**2-1, sigma)
    assert sp.simplify(diff) == 0, (ell, diff)
print("projection interpolation in both sign conventions: PASS")

# Y and W invariance under the campaign's shift formulas.
X_t = X+(r-u)*t/(r-s)
D_t = D-t/lam
assert sp.simplify(X_t+c*D_t-(X+c*D)) == 0
assert sp.simplify(xi+t+lam*D_t-(xi+lam*D)) == 0
print("exact shifted Y and W invariance: PASS")

# Davis saturation algebra.
F = h**3-4*h+2
z0_general = (h*q-2*h+1)/(h-1)
assert sp.simplify(z0_general.subs(q, 2)-1/(h-1)) == 0
# The second-cut inequality (h-1)y <= h*z0-2h+2 and q=2-rho.
y, rho = sp.symbols("y rho", nonzero=True)
y_upper = (h*z0_general-2*h+2)/(h-1)
claimed_upper = h-F/(h-1)**2-h**2*rho/(h-1)**2
assert sp.simplify(y_upper.subs(q, 2-rho)-claimed_upper) == 0
# Combining y>=h-rho with y<=claimed_upper gives F+(2h-1)rho<=0.
combined = sp.simplify((h-rho-claimed_upper)*(h-1)**2)
assert sp.simplify(combined-(F+(2*h-1)*rho)) == 0
z0 = 1/(h-1)
aexp = 2*h-2
b = 1+z0-h
delta = sp.simplify(b-aexp/h)
assert sp.simplify(delta+F/(h*(h-1))) == 0
assert sp.rem(sp.numer(sp.together(h*b-aexp)), F, h) == 0
print("old-cap deficit delta=-F/(h(h-1)): PASS")

# Relaxed reservoir margin.
ell = sp.simplify((1-1/h)*aexp)
Delta = sp.simplify(h-1-ell)
assert ell == 2*(h-1)**2/h
assert sp.simplify(Delta-(h-1)*(2-h)/h) == 0
R = ell
assert sp.simplify((aexp-b)-(R-delta)) == 0
print("reservoir exponents and positive margin formulas: PASS")

vals = {h: sp.Rational(5, 3)}
assert sp.simplify(aexp.subs(vals)-sp.Rational(4, 3)) == 0
assert sp.simplify(b.subs(vals)-sp.Rational(5, 6)) == 0
assert sp.simplify(ell.subs(vals)-sp.Rational(8, 15)) == 0
assert sp.simplify(delta.subs(vals)-sp.Rational(1, 30)) == 0
assert sp.simplify((aexp-b).subs(vals)-sp.Rational(1, 2)) == 0
assert sp.simplify(Delta.subs(vals)-sp.Rational(2, 15)) == 0
print("h=5/3 exact profile: a=4/3, b=5/6, ell=8/15, delta=1/30, Delta=2/15")

# At the actual cubic endpoint the cap deficit vanishes.
alpha_root = sp.nroots(sp.Poly(F, h))[1]
# Select the root in (1,2), independent of nroots ordering.
roots = [sp.N(x) for x in sp.nroots(sp.Poly(F, h))]
alpha_real = [x for x in roots if abs(sp.im(x)) < 1e-14 and 1 < float(sp.re(x)) < 2]
assert len(alpha_real) == 1
assert abs(float(delta.subs(h, alpha_real[0]))) < 1e-12
print("cubic endpoint numerical cross-check:", alpha_real[0], "delta=0")

print("ALL EXACT SCALAR/PROJECTIVE CONTROLS PASS")
print("NOT CHECKED: asymptotic graph entropy, below-cubic reservoir existence, full countermodel")
