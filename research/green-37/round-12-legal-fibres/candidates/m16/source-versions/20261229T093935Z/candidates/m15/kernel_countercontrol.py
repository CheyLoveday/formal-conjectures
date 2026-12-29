#!/usr/bin/env python3
"""Exact genuine-rational countercontrol to asymptotic pencil-singularity inference.

For k,m,mp >= 1 put n=m*mp and L=2*m+1.  The unperturbed lines are
  a=(j*L,0), d=(x-j*L,y),  1<=j<=k, 1<=x<=m, 1<=y<=mp.
In each group j we replace only the line (x,y)=(1,1) by the line with the
same a and d=(M_j,1), where M_j=(k+j+1)*L^2.  Thus N=k*n.

Parameters: s=0, v=2, u=3, r=1, c=2, hence lambda_r=-1.
The genuine sampler has C=B because P_2 is injective, and A is uniform in
the P_0-fibre of B.  All checks below are exact except transcendental
entropy evaluations, which are compared with the proved logarithmic formulas.
This is not a Sat(h), outer-extremal, or full-premise adverse construction.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import log, isclose


def add(p, q):
    return (p[0] + q[0], p[1] + q[1])


def mul(t, p):
    return (t * p[0], t * p[1])


def P(t, g):
    return add(g[0], mul(t, g[1]))


def build(k, m, mp):
    assert k >= 1 and m >= 1 and mp >= 1
    n = m * mp
    L = 2 * m + 1
    lines = []
    modified = set()
    for j in range(1, k + 1):
        for x in range(1, m + 1):
            for y in range(1, mp + 1):
                a = (j * L, 0)
                if (x, y) == (1, 1):
                    M = (k + j + 1) * L * L
                    d = (M, 1)
                    modified.add(len(lines))
                else:
                    d = (x - j * L, y)
                lines.append((a, d))
    return lines, modified, L, n


def rank_fraction(matrix):
    a = [list(map(F, row)) for row in matrix]
    if not a:
        return 0
    rows, cols = len(a), len(a[0])
    rank = 0
    for col in range(cols):
        pivot = next((i for i in range(rank, rows) if a[i][col] != 0), None)
        if pivot is None:
            continue
        a[rank], a[pivot] = a[pivot], a[rank]
        q = a[rank][col]
        a[rank] = [x / q for x in a[rank]]
        for i in range(rows):
            if i != rank and a[i][col] != 0:
                q = a[i][col]
                a[i] = [x - q * y for x, y in zip(a[i], a[rank])]
        rank += 1
        if rank == rows:
            break
    return rank


def entropy(dist):
    return -sum(float(p) * log(float(p)) for p in dist.values() if p)


def mutual(dist_joint, dist_x, dist_y):
    return entropy(dist_x) + entropy(dist_y) - entropy(dist_joint)


def project(walks, key):
    out = defaultdict(F)
    for w in walks:
        out[key(w)] += w["mass"]
    return dict(out)


def joint(walks, *keys):
    out = defaultdict(F)
    for w in walks:
        out[tuple(key(w) for key in keys)] += w["mass"]
    return dict(out)


def run_case(k, m, mp, verbose=True):
    G, modified, L, n = build(k, m, mp)
    N = len(G)
    assert N == k * n
    assert len({g[1] for g in G}) == N
    s, v, u, r, c = 0, 2, 3, 1, 2
    lam = F(c * (r - s), r - u)
    assert lam == -1

    deg_s = {g: sum(P(s, h) == P(s, g) for h in G) for g in G}
    deg_v = {g: sum(P(v, h) == P(v, g) for h in G) for g in G}
    assert set(deg_s.values()) == {n}
    assert set(deg_v.values()) == {1}
    assert len({P(v, g) for g in G}) == N  # explicit failed outer-cap control

    # Every modified line supplies a singleton P_r row in a distinct P_s column.
    p_r_values = sorted({P(r, g) for g in G})
    p_s_values = sorted({P(s, g) for g in G})
    assert len(p_s_values) == k
    col = {value: i for i, value in enumerate(p_s_values)}
    row = {value: i for i, value in enumerate(p_r_values)}
    matrix = [[0 for _ in p_s_values] for _ in p_r_values]
    for g in G:
        matrix[row[P(r, g)]][col[P(s, g)]] = 1
    for i in modified:
        g = G[i]
        rr = row[P(r, g)]
        assert sum(matrix[rr]) == 1
        assert matrix[rr][col[P(s, g)]] == 1
    rank = rank_fraction(matrix)
    assert rank == k == len(p_s_values)

    walks = []
    for b in G:
        for a in G:
            if P(s, a) != P(s, b):
                continue
            for cc in G:
                if P(v, cc) != P(v, b):
                    continue
                assert cc == b
                ds, dv = deg_s[b], deg_v[b]
                U = P(s, a)
                D = cc[1]
                X = P(u, a)
                Y = add(X, mul(c, D))
                Z = P(r, a)
                W = add(U, mul(lam, D))
                walks.append({
                    "A": a, "B": b, "C": cc, "U": U, "D": D,
                    "X": X, "Y": Y, "Z": Z, "W": W,
                    "mass": F(1, N * ds * dv),
                    "J": (ds.bit_length() - 1, dv.bit_length() - 1),
                })
    assert len(walks) == N * n
    assert sum((w["mass"] for w in walks), F(0)) == 1

    # Mandatory recoveries, including a second base t=4.
    alpha = F(u - s, r - s)
    beta = F(r - u, r - s)
    t = 4
    alpha_t = F(u - s, t - s)
    beta_t = F(t - u, t - s)
    lam_t = F(c * (t - s), t - u)
    for w in walks:
        assert w["Y"] == add(mul(alpha, w["Z"]), mul(beta, w["W"]))
        recovered_z = mul(F(1, 1) / alpha, add(w["Y"], mul(-beta, w["W"])))
        assert recovered_z == w["Z"]
        T = P(t, w["A"])
        S = add(w["U"], mul(lam_t, w["D"]))
        assert w["Y"] == add(mul(alpha_t, T), mul(beta_t, S))
        recovered_t = mul(F(1, 1) / alpha_t, add(w["Y"], mul(-beta_t, S)))
        assert recovered_t == T

    # W determines U (indeed B), so the genuine reverse residual is zero.
    assert len({w["W"] for w in walks}) == N
    w_to_u = {w["W"]: w["U"] for w in walks}
    assert len(w_to_u) == N

    # Output fibres are singleton in the unique full-J degree bin.
    outputs = defaultdict(list)
    outputs_j = defaultdict(list)
    for w in walks:
        outputs[(w["Z"], w["W"])].append(w)
        outputs_j[(w["Z"], w["W"], w["J"])].append(w)
    assert all(len(fibre) == 1 for fibre in outputs.values())
    assert len({w["J"] for w in walks}) == 1
    T_maxatom = sum((max(x["mass"] for x in fibre) for fibre in outputs.values()), F(0))
    T_J = sum((max(x["mass"] for x in fibre) for fibre in outputs_j.values()), F(0))
    EC = F(0)
    for fibre in outputs.values():
        p = sum((x["mass"] for x in fibre), F(0))
        EC += sum((x["mass"] ** 2 for x in fibre), F(0)) / p
    assert T_maxatom == T_J == EC == 1
    assert T_maxatom ** 2 <= EC <= T_maxatom and T_maxatom <= T_J

    # Exact-mass entropy diagnostics compared with the symbolic formulas.
    H = lambda *keys: entropy(joint(walks, *keys)) if len(keys) > 1 else entropy(project(walks, keys[0]))
    get = lambda name: (lambda w, name=name: w[name])
    U, D, Z, W = map(get, ("U", "D", "Z", "W"))
    H_U, H_D, H_Z, H_W = H(U), H(D), H(Z), H(W)
    H_UD = H(U, D)
    H_ZW = H(Z, W)
    H_UW = H(U, W)
    H_UZW = H(U, Z, W)
    K = H_Z + H_W - H_ZW
    I_UW = H_U + H_W - H_UW
    a_cond = H_UD - H_U
    reverse = H_UZW - H_ZW
    J_cond = I_UW - K

    expected = {
        "H(U)": log(k),
        "H(D)": log(N),
        "H(Z)": log(n) + log(k) / n,
        "H(W)": log(N),
        "H(D|U)": log(n),
        "K=I(Z;W)": log(k) / n,
        "I(U;W)": log(k),
        "reverse H(U|Z,W)": 0.0,
        "J=I(U;W|Z)": (1 - 1 / n) * log(k),
    }
    actual = {
        "H(U)": H_U, "H(D)": H_D, "H(Z)": H_Z, "H(W)": H_W,
        "H(D|U)": a_cond, "K=I(Z;W)": K, "I(U;W)": I_UW,
        "reverse H(U|Z,W)": reverse, "J=I(U;W|Z)": J_cond,
    }
    for name, value in expected.items():
        assert isclose(actual[name], value, rel_tol=2e-11, abs_tol=2e-11), (name, actual[name], value)

    if verbose:
        print(f"case k={k}, m={m}, mp={mp}: N={N}, n={n}, walks={len(walks)}")
        print(f"  pencil matrix {len(p_r_values)}x{k}, rank={rank}, kernel=0")
        print(f"  K=log(k)/n={K:.12g}; I(U;W)=log(k)={I_UW:.12g}")
        print(f"  H(D|U)=log(n)={a_cond:.12g}; reverse={reverse:.12g}")
        print(f"  normalized by log N: K/logN={K/log(N):.12g}; gap/logN={I_UW/log(N):.12g}")
        print("  genuine mass, both degree bins, recoveries, T/EC/T_J guards: PASS")
    return {
        "K": K, "I_UW": I_UW, "a": a_cond, "N": N, "n": n,
        "rank": rank, "reverse": reverse,
    }


if __name__ == "__main__":
    for case in [(2, 2, 2), (3, 2, 2), (3, 3, 2), (4, 3, 3), (2, 4, 8)]:
        run_case(*case)
    print("asymptotic family: k=j, m=j^2, mp=j^3, hence n=j^5 and N=j^6")
    print("proved formulas: K=log(j)/j^5 -> 0; K/logN=1/(6*j^5) -> 0")
    print("proved formulas: I(U;W)/logN=1/6 for every j; pencil kernel=0 for every j")
    print("scope: genuine rational chains, but P_2 injective, reverse=0, no Sat(h)/outer caps")
    print("EXACT KERNEL COUNTERCONTROL PASS; no full-premise adverse claim")
