#!/usr/bin/env python3
"""Exact rational controls for the primary-source transfer residual.

These checks cover scalar identities and source-file custody only.  They do
not test the asymptotic graph premise or construct a full-premise law.
"""
from hashlib import sha256
from pathlib import Path
import sympy as sp

h = sp.symbols("h", positive=True)
F = h**3 - 4*h + 2
a = 2*h - 2
bstar = 1 + 1/(h - 1) - h
Told = h/(h - 1)

checks = []
def check(name, value):
    value = sp.simplify(value)
    if value != 0:
        raise AssertionError(f"{name}: residual {value}")
    checks.append(name)
    print(f"PASS {name}: residual 0")

check("target reverse exponent", 2*(sp.Rational(5, 3)-1)**2/sp.Rational(5, 3) - sp.Rational(8, 15))
check("target joint cap", sp.Rational(5, 3) + (2*sp.Rational(5, 3)-2)/sp.Rational(5, 3) - sp.Rational(37, 15))
check("target K gain", 1 + sp.Rational(3, 2) - sp.Rational(37, 15) - sp.Rational(1, 30))
check("old cap", 1 + 1/(sp.Rational(5, 3)-1) - sp.Rational(5, 2))
check("bstar-minus-a_over_h", bstar - a/h + F/(h*(h-1)))
check("inner-extremality-residual", h*bstar - a + F/(h-1))

at = lambda expr: sp.simplify(expr.subs(h, sp.Rational(5, 3)))
print("VALUE bstar(5/3) =", at(bstar))
print("VALUE a/h(5/3) =", at(a/h))
print("VALUE bstar-a/h(5/3) =", at(bstar-a/h))
print("VALUE h*bstar-a(5/3) =", at(h*bstar-a))
print("VALUE inner exponent a/bstar(5/3) =", at(a/bstar))
print("VALUE inner exponent defect h-a/bstar(5/3) =", at(h-a/bstar))
assert at(bstar-a/h) == sp.Rational(1, 30)
assert at(h*bstar-a) == sp.Rational(1, 18)
assert at(a/bstar) == sp.Rational(8, 5)
assert at(h-a/bstar) == sp.Rational(1, 15)

# C3c substitution: nu=0, with all three nonconstant page entropies bounded
# by the old cap Told.  The exact finite substitution proved in the report is
# t_{-mu} <= 6-5h + 2*t_mu + t_{2mu}.
source_old_bound = 6 - 5*h + 3*Told
print("VALUE C3c direct old-cap bound(5/3) =", at(source_old_bound))
print("SIGNED_MARGIN C3c bound minus old cap(5/3) =", at(source_old_bound-Told))
print("SIGNED_MARGIN C3c bound minus target(5/3) =", at(source_old_bound-(h+a/h)))
assert at(source_old_bound) == sp.Rational(31, 6)
assert at(source_old_bound-Told) == sp.Rational(8, 3)
assert at(source_old_bound-(h+a/h)) == sp.Rational(27, 10)
assert sp.simplify(source_old_bound-Told - (6-5*h+2*Told)) == 0

# Expected failure of a direct Tao BSG application at saturation.
bsg_shortfall = h - (h+1)/2
print("EXPECTED_FAIL Tao-BSG small-sum shortfall (h-(h+1)/2):", bsg_shortfall)
print("VALUE Tao-BSG shortfall(5/3) =", at(bsg_shortfall))
assert at(bsg_shortfall) == sp.Rational(1, 3)

# The support-dependent second C3c slack alternative is o(1), unnormalized:
# a=2h-2 >= 1 on the task range, hence n >= M^(a+o(1)) gives
# (log M)^4/n^2 <= M^(-2a+o(1)) = o(1).
print("EXPECTED_FAIL uniform C3c support slack: second alternative is o(1) unnormalized")
print("SCOPE support lower exponent a(3/2) =", a.subs(h, sp.Rational(3, 2)))

# Custody of the exact primary files used.  Paths are read-only inputs outside
# this member directory; no source file is modified.
root = Path("/workspace/nucleus/work/projects/p-3518da958f1f49cea9a66daae728c73e/repo")
sources = {
    "c3c.pdf": (
        root/"research/green-37/round-09-cross-fiber/candidates/m3/sources/c3c.pdf",
        "70d21515fb381131e38b3499d435a3ae087fec93ed38fa92c83327ba98ac2eea"),
    "tao.pdf": (
        root/"research/green-37/round-08-legal-support/sources/tao-0906.4387v5.pdf",
        "e64249fbae096316a60e5e5b32041fbe9adbc7e7740ea34d0408dd996b3472c0"),
}
for name, (path, expected) in sources.items():
    got = sha256(path.read_bytes()).hexdigest()
    if got != expected:
        raise AssertionError(f"{name} sha256 {got} != {expected}")
    print(f"PASS source sha256 {name}: {got}")

strict = root/"reproductions/davis-arithmetic-kakeya-strict/source/strict.md"
print("CUSTODY Davis strict.md sha256:", sha256(strict.read_bytes()).hexdigest())

# Exhaustive finite genuine-chain control of Theorem 3.1.  The 216-line graph
# and its 46,656 equally weighted walks are copied from the checked round-09
# m1 control (cross_fiber_collision.md), not from an entropy assignment.
from collections import Counter
from math import log
U_VALUES = list(range(6))
V_VALUES = [4**j for j in range(36)]
lines = [((u % 3, 0), (-u, v)) for u in U_VALUES for v in V_VALUES]
def add(x, y): return (x[0]+y[0], x[1]+y[1])
def mul(t, x): return (t*x[0], t*x[1])
def proj(t, g): return add(g[0], mul(t, g[1]))
def p_s(g): return proj(0, g)
def p_v(g): return proj(1, g)
deg_s = Counter(p_s(g) for g in lines)
deg_v = Counter(p_v(g) for g in lines)
assert len(lines) == 216 and len({d for _, d in lines}) == 216
assert set(deg_s.values()) == {72} and set(deg_v.values()) == {3}
walks = []
for A in lines:
    for B in lines:
        if p_s(B) != p_s(A):
            continue
        for C in lines:
            if p_v(C) != p_v(B):
                continue
            walks.append((A, B, C))
assert len(walks) == 46656

def entropy(key):
    counts = Counter(key(w) for w in walks)
    n = len(walks)
    return log(n) - sum(c*log(c) for c in counts.values())/n

H_AD = entropy(lambda w: (w[0], w[2][1]))
H_D = entropy(lambda w: w[2][1])
t = {nu: entropy(lambda w, nu=nu: (proj(1, w[0]), add(p_s(w[0]), mul(nu, w[2][1]))))
     for nu in range(-3, 4)}
t0_error = abs(t[0] - entropy(lambda w: w[0]))
assert t0_error < 1e-10
print(f"FINITE_CHAIN walks={len(walks)} directions={len(lines)}; t0=H(A) error={t0_error:.3g}")
for nu, mu in [(0, 1), (-1, 1), (-2, 1), (1, -1)]:
    lhs = 3*H_AD + t[nu-mu]
    rhs = 2*t[nu] + 2*H_D + 2*t[nu+mu] + t[nu+2*mu]
    slack = rhs-lhs
    assert slack >= -1e-9, (nu, mu, slack)
    print(f"FINITE_PAGE_RELATION nu={nu} mu={mu}: signed slack {slack:.12g} >= 0")
print("FINITE_CONTROL_SCOPE: exact chain law, but not Sat(h), growing heights, or an adverse sequence")
print(f"ALL {len(checks)} SYMBOLIC IDENTITIES, 2 SOURCE HASHES, AND 4 FINITE PAGE RELATIONS PASS")
print("SCOPE: no asymptotic graph, legal-walk posterior, or full-premise counterexample was computed")
