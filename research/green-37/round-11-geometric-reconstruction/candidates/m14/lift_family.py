#!/usr/bin/env python3
"""Integer (rational) lift of the Round-10 m2 nonlinear finite-field family.

Over F_p^5 (m2 adversary_residual.md): P_0=(0,0,l,m,n), d=(a,b,-l/2+am+bn,-m,-n), M=p^3.
Dropping the modulus gives a genuine rational graph over Z:
  l' in [0,L), m in [0,Pm), n in [0,Pn), (a,b) in S,
  P_0=(0,0,2l',m,n), P_1=(a,b,l'+am+bn,0,0), P_2=(2a,2b,2(am+bn),-m,-n),
  d  =(a,b,-l'+am+bn,-m,-n).
Chain: s=0, v=u=1, r=2, c=1 (lambda_2 = 2). Walk (A,B,C): B uniform, A uniform in
the P_0-fiber of P_0(B), C uniform in the P_1-fiber of P_1(B); mass 1/(N deg_0(B) deg_1(B)).
Every printed entropy is the exact integer-count entropy divided by log M,
M = max(|P_0|,|P_1|,|P_2|). Floats appear only inside logarithms.
"""
import sys, math
import numpy as np
from collections import Counter


def autokeys(arr):
    mn = arr.min(axis=0); mx = arr.max(axis=0)
    bases = (mx - mn + 1).astype(np.int64)
    prod = int(np.prod(bases.astype(object)))
    assert prod < 2**62, prod
    key = np.zeros(arr.shape[0], dtype=np.int64)
    for j in range(arr.shape[1]):
        key = key * bases[j] + (arr[:, j] - mn[j])
    return key


def entropy(counts):
    c = np.asarray(counts, dtype=np.float64); p = c / c.sum()
    return float(-(p * np.log(p)).sum())


def build(L, Pm, Pn, S):
    ab = np.array(sorted(S), dtype=np.int64)
    LL, MM, NN, SS = np.meshgrid(np.arange(L), np.arange(Pm), np.arange(Pn), np.arange(len(ab)), indexing="ij")
    l_ = LL.ravel(); mm = MM.ravel(); nn = NN.ravel(); si = SS.ravel()
    a = ab[si, 0]; b = ab[si, 1]
    F = a * mm + b * nn
    g = dict(l=l_, m=mm, n=nn, a=a, b=b, N=l_.size)
    g["P0"] = np.stack([2 * l_, mm, nn], 1)
    g["U5"] = np.stack([2 * l_, mm, nn, np.zeros_like(a), np.zeros_like(a)], 1)
    g["P1"] = np.stack([a, b, l_ + F], 1)
    g["X5"] = np.stack([a, b, l_ + F, np.zeros_like(a), np.zeros_like(a)], 1)
    g["P2"] = np.stack([2 * a, 2 * b, 2 * F, -mm, -nn], 1)
    g["DIR"] = np.stack([a, b, -l_ + F, -mm, -nn], 1)
    return g


def run(L, Pm, Pn, S, do_chain=True):
    g = build(L, Pm, Pn, S); N = g["N"]
    k0, k1, k2, kd = autokeys(g["P0"]), autokeys(g["P1"]), autokeys(g["P2"]), autokeys(g["DIR"])
    assert np.unique(kd).size == N, "direction uniqueness"
    u0, ct0 = np.unique(k0, return_counts=True); st0 = np.concatenate([[0], np.cumsum(ct0)[:-1]])
    u1, ct1 = np.unique(k1, return_counts=True); st1 = np.concatenate([[0], np.cumsum(ct1)[:-1]])
    n0, n1, n2 = u0.size, u1.size, np.unique(k2).size
    M = max(n0, n1, n2); lM = math.log(M)
    o = {"|G|": N, "|P0|": n0, "|P1|": n1, "|P2|": n2, "M": M,
         "|P1| lower bound sum(L+a(Pm-1)+b(Pn-1))": int(sum(L + a * (Pm - 1) + b * (Pn - 1) for a, b in S))}
    o["h_eff=log|G|/logM"] = math.log(N) / lM
    o["x0"] = entropy(ct0) / lM; o["x1"] = entropy(ct1) / lM; o["x2"] = entropy(np.unique(k2, return_counts=True)[1]) / lM
    if not do_chain:
        return o
    fib0 = np.argsort(k0, kind="stable"); fib1 = np.argsort(k1, kind="stable")
    loc0 = np.searchsorted(u0, k0); loc1 = np.searchsorted(u1, k1)
    ia_l, ic_l, ib_l = [], [], []
    qcount = Counter()
    for ib in range(N):
        s0, c = st0[loc0[ib]], ct0[loc0[ib]]
        s1, c1_ = st1[loc1[ib]], ct1[loc1[ib]]
        A = fib0[s0:s0 + c]; C = fib1[s1:s1 + c1_]
        V = int(k1[ib])
        for ia in A:
            qcount[(int(k1[ia]), V)] += 1
        ia_l.append(np.repeat(A, c1_)); ic_l.append(np.tile(C, c)); ib_l.append(np.full(c * c1_, ib, dtype=np.int64))
    IA = np.concatenate(ia_l); IC = np.concatenate(ic_l); IB = np.concatenate(ib_l)
    o["walks"] = int(IA.size)
    o["q=H(P1(A),P1(B))/logM"] = entropy(list(qcount.values())) / lM
    X = g["X5"][IA]; D = g["DIR"][IC]; U = g["U5"][IB]; Z = g["P2"][IA]
    Y = X + D; W = U + 2 * D
    ky, kz, kw, ku = autokeys(Y), autokeys(Z), autokeys(W), autokeys(U)
    # (entropies of Y and W are computed later with exact walk masses)
    o["x_r=H(Z)/logM"] = entropy(np.unique(kz, return_counts=True)[1]) / lM
    o["|Y support|"] = int(np.unique(ky).size); o["|W support|"] = int(np.unique(kw).size)
    out = np.stack([kz, ky], 1); _, inv = np.unique(out, axis=0, return_inverse=True)
    inv = inv.ravel(); Lo = np.bincount(inv)
    o["outputs (Z,Y)"] = int(Lo.size); o["L_o min/max"] = (int(Lo.min()), int(Lo.max()))
    # (H(Z,W) computed below with exact walk masses)
    o["E log L_o /logM (unweighted legal count)"] = float((Lo * np.log(Lo)).sum() / Lo.sum()) / lM
    o["H(L_o)/logM"] = entropy(Lo) / lM
    deg0 = ct0[loc0]; deg1 = ct1[loc1]
    kappa = deg0[IB] * deg1[IB]
    mass = 1.0 / kappa
    order = np.argsort(inv, kind="stable"); inv_s = inv[order]
    ku_s = ku[order]; m_s = mass[order]
    starts = np.searchsorted(inv_s, np.arange(Lo.size))
    HU = Tw = HO = 0.0; distinctU = True; maxratio = 0.0
    po = np.empty(Lo.size)
    for t in range(Lo.size):
        s, e = starts[t], starts[t] + Lo[t]
        us = ku_s[s:e]; w = m_s[s:e]
        ub, uinv = np.unique(us, return_inverse=True)
        if ub.size != Lo[t]:
            distinctU = False
        agg = np.bincount(uinv, weights=w)
        p = agg / agg.sum(); tot = w.sum()
        po[t] = tot / N
        HU += tot / N * -(p * np.log(p)).sum()
        Tw += tot / N * p.max()
        maxratio = max(maxratio, w.max() / w.min())
    HO = float(-(po * np.log(po)).sum())          # H(Z,Y)=H(Z,W) with exact masses
    o["H(Z,W)/logM"] = HO / lM
    # mass-weighted entropies of Y and W
    for name, key in (("y=H(Y)/logM", ky), ("z=H(W)/logM", kw)):
        _, invk = np.unique(key, return_inverse=True)
        pk = np.bincount(invk, weights=mass) / N
        o[name] = float(-(pk * np.log(pk)).sum()) / lM
    o["w_r=H(U|Z,Y)/logM"] = HU / lM
    o["-log T_r /logM"] = -math.log(Tw) / lM
    o["U distinct on every output"] = distinctU
    o["max/min walk mass within an output (max over outputs)"] = maxratio
    o["H(A,B,C)/logM"] = (math.log(N) + float((np.log(kappa) / kappa).sum() / N)) / lM
    o["K_r"] = o["x_r=H(Z)/logM"] + o["z=H(W)/logM"] - o["H(Z,W)/logM"]
    o["identity residual H(Z,W)-(H(A,B,C)-w_r)"] = o["H(Z,W)/logM"] - (o["H(A,B,C)/logM"] - o["w_r=H(U|Z,Y)/logM"])
    o["H(D|U)=E_B log(deg0 deg1)/logM"] = float(np.log(ct0[loc0] * ct1[loc1]).sum() / N) / lM
    return o


if __name__ == "__main__":
    p = int(sys.argv[1])
    S = [(a, b) for a in range(p) for b in range(p)]
    for k_, v in run(p, p, p, S).items():
        print(f"{k_}: {v}")
