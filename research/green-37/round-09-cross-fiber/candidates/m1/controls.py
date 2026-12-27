#!/usr/bin/env python3
"""Exact finite control for cross_fiber_collision.md.

The 46,656-row law is the genuine B, then (A|B), (C|B) product chain on a
216-line direction-unique graph. All collision identities use integer weights.
Floating point is used only for reported entropy sandwiches.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from math import log2

U_VALUES = list(range(6))
V_VALUES = [4**j for j in range(36)]
lines = [((u % 3, 0), (-u, v)) for u in U_VALUES for v in V_VALUES]
line_set = set(lines)
assert len(lines) == 216 and len({d for _, d in lines}) == 216


def add(x, y):
    return (x[0] + y[0], x[1] + y[1])


def sub(x, y):
    return (x[0] - y[0], x[1] - y[1])


def mul(t, x):
    return (t * x[0], t * x[1])


def proj(t, g):
    return add(g[0], mul(t, g[1]))


def p_s(g):
    return proj(0, g)


def p_v(g):
    return proj(1, g)


deg_s = Counter(p_s(g) for g in lines)
deg_v = Counter(p_v(g) for g in lines)
# s=0, v=1, u=2, c=2; two nontrivial bases r=1 and t=-2.
s, v, u_param, c = 0, 1, 2, 2
r, t = 1, -2
lam_r = Fraction(c * (r - s), r - u_param)
lam_t = Fraction(c * (t - s), t - u_param)
assert lam_r == -2 and lam_t == 1
# A state of integer weight w has probability w/DEN.
DEN = 216 * 72 * 3
states = []
for A in lines:
    U = p_s(A)
    for B in lines:
        if p_s(B) != U:
            continue
        V = p_v(B)
        for C in lines:
            if p_v(C) != V:
                continue
            D = C[1]
            X = proj(u_param, A)
            Y = add(X, mul(c, D))
            row = {
                "A": A, "B": B, "C": C, "U": U, "V": V, "D": D,
                "X": X, "Y": Y,
                "Zr": proj(r, A), "Zt": proj(t, A),
                "Wr": add(U, mul(lam_r, D)),
                "Wt": add(U, mul(lam_t, D)),
                "weight": 3 // deg_v[V],
                "J": (deg_s[U].bit_length() - 1, deg_v[V].bit_length() - 1),
            }
            states.append(row)

assert len(states) == 46656
assert sum(row["weight"] for row in states) == DEN
assert set(deg_s.values()) == {72}
assert set(deg_v.values()) == {3}
assert all(row["weight"] == 1 for row in states)
print(f"Genuine chain: {len(states)} walks, 216 unique directions, exact weights: PASS")


def O(row, which):
    return (row["Z" + which], row["Y"])


def OW(row, which):
    return (row["W" + which], row["Z" + which])


# Recovery maps used in the proof, including all three affine pair maps.
for row in states:
    A, B, C, D, U, V = (row[k] for k in ("A", "B", "C", "D", "U", "V"))
    X, Y = row["X"], row["Y"]
    assert D == C[1]
    assert Y == add(X, mul(c, D))
    assert D == mul(Fraction(1, c), sub(Y, X))
    assert B in line_set and p_s(B) == U and p_v(B) == V
    assert len([bb for bb in lines if p_s(bb) == U and p_v(bb) == V]) == 1
    for which, alpha, beta in (("r", Fraction(2), Fraction(-1)),
                               ("t", Fraction(-1), Fraction(2))):
        Z, W = row["Z" + which], row["W" + which]
        assert X == add(mul(alpha, Z), mul(beta, U))
        assert Y == add(mul(alpha, Z), mul(beta, W))
        assert W == mul(Fraction(1, beta), sub(Y, mul(alpha, Z)))
        assert Z == mul(Fraction(1, alpha), sub(Y, mul(beta, W)))
        lam = lam_r if which == "r" else lam_t
        assert U == sub(W, mul(lam, D))
print("Direction uniqueness and every stated A/D/U/X/Z/Y/W recovery: PASS")

# A is uniform in each U fiber and A,D factor exactly given U.
pU, pADU, pDU = Counter(), Counter(), Counter()
for row in states:
    w = row["weight"]
    pU[row["U"]] += w
    pADU[(row["A"], row["D"], row["U"])] += w
    pDU[(row["D"], row["U"])] += w
for (a, d, u), weight in pADU.items():
    # P(A=a,D=d,U=u)=P(U=u)*(1/72)*mu_u(d).
    assert Fraction(weight, DEN) == Fraction(pDU[(d, u)], pU[u] * 72) * Fraction(pU[u], DEN)
print("Uniform A|U and exact conditional product law A independent D | U: PASS")


def group_by(key):
    ans = defaultdict(list)
    for i, row in enumerate(states):
        ans[key(row)].append(i)
    return ans


groups = {which: group_by(lambda row, q=which: O(row, q)) for which in ("r", "t")}
delta_num = sum(row["weight"] ** 2 for row in states)
summary = {}
for which in ("r", "t"):
    C_num = 0
    Gamma_num = 0
    expected_collision = Fraction()
    weighted_cross = Fraction()
    # Injectivity of (U,O) and (D,O) is the complete per-output pair check.
    for o, indices in groups[which].items():
        S1 = sum(states[i]["weight"] for i in indices)
        S2 = sum(states[i]["weight"] ** 2 for i in indices)
        by_u = Counter()
        seen_uo, seen_do = set(), set()
        for i in indices:
            row = states[i]
            by_u[row["U"]] += row["weight"]
            key_u, key_d = (row["U"], o), (row["D"], o)
            assert key_u not in seen_uo and key_d not in seen_do
            seen_uo.add(key_u)
            seen_do.add(key_d)
        cross = S1 * S1 - sum(x * x for x in by_u.values())
        assert cross == S1 * S1 - S2
        # U-posterior collision equals full-walk posterior collision exactly.
        assert sum(x * x for x in by_u.values()) == S2
        C_num += S1 * S1
        Gamma_num += cross
        expected_collision += Fraction(S2, S1)
        weighted_cross += Fraction(cross, S1)
        # OW=(W,Z) is information-equivalent to O=(Z,Y).
        assert len({OW(states[i], which) for i in indices}) == 1
    assert C_num == delta_num + Gamma_num
    # Direct replay of E collision = 1-sum_o Gamma_o/p_o.
    assert expected_collision + weighted_cross == DEN
    expected_collision /= DEN
    summary[which] = (C_num, Gamma_num, expected_collision)
    print(f"base {which}: all {len(groups[which])} output fibers; C=delta+Gamma and posterior collisions: PASS")

assert summary["r"][1] > 0 and summary["t"][1] > 0
print(f"  full-walk diagonal numerator = {delta_num}; denominator = {DEN}^2")
print(f"  cross-U numerators (r,t) = {summary['r'][1]}, {summary['t'][1]}")
print(f"  genuine E posterior collision (r) = {float(summary['r'][2]):.12g}")
print(f"  genuine E posterior collision (t) = {float(summary['t'][2]):.12g}")

# Complete ordered same-Y pair partition: diagonal, same-U (meeting at s),
# a unique finite cross-U meeting slope, or no finite meeting (parallel).
ygroups = group_by(lambda row: row["Y"])
cat_weight, cat_count = Counter(), Counter()
meeting_weight, meeting_count = Counter(), Counter()


def meeting_parameter(A, Ap):
    # Solve a+r d = a'+r d' over Q, returning a Fraction or None.
    da, dd = sub(A[0], Ap[0]), sub(A[1], Ap[1])
    if dd == (0, 0):
        return None
    candidates = [Fraction(-da[k], dd[k]) for k in (0, 1) if dd[k] != 0]
    if not candidates:
        return None
    rho = candidates[0]
    return rho if add(da, mul(rho, dd)) == (0, 0) else None


for indices in ygroups.values():
    for i in indices:
        ri, wi = states[i], states[i]["weight"]
        for j in indices:
            rj = states[j]
            wij = wi * rj["weight"]
            cat_count["ordered_pairs"] += 1
            if i == j:
                cat_weight["diagonal"] += wij
                cat_count["diagonal"] += 1
            elif ri["U"] == rj["U"]:
                assert p_s(ri["A"]) == p_s(rj["A"])
                cat_weight["same_U_s"] += wij
                cat_count["same_U_s"] += 1
            else:
                rho = meeting_parameter(ri["A"], rj["A"])
                if rho is None:
                    cat_weight["no_finite_meeting"] += wij
                    cat_count["no_finite_meeting"] += 1
                else:
                    meeting_weight[rho] += wij
                    meeting_count[rho] += 1
                    cat_weight["finite_meeting"] += wij
                    cat_count["finite_meeting"] += 1

CY_num = sum(sum(states[i]["weight"] for i in ind) ** 2 for ind in ygroups.values())
partition_num = (cat_weight["diagonal"] + cat_weight["same_U_s"]
                 + cat_weight["no_finite_meeting"] + cat_weight["finite_meeting"])
assert CY_num == partition_num
assert cat_weight["diagonal"] == delta_num
assert meeting_weight[Fraction(r)] == summary["r"][1]
assert meeting_weight[Fraction(t)] == summary["t"][1]
print(f"Complete same-Y partition: {cat_count['ordered_pairs']} ordered pairs in {len(ygroups)} Y-fibers: PASS")
print(f"  categories (weighted numerators): diagonal={cat_weight['diagonal']}, same-U/s={cat_weight['same_U_s']}, no-finite-meeting={cat_weight['no_finite_meeting']}")
print(f"  finite meetings: {cat_count['finite_meeting']} pairs over {len(meeting_weight)} distinct slopes: {sorted(meeting_weight)}")
print("  r=1 and t=-2 meeting masses match Gamma_r and Gamma_t; their events are disjoint: PASS")

# The dyadic legal-walk sandwich for the genuine (unbinned) posterior.
def H_keys(key):
    dist = Counter()
    for row in states:
        dist[key(row)] += row["weight"]
    return -sum((w / DEN) * log2(w / DEN) for w in dist.values())


Hr = H_keys(lambda row: O(row, "r"))
HUO = H_keys(lambda row: (row["U"], O(row, "r"))) - Hr
ElogL = 0.0
HJ = H_keys(lambda row: row["J"])
for o, indices in groups["r"].items():
    by_j = defaultdict(list)
    for i in indices:
        by_j[states[i]["J"]].append(i)
    for j, ind in by_j.items():
        weights = [states[i]["weight"] for i in ind]
        assert max(weights) <= 4 * min(weights)
        ElogL += (sum(weights) / DEN) * log2(len(ind))
assert ElogL - log2(4) - 1e-10 <= HUO <= ElogL + HJ + 1e-10
assert HUO + 2e-10 >= -log2(float(summary["r"][2]))
print(f"Genuine posterior/dyadic-J sandwich and Renyi-2 lower bound: PASS (H={HUO:.6g}, ElogL={ElogL:.6g})")

# Exact target arithmetic; these are asymptotic criteria, not values of the toy graph.
h = Fraction(5, 3)
R = 2 * (h - 1) ** 2 / h
old = Fraction(1, 2)
assert R == Fraction(8, 15)
assert 3 * h - 2 - R == Fraction(37, 15)
assert 3 * h - 2 - old == Fraction(5, 2)
assert R - old == Fraction(1, 30)
assert Fraction(1, 30) == Fraction(5, 2) - Fraction(37, 15)
print("h=5/3 residuals: 37/15 vs 5/2, 8/15 vs 1/2, K target 1/30 vs 0: PASS")
print("ALL EXACT CROSS-FIBER CONTROLS PASS")
print("SCOPE: one finite genuine graph law and universal algebra; no asymptotic Sat(h), moving-q, outer-cap, or full-premise realization is claimed.")
