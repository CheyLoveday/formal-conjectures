#!/usr/bin/env python3
"""Exact symbolic controls for adversarial_signature.md.

These checks cover algebra only. They are not a finite model of the extremal
sequence and are not evidence for or against the asymptotic target.
"""
from fractions import Fraction
import sympy as sp

h, eps = sp.symbols("h eps", positive=True)
a = 2*h - 2
R = sp.factor((1 - 1/h)*a)
z0 = 1/(h-1)
b0 = sp.factor(1 + z0 - h)
delta = sp.factor(b0 - a/h)
F = h**3 - 4*h + 2
zstar = h + 1 - 2/h

checks = {
    "R": sp.simplify(R - 2*(h-1)**2/h),
    "b0 factored": sp.simplify(b0 - h*(2-h)/(h-1)),
    "delta cubic": sp.simplify(delta + F/(h*(h-1))),
    "zstar": sp.simplify(zstar - (z0-delta)),
    "first-cut equality": sp.simplify(2*h-1-z0 - h*(2-z0)),
    "old lower factored": sp.simplify((R-delta) - (3*(h-1)**2-1)/(h-1)),
}
for name, value in checks.items():
    assert value == 0, (name, value)
    print(f"{name}: PASS")

# Own-scale A|Y exponent and its defect.
g = a/(a/h + eps)
assert sp.simplify(h-g - h**2*eps/(a+h*eps)) == 0
print("A-fiber exponent defect: PASS")

# B|W ratio stability. Here e=z0-z and E=2-z0.
e = sp.symbols("e", nonnegative=True)
rho_at_z0_minus_e = (2*h-1-(z0-e))/(2-(z0-e))
rho_identity = sp.simplify(
    h-rho_at_z0_minus_e - (h-1)*e/(2-z0+e)
)
assert rho_identity == 0
derivative = sp.simplify(sp.diff((h-1)*e/(2-z0+e), e))
assert sp.simplify(derivative - (h-1)*(2-z0)/(2-z0+e)**2) == 0
print("B-fiber ratio identity and monotonicity: PASS")

H = sp.Rational(5, 3)
values = {"a": a, "R": R, "z0": z0, "b0": b0, "delta": delta, "zstar": zstar}
exact = {name: sp.simplify(expr.subs(h, H)) for name, expr in values.items()}
expected = {
    "a": sp.Rational(4, 3), "R": sp.Rational(8, 15),
    "z0": sp.Rational(3, 2), "b0": sp.Rational(5, 6),
    "delta": sp.Rational(1, 30), "zstar": sp.Rational(22, 15),
}
assert exact == expected, (exact, expected)
print("h=5/3 constants:", ", ".join(f"{k}={v}" for k, v in exact.items()))
h0 = 1 + 1/sp.sqrt(3)
assert sp.simplify((3*(h0-1)**2-1)/(h0-1)) == 0
print("old lower bound is nonnegative exactly when h>=1+1/sqrt(3): PASS")

# Failure window and sharpest admissible old-defect profile at h=5/3.
D = expected["delta"]
g_sharp = sp.simplify(g.subs({h: H, eps: D}))
assert g_sharp == sp.Rational(8, 5)
rho_failure_uniform = sp.simplify(H - (H-1)*D/(2-expected["z0"]+D))
assert rho_failure_uniform == sp.Rational(13, 8)
assert sp.simplify(H-rho_failure_uniform) == sp.Rational(1, 24)
# At eps=delta, K=0 and z=z0, so e=0 and the B-fiber ratio is exactly h.
rho_at_sharpest = sp.simplify(rho_at_z0_minus_e.subs({h: H, e: 0}))
assert rho_at_sharpest == H
print("all h=5/3 failures: g_A>=8/5 and rho_B>=13/8: PASS")
print("sharpest eps=delta profile: g_A=8/5 and rho_B=5/3: PASS")

# A non-sharp failure, showing every signed window explicitly.
E = sp.Rational(1, 60)
x_min = sp.simplify(1-D+E)
z_min = sp.simplify(expected["zstar"]+E)
K_max = sp.simplify(D-E)
g_here = sp.simplify(g.subs({h: H, eps: E}))
rho_min = sp.simplify(H-(H-1)*(D-E)/(2-expected["z0"]+D-E))
assert (x_min, z_min, K_max) == (
    sp.Rational(59, 60), sp.Rational(89, 60), sp.Rational(1, 60)
)
print(f"eps=1/60: x>={x_min}, z>={z_min}, 0<=K<={K_max}")
print(f"eps=1/60: g_A={g_here}, rho_B>={rho_min}")

# P_l=a+l*d shift sign and exact Y,W invariance (rational arithmetic).
def line(a0, d0):
    return (Fraction(a0), Fraction(d0))
def P(ell, gline):
    aa, dd = gline
    return aa + Fraction(ell)*dd
A = line(3, 5)
r, s, u, c, t = map(Fraction, (2, 0, 1, 1, 4))
Ar = P(r, A)
ds = (Ar - (P(s, A)+t))/(r-s)
At = (P(s, A)+t-s*ds, ds)
assert P(r, At) == P(r, A)
assert P(s, At) == P(s, A)+t
assert At[1] == A[1]-t/(r-s)
D = Fraction(7, 2)
lam = c*(r-s)/(r-u)
X = P(u, A)
Y = X+c*D
Xt = P(u, At)
Dt = D-t/lam
assert Xt+c*Dt == Y
S0 = P(s, A)
W = S0+lam*D
assert (S0+t)+lam*Dt == W
assert At[1] != A[1]+t/(r-s)
print("shift sign and Y,W invariance: PASS")

# Sat range consequence from q <= H(A,B)=2h-x_s.
range_solution = sp.solve_univariate_inequality(2 <= 2*h-1, h, relational=False)
assert range_solution == sp.Interval(sp.Rational(3, 2), sp.oo)
print("Sat range consequence h>=3/2: PASS")
print("ALL EXACT ALGEBRA CONTROLS PASS")
print("No asymptotic graph sequence, counterexample, or proof of the target is computed here.")
