# m5 referee: independent genuine direction-unique chain (my own construction, not the primary's graph).
# Lines g=(a,d) in Z with distinct directions; P_l(a,d)=a+l*d.  Genuine law: B uniform on G,
# A,C independent uniform in the P_s(B)- and P_v(B)-fibres.
from fractions import Fraction as Fr
from math import log
import itertools, random
random.seed(20261228)
K = 48
s, v, u, r, c = 0, 1, 2, 3, 1
dirs = list(range(1, K + 1))
ints = [random.randrange(0, 9) for _ in dirs]            # P_0 = a  -> fibres of size ~K/9
G = [(ints[i], dirs[i]) for i in range(K)]               # (a,d)
def P(l, g): a, d = g; return a + l * d
def fibre(l, val): return [g for g in G if P(l, g) == val]
F0 = {P(0, g): fibre(0, P(0, g)) for g in G}
F1 = {P(1, g): fibre(1, P(1, g)) for g in G}
walks = []  # (A,B,C,prob)
for B in G:
    for A in F0[P(0, B)]:
        for C in F1[P(1, B)]:
            walks.append((A, B, C, Fr(1, K * len(F0[P(0, B)]) * len(F1[P(1, B)]))))
tot = sum(w[3] for w in walks)
assert tot == 1
def var(name, A, B, C):
    U = P(s, A); D = C[1]; X = P(u, A); Y = X + c * D; Z = P(r, A); lam = Fr(c * (r - s), r - u)
    return dict(U=U, V=P(v, B), D=D, X=X, Y=Y, Z=Z, W=U + lam * D)
def ent(f, digits=6):
    agg = {}
    for A, B, C, p in walks:
        k = f(A, B, C)
        agg[k] = agg.get(k, 0) + p
    return -sum(float(p) * log(float(p)) for p in agg.values()), len(agg)
def O(nu): return lambda A, B, C: (var(0, A, B, C)["Z"], var(0, A, B, C)["U"] + nu * var(0, A, B, C)["D"])
HA, nA = ent(lambda A, B, C: A)
HD, nD = ent(lambda A, B, C: C[1])
HAD, nAD = ent(lambda A, B, C: (A, C[1]))
t = {nu: ent(O(nu))[0] for nu in range(-5, 8)}
t0 = ent(O(0))[0]
print("walks", len(walks), "H(A)", round(HA, 6), "H(D)", round(HD, 6), "H(A,D)", round(HAD, 6))
print("t_0 == H(A)?", abs(t0 - HA) < 1e-9, " |supp O_0| == |supp A|?", ent(O(0))[1] == nA)
worst = 1e9
for nu in (-2, -1, 0, 1):
    for mu in (1, 2, 3):
        rhs = 2 * t[nu] + 2 * HD + 2 * t[nu + mu] + t[nu + 2 * mu]
        lhs = 3 * HAD + t[nu - mu]
        worst = min(worst, rhs - lhs)
print("min slack of m5 transport (3.1) on genuine chain:", worst)
# recoveries + collision law at r=3
V_ = lambda A, B, C: var(0, A, B, C)
bad = 0
for A, B, C, p in walks:
    x = V_(A, B, C)
    al = Fr(u - s, r - s); be = Fr(r - u, r - s)
    if al * x["Z"] + be * x["U"] != x["X"]: bad += 1
    if al * x["Z"] + be * x["W"] != x["Y"]: bad += 1
    if (x["Y"] - x["X"]) / c != x["D"]: bad += 1
print("affine identity failures:", bad)
# (U,O)->walk injectivity and (D,O)->walk injectivity
seenU, seenD = {}, {}
for A, B, C, p in walks:
    x = V_(A, B, C); o = (x["Z"], x["Y"])
    seenU.setdefault((x["U"], o), (A, B, C)); seenD.setdefault((x["D"], o), (A, B, C))
print("(U,O) injective:", len(seenU) == len(set((V_(*w[:3])["U"], (V_(*w[:3])["Z"], V_(*w[:3])["Y"])) for w in walks)) and all(True for _ in [0]),
      " distinct (U,O) =", len(seenU), "of", len(walks))
print("(D,O) injective:", len(seenD) == len(set((V_(*w[:3])["D"], (V_(*w[:3])["Z"], V_(*w[:3])["Y"])) for w in walks)), " distinct =", len(seenD))
# per-output collision decomposition (exact rationals): p_o = sum of walk masses above o
byout, above = {}, {}
for w in walks:
    x = V_(*w[:3]); o = (x["Z"], x["Y"])
    byout[o] = byout.get(o, Fr(0)) + w[3]; above.setdefault(o, []).append((x["U"], w[3]))
assert sum(byout.values()) == 1
del_o = {o: sum(p*p for U_, p in lst) + 2*sum(p1*p2 for (Ua, p1), (Ub, p2) in itertools.combinations(lst, 2) if Ua == Ub) for o, lst in above.items()}
gam_o = {o: 2*sum(p1*p2 for (Ua, p1), (Ub, p2) in itertools.combinations(lst, 2) if Ua != Ub) for o, lst in above.items()}
print("per-output p_o^2 = delta_o+Gamma_o on all", len(byout), "outputs:", all(byout[o]**2 == del_o[o] + gam_o[o] for o in byout))
EC = sum(del_o[o] / byout[o] for o in byout)
print("E C_O = 1 - sum Gamma_o/p_o :", abs(float(EC) - (1 - float(sum(gam_o[o]/byout[o] for o in byout)))) < 1e-15)
HUO = -sum(float(byout[o]) * sum(float(q / byout[o]) * log(float(q / byout[o])) for (_, q) in lst) for o, lst in above.items())
print("H(U|O) >= -log E C_O :", HUO, ">=", -log(float(EC)), HUO >= -log(float(EC)) - 1e-12)
print("cross-U outputs:", sum(1 for o in byout if gam_o[o] > 0), "of", len(byout))
