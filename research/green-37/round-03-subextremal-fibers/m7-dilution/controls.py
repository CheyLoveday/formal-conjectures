"""Exact controls for dilution_interpolation.md.

These are scalar algebra controls, not graph realizations and not proofs of
(Stab), (Rate), or any finite-slope exponent.
"""
import sympy as s

h, t, k, L = s.symbols("h t k L", positive=True)
F = h**3 - 4*h + 2
a = 2*h - 2
b = 1 + 1/(h - 1) - h
delta = h*b - a
beta = (1 - t) + t*b
alpha = (1 - t)*h + t*a
Gamma = h*(1 - b)

# Product and output identities.
assert s.factor(delta + F/(h - 1)) == 0
assert s.factor(alpha - (h*beta - t*delta)) == 0
assert s.factor(Gamma - ((2 - h) - delta)) == 0
assert s.factor(Gamma - h*(h**2 - h - 1)/(h - 1)) == 0
assert s.factor(h*beta - (h - t*Gamma)) == 0

# Exact rearrangement of the interpolation inequality.
eta, eps = s.symbols("eta eps", nonnegative=True)
inequality_residual = (k + 1)*(h - t*Gamma + eps) - k*(h - eta)
margin = (k + 1)*t*Gamma - h - k*eta - (k + 1)*eps
assert s.expand(inequality_residual + margin) == 0

# Golden-ratio endpoint.
phi = (1 + s.sqrt(5))/2
assert s.simplify((h*(h - 1) - 1).subs(h, phi)) == 0
assert s.simplify(Gamma.subs(h, phi)) == 0
Q = (2 - h)*(h - 1) + (L + 1)*F
assert s.simplify(Q.subs(h, phi) - L*(2 - s.sqrt(5))) == 0
Q1 = s.expand(Q.subs(L, 1))
assert Q1 == 2*h**3 - h**2 - 5*h + 2
q1_roots = s.nroots(Q1)
q1_middle = [z for z in q1_roots if z.is_real and 1 < float(z) < 2][0]
assert abs(float(q1_middle) - 1.64853527218164) < 1e-13

# The actual cubic root and the popular-intersection polynomial.
alpha_root = max(s.real_roots(F), key=lambda z: float(z))
P = 5*h**2 - 12*h + 6
cs = 2*(a - 1) - b
assert s.factor(cs - P/(h - 1)) == 0
p_roots = s.solve(P, h)
p_minus, p_plus = sorted(p_roots, key=float)
assert p_minus == (6 - s.sqrt(6))/5
assert p_plus == (6 + s.sqrt(6))/5
assert bool(p_minus < 1)
# Exact rational separators: alpha < 42/25 < p_plus.
r = s.Rational(42, 25)
assert bool(alpha_root < r)
assert bool(p_plus > r)
assert F.subs(h, r) == s.Rational(2704, 125000)
assert P.subs(h, r) == s.Rational(-6, 125)
# P opens upward and is negative on (1, alpha).
assert s.LC(P, h) > 0
for z in (s.Rational(3, 2), s.Rational(8, 5), s.Rational(167, 100)):
    assert 1 < z < alpha_root
    assert bool(P.subs(h, z) < 0)
cs_alpha = float(cs.subs(h, alpha_root))
assert abs(cs_alpha - (-0.105539951258785)) < 1e-14
assert abs(float((h*b - a).subs(h, alpha_root))) < 1e-12

# Reserved-zero interpolation and the size-calibrated gain.
reserved_residual = 1 + k*(h - t*Gamma + eps) - k*(h - eta)
reserved_margin = k*t*Gamma - 1 - k*eta - k*eps
assert s.expand(reserved_residual + reserved_margin) == 0
assert s.factor(h - alpha - t*(2 - h)) == 0
R = (2 - h)*(h - 1) + L*F
assert s.expand(R.subs(L, 1) - h*(h**2 - h - 1)) == 0
assert s.simplify(R.subs(h, phi) - (1 - L)*(s.sqrt(5) - 2)) == 0

# Zero-loss margin at t=1 is exactly the usual cap comparison.
m0 = s.expand(margin.subs({eta: 0, eps: 0, t: 1}))
assert s.factor(m0 - ((k + 1)*Gamma - h)) == 0
# (k+1)*Gamma-h = h*(k+1)*(k/(k+1)-b).
assert s.factor(m0 - h*(k - (k + 1)*b)) == 0

# Scalar countermodel to an automatic qualitative-to-diagonal inference:
# eta=t**(1/k) tends to zero for each fixed k, but is never o(t), k>=1.
# We check its ratio to t symbolically; this is not a graph construction.
for integer_k in (1, 2, 5, 20):
    ratio = t**(s.Rational(1, integer_k) - 1)
    if integer_k == 1:
        assert ratio == 1
    else:
        assert s.limit(ratio, t, 0, dir="+") is s.oo

print("All exact algebra assertions passed.")
print("alpha =", s.N(alpha_root, 18))
print("P upper root =", s.N(p_plus, 18))
print("2(a-1)-b at alpha =", s.N(cs.subs(h, alpha_root), 18))
print("Q_1 middle root =", s.N(q1_middle, 18))
print("Scalar error countermodel: eta=t^(1/k), fixed-k convergence but never eta=o(t), k>=1.")
print("No graph/distribution realization or structure-stability proof is claimed.")
