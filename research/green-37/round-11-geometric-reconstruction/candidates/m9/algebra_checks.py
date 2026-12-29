#!/usr/bin/env python3
"""Exact h-dependent residual algebra; no numerical optimizer is used."""
import sympy as sp
h = sp.symbols('h', positive=True)
a = 2*h-2
Sigma = h+a/h
R = a-a/h
z0 = 1/(h-1)
delta = 1+z0-Sigma
Delta = Sigma-1-a
assert sp.simplify(R-2*(h-1)**2/h) == 0
assert sp.simplify(delta+(h**3-4*h+2)/(h*(h-1))) == 0
assert sp.simplify(Delta-(h-1)*(2-h)/h) == 0
assert sp.simplify(z0-a-Delta-delta) == 0
# Four expressions for the same target deficit Omega, before o(1).
x,z,K,J,w,L,HO = sp.symbols('x z K J w L H_O')
O1 = w-R
O2 = (1-x)+(z0-z)+K-delta
O3 = (1-x)+Delta-J
O4 = 1+a/h-z-L
# Exact normalized saturation identities used to eliminate variables.
subs_sat = {HO:h+a-w}
assert sp.simplify(O1-(Sigma-HO).subs(subs_sat)) == 0
assert sp.simplify(O2-(Sigma-HO).subs({HO:x+z-K})) == 0
assert sp.simplify(O3-(Sigma-HO).subs({HO:x+a+J})) == 0
assert sp.simplify(O4-(Sigma-HO).subs({HO:z+h-1+L})) == 0
vals = {h:sp.Rational(5,3)}
expected = {a:sp.Rational(4,3), Sigma:sp.Rational(37,15),
            R:sp.Rational(8,15), z0:sp.Rational(3,2),
            delta:sp.Rational(1,30), Delta:sp.Rational(2,15)}
for expression, value in expected.items():
    assert sp.simplify(expression.subs(vals)-value) == 0
assert sp.simplify((1+z0).subs(vals)-sp.Rational(5,2)) == 0
print('EXACT SYMBOLIC RESIDUAL CHECKS PASS')
print('h=5/3: a=4/3, target=37/15, R=8/15, z0=3/2, delta=1/30, Delta=2/15, old cap=5/2')
print('Omega = w-R = (1-x)+(z0-z)+K-delta = (1-x)+Delta-J = 1+a/h-z-L')
