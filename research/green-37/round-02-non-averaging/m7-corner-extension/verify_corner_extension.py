#!/usr/bin/env python3
"""Exact checks for the balanced corner-extension obstruction.

This script checks algebra only. It does not verify the arithmetic Kakeya
conjecture or any universal sum-difference inequality.
"""
import sympy as s

beta, gamma, n = s.symbols("beta gamma n", real=True)
alpha = s.nroots(beta**3 - 4*beta + 2, n=60)[-1]


def f(nn, bb=beta):
    return (3*bb**2 + 2*nn*bb - 4*bb - 2*nn + 4) / (bb**2 + nn*bb - nn + 1)


# Basic vertical-fiber and balanced gadget-fiber inequalities.
# B <= gamma-u/beta, B=beta*(2*gamma-3)/(beta-1).
B = beta*(2*gamma - 3)/(beta - 1)
u = (n - 1)*gamma - 2*(n - 2)
recurrence_numerator = s.numer(s.together(B - gamma + u/beta))
expected_numerator = (
    beta**2*gamma - 3*beta**2 + beta*gamma*n - 2*beta*n
    + 4*beta - gamma*n + gamma + 2*n - 4
)
assert s.expand(recurrence_numerator - expected_numerator) == 0
assert s.factor(s.solve(recurrence_numerator, gamma)[0] - f(n)) == 0

# Pendant multiplicity: a vertices, b constraints, d=2*a-4-b, n=a-d.
a, b, d = s.symbols("a b d", real=True)
rho = a*gamma - b
t = d*(gamma - 1)
u_from_gadget = s.expand(rho - gamma - t)
u_after_substitution = s.expand(u_from_gadget.subs({d: a-n, b: 2*a-4-(a-n)}))
assert s.expand(u_after_substitution - u) == 0

# Comparison of the n-gadget and Katz--Tao corner maps.
difference = s.factor(f(n) - f(3))
expected_difference = -(
    (beta - 1)*(n - 3)*(beta**2 - 4*beta + 2)
    / ((beta**2 + 3*beta - 2)*(beta**2 + n*beta - n + 1))
)
assert s.factor(difference - expected_difference) == 0

# Monotonicity numerator and bounds in beta.
derivative_numerator = s.numer(s.together(s.diff(f(n), beta)))
expected_derivative_numerator = n*beta**2 + 4*beta**2 - 2*n*beta - 2*beta + 2*n - 4
assert s.expand(derivative_numerator - expected_derivative_numerator) == 0
assert s.expand(derivative_numerator - (n*(beta**2 - 2*beta + 2) + 4*beta**2 - 2*beta - 4)) == 0
assert s.factor((2-f(n))*(beta**2+n*beta-n+1) - (-beta**2+4*beta-2)) == 0
assert s.factor((f(n)-1)*(beta**2+n*beta-n+1) - (2*beta**2+(n-4)*beta-n+3)) == 0

# Fixed-point polynomial.
p_n = s.expand(s.numer(s.together(f(n)-beta)))
expected_p = -(beta**3 + (n-3)*beta**2 + (5-3*n)*beta + 2*n-4)
assert s.expand(p_n-expected_p) == 0

# Adverse control 1: a pendant (a,b)=(4,3), if t is omitted.
fake4 = (3*beta**2 + 3*beta - 3)/(beta**2 + 4*beta - 3)
# Adverse control 2: the first integral candidate (a,b)=(6,7).
fake67 = (3*beta**2 + 7*beta - 7)/(beta**2 + 6*beta - 5)
corrected67 = f(5)

print(f"alpha = {s.N(alpha, 40)}")
print(f"f_n-f_3 = {difference}")
p_at_alpha = beta**3+(n-3)*beta**2+(5-3*n)*beta+2*n-4
p3_at_alpha = beta**3-4*beta+2
assert s.expand(p_at_alpha-p3_at_alpha-(n-3)*(beta-1)*(beta-2)) == 0
print("fixed-point residual P_n(alpha) = (n-3)*(alpha-1)*(alpha-2), where P_n=beta^3+(n-3)*beta^2+(5-3*n)*beta+2*n-4")
for label, expr in [
    ("pendant, multiplicity omitted", fake4),
    ("pendant, multiplicity included", f(3)),
    ("(6,7), multiplicity omitted", fake67),
    ("(6,7), multiplicity included", corrected67),
]:
    value = expr.subs(beta, alpha)
    print(f"{label}: f(alpha) = {s.N(value, 30)}; f(alpha)-alpha = {s.N(value-alpha, 30)}")

assert fake4.subs(beta, alpha) < alpha
assert abs(f(3).subs(beta, alpha)-alpha) < s.Float("1e-35")
assert fake67.subs(beta, alpha) < alpha
assert corrected67.subs(beta, alpha) > alpha
print("All symbolic identities and signed adverse controls passed.")
