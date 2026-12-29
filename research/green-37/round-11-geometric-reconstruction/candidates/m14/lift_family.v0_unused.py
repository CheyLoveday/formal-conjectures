#!/usr/bin/env python3
"""Integer (rational) lift of the Round-10 m2 nonlinear finite-field family.

Over F_p^5 the family is (m2 adversary_residual.md):
  P_0 = (0,0,l,m,n),  d = (a, b, -l/2 + a m + b n, -m, -n),   M = p^3.
Here we simply drop the modulus and work over Z (a genuine rational graph):
  l' = l/2 in [0,L), m in [0,Pm), n in [0,Pn), (a,b) in S.
  P_0 = (0,0,2l',m,n), P_1 = (a,b,l'+am+bn,0,0), P_2 = (2a,2b,2(am+bn),-m,-n)
  d   = (a,b,-l'+am+bn,-m,-n).
All exponents printed are exact-count entropies divided by log M with M = the
largest of |P_0|,|P_1|,|P_2| for the given ranges (floats are used only to
print logarithms of exact integer counts).
"""
import sys, math, itertools
import numpy as np
from collections import Counter, defaultdict


def build(L, Pm, Pn, S):
    l = np.arange(L); m = np.arange(Pm); n = np.arange(Pn)
    ab = np.array(sorted(S), dtype=np.int64)
    # flatten in order (l', m, n, then S)
    LL, MM, NN, SS = np.meshgrid(l, m, n, np.arange(len(ab)), indexing="ij")
    l_ = LL.ravel(); mm = MM.ravel(); nn = NN.ravel(); si = SS.ravel()
    a = ab[si, 0]; b = ab[si, 1]
    N = l_.size
    F = a * mm + b * nn
    P0 = np.stack([2 * l_, mm, nn], axis=1)
    P1 = np.stack([a, b, l_ + F], axis=1)
    P2 = np.stack([2 * a, 2 * b, 2 * F, -mm, -nn], axis=1)
    DIR = np.stack([a, b, -l_ + F, -mm, -nn], axis=1)
    return dict(l=l_, m=mm, n=nn, a=a, b=b, N=N, P0=P0, P1=P1, P2=P2, DIR=DIR)


def pack(arr, bases):
    """pack integer rows into int64 keys; bases must exceed coordinate ranges"""
    key = np.zeros(arr.shape[0], dtype=np.int64)
    for j in range(arr.shape[1]):
        key = key * bases[j] + (arr[:, j] + OFF[j] if False else arr[:, j])
    return key


def keys(arr, offs, bases):
    key = np.zeros(arr.shape[0], dtype=np.int64)
    for j in range(arr.shape[1]):
        key = key * bases[j] + (arr[:, j] + offs[j])
    return key


def entropy(counts):
    c = np.asarray(counts, dtype=np.float64); t = c.sum()
    p = c / t
    return float(-(p * np.log(p)).sum())


def main(L, Pm, Pn, S, do_chain=True):
    g = build(L, Pm, Pn, S)
    N = g["N"]
    k0 = keys(g["P0"], [0, 0, 0], [2 * L, Pm, Pn])
    k1 = keys(g["P1"], [0, 0, 0], [10**6, 10**6, 10**7])
    k2 = keys(g["P2"], [0, 0, -Pm, -Pn][:0] + [0, 0, 0, Pm, Pn], [10**6, 10**6, 10**7, Pm + 1, Pn + 1])
    kd = keys(g["DIR"], [0, 0, 0, Pm, Pn], [10**6, 10**6, 10**7, Pm + 1, Pn + 1])
    assert len(np.unique(kd)) == N, "direction uniqueness fails"
    n0, n1, n2 = len(np.unique(k0)), len(np.unique(k1)), len(np.unique(k2))
    M = max(n0, n1, n2)
    lM = math.log(M)
    out = {}
    out["|G|"] = N; out["|P0|"] = n0; out["|P1|"] = n1; out["|P2|"] = n2
    out["M"] = M
    out["h_eff"] = math.log(N) / lM
    # exact entropies under uniform line law
    c0 = np.bincount(np.unique(k0, return_inverse=True)[1])
    c1 = np.bincount(np.unique(k1, return_inverse=True)[1])
    c2 = np.bincount(np.unique(k2, return_inverse=True)[1])
    out["x0"] = entropy(c0) / lM; out["x1"] = entropy(c1) / lM; out["x2"] = entropy(c2) / lM
    # lower bound |P1| >= sum_{(a,b)} (L + a(Pm-1) + b(Pn-1))
    lb1 = sum(L + a * (Pm - 1) + b * (Pn - 1) for a, b in S)
    out["|P1|_lower"] = lb1
    if not do_chain:
        return out
    # genuine chain s=0, v=1, u=1, r=2, c=1
    order0 = np.argsort(k0, kind="stable"); order1 = np.argsort(k1, kind="stable")
    u0, start0, cnt0 = np.unique(k0, return_index=True, return_counts=True)
    u1, start1, cnt1 = np.unique(k1, return_index=True, return_counts=True)
    fib0 = order0; fib1 = order1
    # Q(s;u,v) = H(P1(A),P1(B)) over pairs (A,B) joined at 0
    qcount = Counter()
    zc = Counter(); yc = Counter(); oc = Counter()
    walkU = []; walkB = []; walkA = []; walkC = []
    nw = 0
    for ib in range(N):
        f = start0[np.searchsorted(u0, k0[ib])]; c = cnt0[np.searchsorted(u0, k0[ib])]
        A_idx = fib0[f:f + c]
        V = k1[ib]
        f1 = start1[np.searchsorted(u1, V)]; c1_ = cnt1[np.searchsorted(u1, V)]
        C_idx = fib1[f1:f1 + c1_]
        for ia in A_idx:
            x = k1[ia]
            for ic in C_idx:
                qcount[(int(x), int(V))] += 1
        nw += c * c1_
    out["walks"] = nw
    npairs = sum(qcount.values())
    qH = entropy(list(qcount.values()))
    out["q"] = qH / lM
    # vectorised walk arrays
    ia_l = []; ic_l = []; ib_l = []
    for ib in range(N):
        f = start0[np.searchsorted(u0, k0[ib])]; c = cnt0[np.searchsorted(u0, k0[ib])]
        A_idx = fib0[f:f + c]
        V = k1[ib]
        f1 = start1[np.searchsorted(u1, V)]; c1_ = cnt1[np.searchsorted(u1, V)]
        C_idx = fib1[f1:f1 + c1_]
        n_ = c * c1_
        ia_l.append(np.repeat(A_idx, c1_)); ic_l.append(np.tile(C_idx, c)); ib_l.append(np.full(n_, ib, dtype=np.int64))
    IA = np.concatenate(ia_l); IC = np.concatenate(ic_l); IB = np.concatenate(ib_l)
    assert IA.size == nw
    X = g["P1"][IA]; D = g["DIR"][IC]; U = g["P0"][IB]; Z = g["P2"][IA]
    Y = X + D
    W = U + 2 * D
    ky = keys(Y, [0, 0, L + Pm * max(a for a, _ in S) + Pn * max(b for _, b in S), Pn, Pn],
              [2 * Pm if False else 10**3, 10**3, 10**7, Pn + 1, Pn + 1])
    kz = keys(Z, [0, 0, 0, Pm, Pn], [10**6, 10**6, 10**7, Pm + 1, Pn + 1])
    kw = keys(W, [0, 0, 0, 0, 0], [10**9, 10**9, 10**9, 10**9, 10**9])
    ko = kz * (10**12) + (ky % (10**12))  # composite output key
    ku = keys(U, [0, 0, 0], [2 * L, Pm, Pn])
    out["y"] = entropy(np.bincount(np.unique(ky, return_inverse=True)[1])) / lM
    out["z"] = entropy(np.bincount(np.unique(kw, return_inverse=True)[1])) / lM
    out["xZ"] = entropy(np.bincount(np.unique(kz, return_inverse=True)[1])) / lM
    _, inv = np.unique(ko, return_inverse=True)
    Lo = np.bincount(inv)
    out["outputs"] = Lo.size
    out["L_min"] = int(Lo.min()); out["L_max"] = int(Lo.max())
    out["H(Z,W)/logM"] = entropy(Lo) / lM
    # H(U | O): within each output, distribution of U
    order = np.argsort(inv, kind="stable"); inv_s = inv[order]; ku_s = ku[order]
    starts = np.searchsorted(inv_s, np.arange(Lo.size))
    HU = 0.0
    Tw = 0.0
    distinctU = True
    for o in range(Lo.size):
        s = starts[o]; e = s + Lo[o]
        us = ku_s[s:e]
        cntu = np.unique(us).size
        if cntu != Lo[o]:
            distinctU = False
        out["disturbed"] = None
    # exact per-output posterior over U (weights 1/kappa_B) -- here compute masses exactly
    deg0 = cnt0[np.searchsorted(u0, k0)]  # deg_s(B)
    deg1 = cnt1[np.searchsorted(u1, k1)]  # deg_v(B)
    kappa = deg0[IB] * deg1[IB]
    mass = 1.0 / kappa
    # posterior weights per output
    for o in range(Lo.size):
        s = starts[o]; e = s + Lo[o]
        w = mass[order[s:e]]; us = ku_s[s:e]
        tot = w.sum()
        # aggregate weights by U
        ub, uinv = np.unique(us, return_inverse=True)
        agg = np.bincount(uinv, weights=w)
        p = agg / agg.sum()
        HU += (tot / N) * (-(p * np.log(p)).sum())
        Tw += (tot / N) * (agg.max() / agg.sum())
    out["w_r"] = HU / lM
    out["T_r (logM units: -log T/logM)"] = -math.log(Tw) / lM
    out["U distinct on every output"] = distinctU
    out["H(A,B,C)/logM"] = (math.log(N) + float((np.log(kappa) / kappa).sum() / N)) / lM
    out["K_r"] = out["xZ"] + out["z"] - out["H(Z,W)/logM"]
    return out


if __name__ == "__main__":
    p = int(sys.argv[1]) if len(sys.argv) > 1 else 3
    S = [(a, b) for a in range(p) for b in range(p)]
    res = main(p, p, p, S)
    for k_, v in res.items():
        print(f"{k_}: {v}")
