#!/usr/bin/env python3
"""Minimal-size search for exact witnesses on small rational direction-unique graphs."""
from fractions import Fraction
import itertools
from oracle import Graph, Chain


def build(dirs, avec):
    return Graph([((Fraction(a),), (Fraction(d),)) for d, a in zip(dirs, avec)])


def analyze(graph, s, v, u, c, rho):
    try:
        ch = Chain(graph, s, v, u, c)
    except Exception:
        return None
    # off-diagonal collision at rho != u
    gr = ch.output_groups(rho)
    pr = sum(len(st["idxs"]) * (len(st["idxs"]) - 1) // 2 for st in ch.posterior_stats(gr))
    gu = ch.output_groups(u)
    pu = sum(len(st["idxs"]) * (len(st["idxs"]) - 1) // 2 for st in ch.posterior_stats(gu))
    HU = ch.Hfun(lambda w: w["U"])
    HW = ch.Hfun(lambda w: ch.W(w, rho))
    HY = ch.Hfun(lambda w: w["Y"])
    return dict(pr=pr, pu=pu, hw=HW != HU, hy=HY != HW)


if __name__ == "__main__":
    params = [(0, 1, 2, 1, 3)]
    for N in (1, 2, 3, 4, 5):
        print(f"--- N={N} ---")
        found = {}
        for dirs in itertools.combinations(range(-3, 4), N):
            dirs = list(dirs)
            for avec in itertools.product(range(-2, 3), repeat=N):
                graph = build(dirs, avec)
                out = analyze(graph, *params[0])
                if out is None:
                    continue
                for key, cond in [("coll_r", out["pr"] > 0), ("coll_u", out["pu"] > 0),
                                  ("H(W)!=H(U)", out["hw"]), ("H(Y)!=H(W)", out["hy"])]:
                    if cond and key not in found:
                        found[key] = (tuple(dirs), avec, out)
                if len(found) == 4:
                    break
            if len(found) == 4:
                break
        for k, v in found.items():
            print(" ", k, "example", v)
