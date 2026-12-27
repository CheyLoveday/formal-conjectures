"""Independent exact controls for strict.md lines 72-157 and 277-298.
This is not the author's gap_check.py and uses no quantitative-gap input.
"""
import sympy as s
h, q, rho, gamma, z = s.symbols('h q rho gamma z')
C = h**3 - 4*h + 2
z0 = (h*q - 2*h + 1)/(h - 1)
# First cut: 2h-1-z <= gamma(q-z), with gamma>1.
first_boundary = s.solve(s.Eq(2*h-1-z, gamma*(q-z)), z)[0]
assert s.factor(first_boundary - (gamma*q-2*h+1)/(gamma-1)) == 0
assert s.factor(s.limit(first_boundary, gamma, h) - z0) == 0
# Second cut boundary and its gamma -> h limit.
y_boundary = s.solve(s.Eq(3*h-2-z, gamma*(1+z0-z)), z)[0]
y_upper = (h*(1+z0)-3*h+2)/(h-1)
assert s.factor(s.limit(y_boundary, gamma, h) - y_upper) == 0
claimed = h-C/(h-1)**2-h**2*rho/(h-1)**2
assert s.factor(y_upper.subs(q, 2-rho)-claimed) == 0
# Saturation residual: upper minus lower, with lower=h-rho.
residual = s.factor((claimed-(h-rho))*(h-1)**2)
assert residual == s.factor(-C-(2*h-1)*rho)
# Endpoint identities.
a = 2*h-2
b = 1+1/(h-1)-h
assert s.factor(b-a/h) == s.factor(-C/(h*(h-1)))
assert s.factor(z0.subs(q, 2)) == 1/(h-1)
assert s.factor(C.subs(h, s.Rational(3, 2))) == s.Rational(-5, 8)
assert s.factor(C.subs(h, s.Rational(12, 7))) == s.Rational(62, 343)
# 5h <= 12h-12 iff h >= 12/7 (h positive).
assert s.solve_univariate_inequality(5*h <= 12*h-12, h, relational=False) == s.Interval(s.Rational(12, 7), s.oo)
print('PASS: first-cut boundary and gamma limit')
print('PASS: second-cut boundary and gamma limit')
print('PASS: (upper-lower)*(h-1)^2 =', residual)
print('PASS: b-a/h =', s.factor(b-a/h))
print('PASS: z0(q=2) = 1/(h-1)')
print('PASS: C(3/2) = -5/8; C(12/7) = 62/343')
print('PASS: 5h <= 12h-12 exactly when h >= 12/7')
print('largest cubic root =', max(s.nroots(C)))
