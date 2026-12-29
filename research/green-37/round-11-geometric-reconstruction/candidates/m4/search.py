#!/usr/bin/env python3
"""Search small rational graphs for minimal witnesses to collision/projection phenomena."""
from fractions import Fraction
from collections import defaultdict
import itertools
from oracle import Graph, Chain, LogVec


def build_graph(dirs, avec):
    return Graph([((Fraction(a),), (Fraction(d),)) for d, a in zip(dirs, avec)])


def summarize(graph, s, v, u, c, rhos):
    ch = Chain(graph, s, v, u, c)
    out = {"N": graph.N, "walks": len(ch.rows)}
    for rho in rhos:
        groups = ch.output_groups(rho)
        stats = ch.posterior_stats(groups)
        pairs = sum(len(st["idxs"]) * (len(st["idxs"]) - 1) // 2 for st in stats)
        D_eq = 0
        D_diff = 0
        U_eq = 0
        for st in stats:
            for i, j in itertools.combinations(st["idxs"], 2):
                ri, rj = ch.rows[i], ch.rows[j]
                if ri["D"] == rj["D"]:
                    D_eq += 1
                else:
                    D_diff += 1
                if ri["U"] == rj["U"]:
                    U_eq += 1
        out[rho] = (pairs, D_eq, D_diff, U_eq, len(stats))
    return ch, out


def search_phenomena(dirs, avals_range, s, v, u, c, rhos):
    found = {}
    for avec in itertools.product(avals_range, repeat=len(dirs)):
        try:
            graph = build_graph(dirs, avec)
        except ValueError:
            continue
        # skip degenerate: need at least one collision in s- or v-fibers? no, allow all
        try:
            ch, summ = summarize(graph, s, v, u, c, rhos)
        except Exception:
            continue
        # P2: O_u collision
        p2 = summ[u][0] > 0 and summ[u][1] > 0  # pairs with D equal at rho=u
        # P1: off-diagonal collision at some rho != u with D diff
        p1 = any(summ[rho][2] > 0 for rho in rhos if rho != u)
        if p2 and "P2" not in found:
            found["P2"] = (avec, summ)
        if p1 and "P1" not in found:
            found["P1"] = (avec, summ)
        if "P2" in found and "P1" in found:
            break
    return found


if __name__ == "__main__":
    dirs = [Fraction(d) for d in (-2, -1, 0, 1, 2)]
    for s, v, u, c in [(0, 1, 2, 1), (0, 1, 2, 2), (0, 2, 1, 1)]:
        rhos = [r for r in (-2, -1, 3, 4) if r not in (s, u)] + [u]
        found = search_phenomena(dirs, range(-2, 3), s, v, u, c, rhos)
        print("params", s, v, u, c, "found keys", list(found.keys()))
        for key, (avec, summ) in found.items():
            print(" ", key, "a=", avec, "summary=", summ)
