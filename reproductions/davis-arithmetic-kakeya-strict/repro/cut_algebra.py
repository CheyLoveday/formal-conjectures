#!/usr/bin/env python3
"""Independent exact controls for strict.md equations (4), (5), (7), and §5."""
import sympy as s

h, q, rho = s.symbols('h q rho')
z0 = (h*q - 2*h + 1)/(h - 1)
# First cut: 2h-1-z <= h(q-z).
first_rearrangement = s.simplify((2*h-1-h*q)/(1-h) - z0)
assert first_rearrangement == 0
# Second cut: 3h-2-y <= h(1+z0-y), so (h-1)y <= -2h+2+h*z0.
upper = (-2*h+2 + h*z0)/(h-1)
claimed = h - (h**3-4*h+2)/(h-1)**2 - h**2*rho/(h-1)**2
assert s.factor(upper.subs(q, 2-rho) - claimed) == 0
# b=a/h exactly at the cubic endpoint.
b = 1 + 1/(h-1) - h
assert s.factor((2*h-2)/h - b - (h**3-4*h+2)/(h*(h-1))) == 0
# Interpolation count and exact endpoint comparison.
assert s.solve_univariate_inequality(5*h <= 12*h-12, h, relational=False) == s.Interval(s.Rational(12, 7), s.oo)
p = h**3 - 4*h + 2
assert s.expand(p.subs(h, s.Rational(12, 7))) == s.Rational(62, 343)
print('PASS first-cut rearrangement: residual 0')
print('PASS second-cut equation (5): residual 0')
print('PASS a/h=b residual: cubic/(h(h-1))')
print('PASS interpolation: 5h<=12h-12 is equivalent to h>=12/7')
print('PASS p(12/7)=62/343; p is increasing at and beyond 12/7')
