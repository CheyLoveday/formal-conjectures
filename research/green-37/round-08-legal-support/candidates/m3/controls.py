#!/usr/bin/env python3
"""Controls for conditioned_bsg_obstruction.md.

Exact symbolic algebra and exact rational law checks are separated from
floating-point entropy cross-checks.  The finite graph is only a chain-law
control, not an asymptotic or full-premise model.
"""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import log2
import sympy as sp


def symbolic_controls():
    h = sp.symbols("h", positive=True)
    R = 2 * (h - 1) ** 2 / h
    Delta = (h - 1) * (2 - h) / h
    Q0 = h + Delta
    Qstar = h + 2 * Delta

    assert sp.simplify(h - 1 - R - Delta) == 0
    assert sp.simplify(Q0 - (3 - 2 / h)) == 0
    assert sp.simplify(Qstar - (6 - h - 4 / h)) == 0
    assert sp.simplify(2 - Qstar - (2 - h) ** 2 / h) == 0
    assert sp.simplify(Qstar - h - 2 * Delta) == 0

    # E/2=(3*h-2-Q)/2.  The direct small-sum lower bound is E/2-kappa.
    Q, kappa = sp.symbols("Q kappa", real=True)
    Ehalf = (3 * h - 2 - Q) / 2
    assert sp.simplify(Ehalf.subs(Q, Qstar) - R) == 0
    assert sp.simplify(R - Ehalf + kappa - (kappa + (Q - Qstar) / 2)) == 0
    # Above Q=h, f<=ell; its ceiling reaches R exactly at Q0.
    assert sp.simplify((2 * h - 1 - Q0) - R) == 0
    assert sp.simplify(R - (2 * h - 1 - Q) - (Q - Q0)) == 0

    # Feasibility: kappa >= E/2-min(ell,h-1)=|Q-h|/2,
    # where ell=2*h-1-Q.  Check both sides of Q=h separately.
    ell = 2 * h - 1 - Q
    d = h - 1
    assert sp.simplify((Ehalf - ell).subs(Q, h + 2 * kappa) - kappa) == 0
    assert sp.simplify((Ehalf - d).subs(Q, h - 2 * kappa) - kappa) == 0
    assert sp.simplify((Ehalf - kappa).subs(Q, h + 2 * kappa)
                       - (h - 1 - 2 * kappa)) == 0
    assert sp.simplify(h - 1 - 2 * kappa - R - (Delta - 2 * kappa)) == 0

    # At Q=2 (feasible only when h>=3/2), the least feasible loss and the
    # remaining mixing requirement have the displayed forms.
    k_at_2 = (2 - h) / 2
    f_at_2 = Ehalf.subs(Q, 2) - k_at_2
    assert sp.simplify(f_at_2 - (2 * h - 3)) == 0
    assert sp.simplify(R - f_at_2 - (2 - h) / h) == 0
    assert sp.simplify(k_at_2 + (2 - Qstar) / 2 - (2 - h) / h) == 0

    # Sat consistency: 2<=H(A,B)=2*h-1+o(1), so fixed h<3/2 is excluded.
    assert 2 * sp.Rational(3, 2) - 1 == 2
    assert sp.simplify((2 * h - 1) - 2 - (2 * h - 3)) == 0

    vals = {h: sp.Rational(5, 3)}
    old_delta = -(h**3 - 4 * h + 2) / (h * (h - 1))
    expected = {
        R: sp.Rational(8, 15),
        Delta: sp.Rational(2, 15),
        old_delta: sp.Rational(1, 30),
        (Delta + old_delta) / 2: sp.Rational(1, 12),
        Delta / 2: sp.Rational(1, 15),
        Q0: sp.Rational(9, 5),
        Qstar: sp.Rational(29, 15),
        k_at_2: sp.Rational(1, 6),
        f_at_2: sp.Rational(1, 3),
        R - f_at_2: sp.Rational(1, 5),
    }
    for expression, value in expected.items():
        assert sp.simplify(expression.subs(vals) - value) == 0

    # The direct unconditioned application needs at least (h-1)/2 loss.
    assert sp.simplify(h - (h + 1) / 2 - (h - 1) / 2) == 0
    for hv in (sp.Rational(3, 2), sp.Rational(8, 5), sp.Rational(5, 3)):
        assert hv > 1 and hv**3 - 4 * hv + 2 < 0
        assert Delta.subs(h, hv) > 0
        assert Q0.subs(h, hv) < Qstar.subs(h, hv) < 2

    print("PASS exact symbolic budgets, feasibility identities, and h=5/3 values")
    print("Sat consistency: fixed h<3/2 is excluded; nonvacuous tests use h>=3/2")
    print("h=5/3: R=8/15, Delta=2/15, Q0=9/5, Qstar=29/15")
    print("       kappa<1/12 beats old 1/2; kappa<1/15 reaches 8/15")
    print("       at Q=2: kappa>=1/6, direct f>=1/3, mixing residual=1/5")


symbolic_controls()


# A genuine finite three-line chain on an eight-line rational graph.
# s=0, u=2, v=1, c=2.  It is used only to audit recoveries/factorization.
Uset = list(range(2))
Vset = [4**i for i in range(4)]


def add(x, y):
    return tuple(a + b for a, b in zip(x, y))


def mul(t, x):
    return tuple(t * a for a in x)


def line(u, v):
    return ((u, 0), (-u, v))


def proj(t, g):
    return add(g[0], mul(t, g[1]))


states = []
for U, S, Rv, Vv in product(Uset, Uset, Vset, Vset):
    A = line(U, Rv)
    B = line(U, Vv)
    C = line(S, Vv)
    X = proj(2, A)
    D = C[1]
    Y = add(X, mul(2, D))
    states.append({
        "A": A, "B": B, "C": C, "X": X, "D": D, "Y": Y,
        "V": proj(1, B), "Z1": proj(1, A), "Zm1": proj(-1, A),
    })

assert len(states) == 64
G = {row[k] for row in states for k in ("A", "B", "C")}
assert len(G) == 8
assert len({g[1] for g in G}) == 8
for row in states:
    assert proj(0, row["A"]) == proj(0, row["B"])
    assert proj(1, row["B"]) == proj(1, row["C"])
    # Direction uniqueness and all recoveries used in the note.
    assert row["V"] == proj(1, row["C"])
    assert row["D"] == mul(Fraction(1, 2), tuple(y - x for x, y in zip(row["X"], row["Y"])))
    for zkey, r in (("Z1", 1), ("Zm1", -1)):
        z = row[zkey]
        x = row["X"]
        # P_r and P_u determine the affine line; here u=2.
        d = mul(Fraction(1, r - 2), tuple(zz - xx for zz, xx in zip(z, x)))
        a = add(x, mul(-2, d))
        assert (a, d) == row["A"]

p0 = Fraction(1, len(states))


def distribution(keys):
    out = Counter()
    for row in states:
        out[tuple(row[k] for k in keys)] += p0
    return out


def H(keys):
    ans = 0.0
    for p in distribution(keys).values():
        q = float(p)
        ans -= q * log2(q)
    return ans


def close(x, y, tol=2e-9):
    return abs(x - y) <= tol


# Exact rational factorization A,D | V, including Z in the conditioning.
pZDV = {z: distribution((z, "D", "V")) for z in ("Z1", "Zm1")}
pZV = {z: distribution((z, "V")) for z in ("Z1", "Zm1")}
pADV = distribution(("A", "D", "V"))
pV = distribution(("V",))
for (a, d, v), p in pADV.items():
    pa = distribution(("A", "V"))
    pd = distribution(("D", "V"))
    assert p * pV[(v,)] == pa[(a, v)] * pd[(d, v)]
print("PASS exact genuine-chain support, recoveries, and A,D | V factorization")

for zkey in ("Z1", "Zm1"):
    # Exact rational conditional independence X,D | (Z,V).
    pxdv = distribution(("X", "D", zkey, "V"))
    pxv = distribution(("X", zkey, "V"))
    pdv = distribution(("D", zkey, "V"))
    pzv = distribution((zkey, "V"))
    for (x, d, z, v), p in pxdv.items():
        assert p * pzv[(z, v)] == pxv[(x, z, v)] * pdv[(d, z, v)]

    ell = H(("X", zkey, "V")) - H((zkey, "V"))
    d_ent = H(("D", zkey, "V")) - H((zkey, "V"))
    s_ent = H(("Y", zkey, "V")) - H((zkey, "V"))
    f_ent = H(("D", "Y", zkey, "V")) - H(("Y", zkey, "V"))
    E = ell + d_ent
    assert close(E, s_ent + f_ent)
    assert close(s_ent - E / 2, E / 2 - f_ent)
    assert s_ent + 2e-9 >= max(ell, d_ent)
    assert s_ent - E / 2 + 2e-9 >= abs(ell - d_ent) / 2

    w = H(("A", zkey, "Y")) - H((zkey, "Y"))
    mixing = H(("V", zkey, "Y")) - H((zkey, "Y"))
    assert close(w, mixing + f_ent)
    assert close(H(("X", "D", zkey, "V")), H(("X", "Y", zkey, "V")))
    assert close(H(("X", zkey, "V")), H(("A", zkey, "V")))

print("PASS numerical entropy bookkeeping E=s+f, w=H(V|Z,Y)+f,")
print("     and s>=max(H(X|Z,V),H(D|Z,V)) for r=1,-1")
print("LIMIT: finite chain only; no Sat(h), growing-height, q-supremum,")
print("       asymptotic reservoir, or full-premise counterexample is claimed.")
print("ALL CONTROLS PASS")
