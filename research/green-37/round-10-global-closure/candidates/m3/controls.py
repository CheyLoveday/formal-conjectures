#!/usr/bin/env python3
"""Exact controls for conditioned_q_residual.md.

The finite graph is a control for recovery/posterior/obstruction statements,
not a Sat(h) sequence or a full-premise counterexample. All graph weights and
collision masses are integers or Fractions. No numerical optimizer is used.
"""
from collections import Counter, defaultdict
from fractions import Fraction
import sympy as sp


def add(x, y): return x[0] + y[0], x[1] + y[1]
def sub(x, y): return x[0] - y[0], x[1] - y[1]
def mul(t, x):
    t = Fraction(t)
    return t * x[0], t * x[1]
def proj(t, g): return add(g[0], mul(t, g[1]))

# Six lines; s=0,v=1,u=2,c=2.
Us, Vs = [0, 1, 2], [1, 2]
lines = [((u % 3, 0), (-u, v)) for u in Us for v in Vs]
by_direction = {g[1]: g for g in lines}
assert len(lines) == len(by_direction) == 6
s, v, u, c = 0, 1, 2, 2
r, second = 1, -2
lam = {r: Fraction(c * (r-s), r-u), second: Fraction(c * (second-s), second-u)}
alpha = {rho: Fraction(u-s, rho-s) for rho in (r, second)}
beta = {rho: Fraction(rho-u, rho-s) for rho in (r, second)}
assert lam[r] == -2 and lam[second] == 1

# Genuine B, then independent uniform A and C in the two meeting fibers.
deg_s = Counter(proj(s, g) for g in lines)
deg_v = Counter(proj(v, g) for g in lines)
assert set(deg_s.values()) == {2} and set(deg_v.values()) == {3}
by_uv = {(proj(s, g), proj(v, g)): g for g in lines}
assert len(by_uv) == 6
states = []
for A in lines:
    U = proj(s, A)
    for B in lines:
        if proj(s, B) != U: continue
        V = proj(v, B)
        for C in lines:
            if proj(v, C) != V: continue
            D = C[1]
            X = proj(u, A)
            Y = add(X, mul(c, D))
            row = {"A": A, "B": B, "C": C, "U": U, "V": V,
                   "D": D, "X": X, "Y": Y, "weight": 1}
            for rho in (r, second):
                row[f"Z{rho}"] = proj(rho, A)
                row[f"W{rho}"] = add(U, mul(lam[rho], D))
            states.append(row)
DEN = 36
assert len(states) == DEN and sum(row["weight"] for row in states) == DEN
print("PASS genuine chain: 6 direction-unique lines, 36 equal-weight legal walks")

# Exact recovery maps on every legal walk, including both requested inverses.
for row in states:
    A, B, C = row["A"], row["B"], row["C"]
    U, V, D, X, Y = (row[k] for k in ("U", "V", "D", "X", "Y"))
    assert D == C[1] and by_direction[D] == C
    assert by_uv[(U, V)] == B
    assert mul(Fraction(1, c), sub(Y, X)) == D  # (A,Y)->D,C,B
    for rho in (r, second):
        Z, W = row[f"Z{rho}"], row[f"W{rho}"]
        al, be, la = alpha[rho], beta[rho], lam[rho]
        assert X == add(mul(al, Z), mul(be, U))
        assert Y == add(mul(al, Z), mul(be, W))
        # (Z,Y)->W, (W,Y)->Z (and (S,Y)->T at rho=-2).
        assert W == mul(Fraction(1, be), sub(Y, mul(al, Z)))
        assert Z == mul(Fraction(1, al), sub(Y, mul(be, W)))
        assert mul(Fraction(1, la), sub(W, U)) == D  # (U,W)->D,(B,C)
        assert X == sub(Y, mul(c, D))  # (D,Y)->X; (X,Z)->A
print("PASS all recoveries: (W,Y)->Z, (S,Y)->T, (U,O), (D,O), (A,Y), (U,W)")

# Independently enumerate the line recovered by two projections.
def line_from_projections(p, val_p, q, val_q):
    p, q = Fraction(p), Fraction(q)
    assert p != q
    d = mul(Fraction(1, q-p), sub(val_q, val_p))
    a = sub(val_p, mul(p, d))
    return a, d
for row in states:
    for rho in (r, second):
        Z = row[f"Z{rho}"]
        assert line_from_projections(s, row["U"], rho, Z) == row["A"]
        assert line_from_projections(u, row["X"], rho, Z) == row["A"]
    assert line_from_projections(r, row[f"Z{r}"], second, row[f"Z{second}"]) == row["A"]
print("PASS every two-projection A recovery used at r=1 and t=-2")

# Exact conditional independence A independent D | U, and uniform A | U.
pU, pAU, pDU, pADU = Counter(), Counter(), Counter(), Counter()
for row in states:
    w, A, D, U = row["weight"], row["A"], row["D"], row["U"]
    pU[U] += w; pAU[(A, U)] += w; pDU[(D, U)] += w; pADU[(A, D, U)] += w
for (A, D, U), n_adu in pADU.items():
    assert pU[U] == 12
    assert n_adu * pU[U] == pAU[(A, U)] * pDU[(D, U)]
    assert pAU[(A, U)] == 6 and pDU[(D, U)] == 2
print("PASS exact A independent D | U and uniform two-line A | U fibers")

# Genuine output fibers and their induced U-posteriors.
def output(row, rho): return row[f"Z{rho}"], row["Y"]
def group_by(key):
    ans = defaultdict(list)
    for i, row in enumerate(states): ans[key(row)].append(i)
    return ans
nontrivial = []
for rho in (r, second):
    groups = group_by(lambda row, q=rho: output(row, q))
    for o, indices in groups.items():
        by_u, seen_uo, seen_do, seen_xo = Counter(), set(), set(), set()
        for i in indices:
            row = states[i]
            by_u[row["U"]] += row["weight"]
            assert (row["U"], o) not in seen_uo and (row["D"], o) not in seen_do
            assert (row["X"], o) not in seen_xo
            seen_uo.add((row["U"], o)); seen_do.add((row["D"], o))
            seen_xo.add((row["X"], o))
        if len(by_u) > 1: nontrivial.append((rho, o, indices, by_u))
        for i in indices:
            for j in indices:
                if i < j:
                    assert states[i]["U"] != states[j]["U"]
                    assert states[i]["D"] != states[j]["D"]
print(f"PASS {len(nontrivial)} nontrivial output fibers; (U,O),(D,O),(X,O) injective; r,t != u")

# One output-only virtual line identifies two different walks.
rho, o, indices, by_u = nontrivial[0]
rows = [states[i] for i in indices]
assert len(rows) == 2
Z, Y = o
virtual = (Z, sub(Y, Z))  # P_0(L)=Z, P_1(L)=Y, d(L)=Y-Z.
for row in rows:
    assert (row[f"Z{rho}"], row["Y"]) == o
    assert (row[f"Z{rho}"], sub(row["Y"], row[f"Z{rho}"])) == virtual
assert rows[0]["U"] != rows[1]["U"] and rows[0]["D"] != rows[1]["D"]
assert rows[0]["A"] != rows[1]["A"]
full_dir_0 = (rows[0]["A"][1], rows[0]["D"])
full_dir_1 = (rows[1]["A"][1], rows[1]["D"])
assert full_dir_0 != full_dir_1
print(f"CONTROL output {o}: two walks share one output-only virtual line but have different U,D")
print(f"  U values = {list(by_u)}, genuine posterior weights = {list(by_u.values())}/2")

# Shift-sign audit (algebra only; shifted lines are not asserted to lie in G).
row = states[0]
tau = Fraction(1, 2)
A, U, Z = row["A"], row["U"], row[f"Z{r}"]
U_t = add(U, (tau, 0))
A_t = line_from_projections(s, U_t, r, Z)
shift_vector = (tau, 0)
assert A_t[1] == sub(A[1], mul(Fraction(1, r-s), shift_vector))
for ell in (u, second):
    lhs = proj(ell, A_t)
    rhs = add(proj(ell, A), mul(Fraction(r-ell, r-s), shift_vector))
    assert lhs == rhs
print("PASS shift convention d(A_t)=d(A)-t/(r-s); shifted support not assumed")

# Exact exponent ledger at h=5/3 and the signed cubic residual.
h = sp.symbols('h', positive=True)
a = 2*h-2
bold = 1 + 1/(h-1) - h
F = h**3 - 4*h + 2
assert sp.simplify(bold-a/h + F/(h*(h-1))) == 0
h0 = sp.Rational(5, 3)
values = {"a": a.subs(h, h0), "R": (a-a/h).subs(h, h0),
          "target_joint": (h+a/h).subs(h, h0), "old_joint": (1+1/(h-1)).subs(h, h0),
          "old_b": bold.subs(h, h0), "target_b": (a/h).subs(h, h0),
          "defect": (bold-a/h).subs(h, h0), "J": (3*h-2).subs(h, h0)}
assert values == {"a": sp.Rational(4, 3), "R": sp.Rational(8, 15),
                  "target_joint": sp.Rational(37, 15), "old_joint": sp.Rational(5, 2),
                  "old_b": sp.Rational(5, 6), "target_b": sp.Rational(4, 5),
                  "defect": sp.Rational(1, 30), "J": sp.Integer(3)}
print("PASS exact h=5/3 ledger:", {k: str(v) for k, v in values.items()})
transported = 6-5*h0+3*values["old_joint"]
assert transported == sp.Rational(31, 6)
assert transported > values["old_joint"] > values["target_joint"]
print(f"EXPECTED_FAIL direct mixed-page old-cap substitution gives {transported}, not a cap improvement")

# Every tested 2x2 integer L has monic nonzero det(L+tI).
t = sp.symbols('t')
checked = 0
for a00 in (-1, 0, 1):
    for a01 in (-1, 0, 1):
        for a10 in (-1, 0, 1):
            for a11 in (-1, 0, 1):
                L = sp.Matrix([[a00, a01], [a10, a11]])
                poly = sp.Poly((L+t*sp.eye(2)).det(), t)
                assert poly.LC() == 1 and not poly.is_zero
                checked += 1
print(f"PASS {checked} determinant controls: det(L+tI) is monic nonzero")

# Required Shannon/collision polarity control: A has larger entropy AND
# collision probability than B. H(A)=2-log2(3)/2>1 since log2(3)<2.
probs_A = [Fraction(3, 4)] + [Fraction(1, 12)]*3
probs_B = [Fraction(1, 2)]*2
coll_A = sum(p*p for p in probs_A); coll_B = sum(p*p for p in probs_B)
H_A = 2-sp.log(3, 2)/2
assert coll_A == Fraction(7, 12) and coll_B == Fraction(1, 2)
assert coll_A > coll_B and H_A > 1 and float(H_A) > 1.2
print(f"PASS polarity control: H(A)={H_A}>1=H(B), collision(A)={coll_A}>1/2=collision(B)")
print("ALL EXACT CONDITIONED-Q CONTROLS PASS")
print("SCOPE: finite recovery/posterior controls and universal algebra only; no Sat(h) sequence, no uniform cap, no full-premise counterexample")
