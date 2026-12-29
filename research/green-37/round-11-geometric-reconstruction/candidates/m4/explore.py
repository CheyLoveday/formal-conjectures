#!/usr/bin/env python3
"""Small-graph exploration for minimal witnesses of collision/projection phenomena."""
from fractions import Fraction
from collections import defaultdict
import itertools
from oracle import Graph, Chain


def squares_graph(rng):
    return Graph([((d * d,), (d,)) for d in rng])


def test_graph(graph, s, v, u, c, rhos, verbose=False):
    ch = Chain(graph, s, v, u, c)
    info = {"N": graph.N, "walks": len(ch.rows), "D": ch.D}
    info["Hs"] = len(ch.fib_s)
    info["Hv"] = len(ch.fib_v)
    info["max_s"] = max(ch.deg_s.values())
    info["max_v"] = max(ch.deg_v.values())
    for rho in rhos:
        rho = Fraction(rho)
        if rho == ch.u:
            groups = ch.output_groups(rho)
        else:
            groups = ch.output_groups(rho)
        stats = ch.posterior_stats(groups)
        # count off-diagonal collision pairs
        pairs = sum(len(st["idxs"]) * (len(st["idxs"]) - 1) // 2 for st in stats)
        # distinct D among pairs, distinct U
        bad_D_same = 0
        bad_D_diff = 0
        pairs_with_D_equal = 0
        pairs_with_D_diff = 0
        for st in stats:
            idxs = st["idxs"]
            for i, j in itertools.combinations(idxs, 2):
                ri, rj = ch.rows[i], ch.rows[j]
                if ri["U"] == rj["U"]:
                    bad_D_same += 1
                if ri["D"] == rj["D"]:
                    pairs_with_D_equal += 1
                else:
                    pairs_with_D_diff += 1
        info[rho] = {"collision_pairs": pairs,
                     "D_equal_pairs": pairs_with_D_equal,
                     "D_diff_pairs": pairs_with_D_diff,
                     "U_equal_pairs": bad_D_same,
                     "n_out": len(stats)}
    return ch, info


if __name__ == "__main__":
    print("=== squares graph d in [-3..3], a=d^2 ===")
    G = squares_graph(range(-3, 4))
    print("N=", G.N, "dirs", G.directions())
    for t in [-1, 0, 1, 2, 3]:
        f = sorted(len(v) for v in G.fibers(t).values())
        print("t=", t, "|P_t|=", len(f), "fiber sizes", f)
    ch, info = test_graph(G, s=0, v=1, u=2, c=1, rhos=[-1, 3, 2])
    print(info)
