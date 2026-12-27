"""Independent exact controls for the general-h cuts in strict.md.

This checks scalar algebra only. It does not run or import the author's code,
and it does not construct a graph or certify the entropy/recovery premises.
"""
import sympy as s

h, rho, xs, xu, xv, qbar, y, z = s.symbols(
    "h rho xs xu xv qbar y z", real=True
)
d = h - 1
F = h**3 - 4*h + 2
q = 2 - rho

# General first-cut upper bound, before using x_v <= 1.
z_hat = (xv - h*rho)/d
z_0 = (1 - h*rho)/d
assert s.simplify(z_0 - z_hat - (1-xv)/d) == 0

# General second-cut lower and upper bounds in the limit.
L = h + q - xu - xv
U = h*z_hat/d + (xs + xv - 2*h)/d

# S <= 0 is d^2*(L-U) <= 0.
S = (F + (2*h-1)*rho + (h-1)*(1-xs)
     + (h-1)**2*(1-xu) + h**2*(1-xv))
assert s.factor(d**2*(L-U) - S) == 0

# Dropping the three nonnegative projection deficits gives the source residual.
S_simple = F + (2*h-1)*rho
assert s.factor(S - S_simple
                - (h-1)*(1-xs) - (h-1)**2*(1-xu) - h**2*(1-xv)) == 0

# A nonmaximizing triple has qbar in L but global q in z_hat.
L_bar = h + qbar - xu - xv
assert s.factor(d**2*(L_bar-U) - (S-d**2*(q-qbar))) == 0

# Conditional fiber exponents using the sharper and the source's z bound.
a = 3*h - xs - xv - y
b_hat = 1 + z_hat - y
b_0 = 1 + z_0 - y
assert s.factor(a-h*b_hat - d*(y-U)) == 0
U_0 = h*z_0/d + (xs + xv - 2*h)/d
assert s.factor(a-h*b_0 - d*(y-U_0)) == 0

# Under all the source's endpoint saturation conclusions, but at general h.
a_sat = 2*h-2
b_sat = s.factor(1 + 1/d - h)
assert s.factor(b_sat - h*(2-h)/d) == 0
assert s.factor(h*b_sat-a_sat + F/d) == 0
assert s.factor(b_sat-a_sat/h + F/(h*d)) == 0
assert s.factor(6*a_sat-5*h - (7*h-12)) == 0
assert s.factor(6*b_sat-5 + (3*h-5)*(2*h+1)/d) == 0

# A non-saturated scalar point satisfying both cuts and immediate
# nonnegativity/conditional-entropy bounds at h=3/2. This is not a graph.
pt = {h: s.Rational(3, 2), rho: s.Rational(1, 4),
      xs: 1, xu: 1, xv: 1, y: s.Rational(3, 2)}
checks = {
    "rho_nonnegative": rho.subs(pt) >= 0,
    "q_at_most_2": q.subs(pt) <= 2,
    "first_cut_equality": s.simplify(z_hat.subs(pt)-s.Rational(5, 4)) == 0,
    "second_cut_lower": y.subs(pt) >= L.subs(pt),
    "second_cut_upper": y.subs(pt) <= U.subs(pt),
    "residual_negative": S.subs(pt) < 0,
    "joint_pair_bound": q.subs(pt) <= (xu+xv).subs(pt),
    "z_lower": z_hat.subs(pt) >= (h-xv).subs(pt),
    "z_upper": z_hat.subs(pt) <= (2*h-xv).subs(pt),
    "A_given_Y_nonnegative": a.subs(pt) >= 0,
    "X_given_Y_nonnegative": (h+q-xv-y).subs(pt) >= 0,
    "fiber_strictly_subextremal": a.subs(pt) < (h*b_0).subs(pt),
}
assert all(checks.values()), checks

print("PASS: all exact symbolic identities")
print("z_0 - z_hat =", s.factor(z_0-z_hat))
print("S = d^2*(L-U) =", s.factor(S))
print("nonmaximizing slack =", s.factor(d**2*(q-qbar)))
print("saturated h*b-a =", s.factor(h*b_sat-a_sat))
print("saturated b-a/h =", s.factor(b_sat-a_sat/h))
print("6*b_sat-5 =", s.factor(6*b_sat-5))
print("scalar point:")
for key in ("h", "rho", "q", "L", "y", "U", "z_hat", "a", "b_0", "S"):
    value = {"h": h, "rho": rho, "q": q, "L": L, "y": y,
             "U": U, "z_hat": z_hat, "a": a, "b_0": b_0, "S": S}[key]
    print(" ", key, "=", s.factor(value.subs(pt)))
print("a/b_0 =", s.factor((a/b_0).subs(pt)), "; h =", h.subs(pt))
print("PASS:", len(checks), "scalar feasibility checks")
