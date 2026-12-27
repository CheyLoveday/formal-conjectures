import sympy as sp

h, q, rho, gamma = sp.symbols('h q rho gamma', nonzero=True)
z0 = (h*q - 2*h + 1)/(h - 1)
y_upper_direct = -2 + h*z0/(h - 1)
y_upper_source = h - (h**3 - 4*h + 2)/(h - 1)**2 - h**2*rho/(h - 1)**2
assert sp.factor(y_upper_direct.subs(q, 2-rho) - y_upper_source.subs(q, 2-rho)) == 0
residual = sp.factor((h - rho - y_upper_source)*(h - 1)**2)
assert sp.simplify(residual - (h**3 - 4*h + 2 + (2*h - 1)*rho)) == 0
a = 2*h - 2
b = 1 + 1/(h - 1) - h
assert sp.simplify(h*b - a + (h**3 - 4*h + 2)/(h - 1)) == 0

s, v, u, t, r, lam, c = sp.symbols('s v u t r lam c', nonzero=True)
a0, d0, e0, f0 = sp.symbols('a0 d0 e0 f0', nonzero=True)
# Normalize the chain by P_s(A)=P_s(B) and P_v(B)=P_v(C).
b0 = a0 + s*(d0-e0)
c0 = b0 + v*(e0-f0)
def P(t0, intercept, direction):
    return intercept + t0*direction
Z = P(s, b0, e0) + lam*f0
tp = v + lam*(t-v)/(t-s)
rhs_Z = (s-v)/(t-v)*P(t, b0, e0) + (t-s)/(t-v)*P(tp, c0, f0)
assert sp.simplify(sp.expand(Z-rhs_Z)) == 0
Y = P(u, a0, d0) + c*f0
rhs_Y = ((u-s)/(r-s)*P(r, a0, d0)
         + (r-u)/(r-s)*(P(s, b0, e0) + c*(r-s)/(r-u)*f0))
assert sp.simplify(sp.expand(Y-rhs_Y)) == 0

print('PASS: first-cut identity, second-cut identity, z0 substitution,')
print('      second-cut upper expression, saturation residual, and hb-a cubic identity.')
print('saturation residual times (h-1)^2 =', residual)
print('hb-a =', sp.factor(h*b-a))
print('cubic(12/7) =', sp.Rational(12,7)**3 - 4*sp.Rational(12,7) + 2)
