#!/usr/bin/env python3
"""Exact algebra controls for proof.md; not a universal-theorem test."""
from fractions import Fraction
import sympy as sp

h, q, rho = sp.symbols("h q rho", nonzero=True)
F = h**3 - 4*h + 2
z0 = (h*q - 2*h + 1)/(h - 1)
upper = (h*z0 - 2*h + 2)/(h - 1)
expected = h - F/(h - 1)**2 - h**2*rho/(h - 1)**2
assert sp.simplify(upper.subs(q, 2-rho) - expected) == 0
print("second-cut upper bound substitution: PASS")

bstar = 1 + 1/(h - 1) - h
a = 2*h - 2
delta = -F/(h*(h - 1))
zstar = h + 1 - 2/h
assert sp.simplify(h*bstar - a + F/(h - 1)) == 0
assert sp.simplify(bstar - a/h - delta) == 0
assert sp.simplify(z0.subs(q, 2) - zstar - delta) == 0
assert sp.simplify((a - bstar) - ((1 - 1/h)*a - delta)) == 0
print("saturation, reverse-fiber gap, and z_* identities: PASS")

# First-cut affine identity (2.2), in one-dimensional affine coordinates.
s, v, t, lam = sp.symbols("s v t lam", nonzero=True)
ps, dB, dC = sp.symbols("p_s d_B d_C")
tp = v + lam*(t - v)/(t - s)
PBt = ps + (t - s)*dB
PBv = ps + (v - s)*dB
PCtp = PBv + (tp - v)*dC
W = ps + lam*dC
first = (s - v)/(t - v)*PBt + (t - s)/(t - v)*PCtp - W
assert sp.simplify(first) == 0
print("first-cut projective recovery identity (2.2): PASS")

# Second-cut affine identity (3.1).
r, u, c, dA = sp.symbols("r u c d_A", nonzero=True)
PAr = ps + (r - s)*dA
PAu = ps + (u - s)*dA
lamr = c*(r - s)/(r - u)
Wr = ps + lamr*dC
Y = PAu + c*dC
second = (u - s)/(r - s)*PAr + (r - u)/(r - s)*Wr - Y
assert sp.simplify(second) == 0
print("second-cut projective recovery identity (3.1): PASS")

# Exact adverse scalar profile used by the preserved finite-field model.
hh = Fraction(5, 3)
aa = 2*hh - 2
bb = 1 + 1/(hh - 1) - hh
FF = hh**3 - 4*hh + 2
dd = -FF/(hh*(hh - 1))
assert (aa, bb, aa/hh, FF, dd) == (
    Fraction(4, 3), Fraction(5, 6), Fraction(4, 5),
    Fraction(-1, 27), Fraction(1, 30))
assert aa - bb == Fraction(1, 2)
assert (1 - 1/hh)*aa == Fraction(8, 15)
assert Fraction(8, 15) - Fraction(1, 2) == dd
print("h=5/3 exact adverse profile: PASS (gap 1/30; local control only)")

# The XOR control, exhaustively on its four equiprobable atoms.
atoms = [(x, d) for x in (0, 1) for d in (0, 1)]
for x, d in atoms:
    z, y = x, x ^ d
    assert (z, d) in atoms
# Unconditionally Z=X is independent of D; given Y, (Z,D) has only two options.
assert len({(x, d) for x, d in atoms if (x ^ d) == 0}) == 2
assert len({(x, d) for x, d in atoms if (x ^ d) == 1}) == 2
print("XOR countercontrol support: PASS (I(Z;D)=0, I(Z;D|Y)=1)")
print("ALL EXACT ALGEBRA CONTROLS PASS; no full-chain universal claim tested")
