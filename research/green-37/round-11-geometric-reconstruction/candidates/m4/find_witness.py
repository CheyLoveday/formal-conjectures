#!/usr/bin/env python3
"""Find a compact rational graph witnessing all key phenomena simultaneously."""
from fractions import Fraction
import itertools
from oracle import Graph, Chain


def build(dirs, avec):
    return Graph([((Fraction(a),), (Fraction(d),)) for d, a in zip(dirs, avec)])


def analyze(graph, s, v, u, c, rho_other):
    ch = Chain(graph, s, v, u, c)
    res = {}
    res["N"] = graph.N
    res["walks"] = len(ch.rows)
    res["deg_s"] = sorted(ch.deg_s.values())
    res["deg_v"] = sorted(ch.deg_v.values())
    if max(ch.deg_s.values()) < 2 or max(ch.deg_v.values()) < 2:
        return None
    # off-diagonal collision at rho_other with D != D'
    gr = ch.output_groups(rho_other)
    p_r = 0
    d_diff = 0
    for st in ch.posterior_stats(gr):
        for i, j in itertools.combinations(st["idxs"], 2):
            p_r += 1
            if ch.rows[i]["D"] != ch.rows[j]["D"]:
                d_diff += 1
    if d_diff == 0:
        return None
    # O_u collision with D == D'
    gu = ch.output_groups(u)
    p_u = 0
    d_eq = 0
    for st in ch.posterior_stats(gu):
        for i, j in itertools.combinations(st["idxs"], 2):
            p_u += 1
            if ch.rows[i]["D"] == ch.rows[j]["D"]:
                d_eq += 1
    if p_u == 0 or d_eq != p_u:
        return None
    # entropy discrepancy witnesses
    HU = ch.Hfun(lambda r: r["U"])
    HWa = ch.Hfun(lambda r: ch.W(r, rho_other))
    HY = ch.Hfun(lambda r: r["Y"])
    res["H(W)!=H(U)"] = (HWa != HU)
    res["H(Y)!=H(W)"] = (HY != HWa)
    res["H(W_other)!=H(U)"] = res["H(W)!=H(U)"]
    res["pair_count_r"] = p_r
    res["pair_count_u"] = p_u
    return ch, res


if __name__ == "__main__":
    dirs = [Fraction(d) for d in (-2, -1, 0, 1, 2)]
    params = [
        (0, 1, 2, 1, 3),
        (0, 1, 2, 1, -1),
        (0, 2, 1, 1, 3),
        (0, 1, 3, 1, 2),
        (0, 2, 3, 1, 1),
    ]
    hits = []
    for s, v, u, c, rho in params:
        if rho in (s, u):
            continue
        for avec in itertools.product(range(-2, 3), repeat=len(dirs)):
            graph = build(dirs, avec)
            out = analyze(graph, s, v, u, c, rho)
            if out is None:
                continue
            ch, res = out
            score = (res["H(W)!=H(U)"], res["H(Y)!=H(W)"], len(ch.rows))
            if res["H(W)!=H(U)"] and res["H(Y)!=H(W)"]:
                hits.append((score, (s, v, u, c, rho), avec, res))
                if len(hits) >= 5:
                    break
        if len(hits) >= 5:
            break
    hits.sort(key=lambda x: x[0][2])
    for h in hits[:5]:
        print(h)
