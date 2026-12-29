#!/usr/bin/env python3
"""Exploratory search for small rational Sidon bipartite graphs with
multi-bin output fibres / large dyadic entropy excess (diagnostic only)."""
import random, itertools
from collections import defaultdict, Counter
from fractions import Fraction
from math import log2


def eval_graph(S, T, edges, s=0, v=1, u=1, r=2, c=1):
    # lines from edges (U,V): P_s=U, P_v=V, direction d=V-U (s=0,v=1)
    lines = []
    dirs = set()
    for (U, V) in edges:
        d = V - U
        if d in dirs:
            return None
        dirs.add(d)
        lines.append((U, d))
    # build chain
    by_s = defaultdict(list)
    by_v = defaultdict(list)
    for i, (U, d) in enumerate(lines):
        by_s[U].append(i)
        by_v[U + d].append(i)
    deg_s = {k: len(x) for k, x in by_s.items()}
    deg_v = {k: len(x) for k, x in by_v.items()}
    rows = []
    for ib, (Ub, db) in enumerate(lines):
        Vb = Ub + db
        for ia in by_s[Ub]:
            Ua, da = lines[ia]
            Va = Ua + da
            X = Ua + u * da
            Z = Ua + r * da
            for ic in by_v[Vb]:
                Uc, dc = lines[ic]
                D = dc
                Y = X + c * D
                rows.append({'A': ia, 'B': ib, 'C': ic, 'Z': Z, 'Y': Y,
                             'deg_s': deg_s[Ub], 'deg_v': deg_v[Vb]})
    groups = defaultdict(list)
    for i, row in enumerate(rows):
        groups[(row['Z'], row['Y'])].append(i)
    return rows, groups, deg_s, deg_v, lines


def stats(rows, groups):
    N = None
    # N lines = number of distinct B? pass externally; derive from max B+1
    N = max(r['B'] for r in rows) + 1
    multi = 0
    max_excess = 0.0
    best = None
    TJ = Fraction(0); T = Fraction(0)
    for o, idx in groups.items():
        Z = sum(Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) for i in idx)
        probs = [Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) / Z for i in idx]
        H = -sum(float(p) * log2(float(p)) for p in probs)
        a = max(probs)
        excess = H - (-log2(float(a)))
        bins = defaultdict(int)
        for i in idx:
            rr = rows[i]
            bins[(rr['deg_s'].bit_length()-1, rr['deg_v'].bit_length()-1)] += 1
        if len(bins) > 1:
            multi += 1
        if excess > max_excess:
            max_excess = excess
            best = (o, len(idx), dict(bins), float(a), H, [str(p) for p in probs])
        maxw = max(Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) for i in idx)
        T += maxw / N
        for j, cnt in bins.items():
            mw = max(Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) for i in idx
                     if (rows[i]['deg_s'].bit_length()-1, rows[i]['deg_v'].bit_length()-1) == j)
            TJ += mw / N
    return multi, max_excess, best, T, TJ


def random_search(seed=0, trials=2000):
    rng = random.Random(seed)
    best_overall = None
    for tr in range(trials):
        m = rng.randint(4, 9)
        S = list(range(m)); T = list(range(m))
        # random edges with unique differences
        cand = [(U, V) for U in S for V in T]
        rng.shuffle(cand)
        edges = []
        used = set()
        for (U, V) in cand:
            if V - U in used:
                continue
            if rng.random() < 0.55:
                used.add(V - U); edges.append((U, V))
        if len(edges) < 6:
            continue
        out = eval_graph(S, T, edges)
        if out is None:
            continue
        rows, groups, ds, dv, lines = out
        if len(rows) > 4000:
            continue
        multi, max_excess, best, T, TJ = stats(rows, groups)
        if best and max_excess > 1.0 and (best_overall is None or max_excess > best_overall[0]):
            best_overall = (max_excess, multi, len(lines), len(rows), len(groups), best, edges, T, TJ)
    return best_overall


if __name__ == '__main__':
    for seed in range(5):
        res = random_search(seed=seed, trials=800)
        if res:
            ex, multi, nl, nw, ng, best, edges, T, TJ = res
            print('seed', seed, 'N', nl, 'walks', nw, 'outputs', ng,
                  'multi', multi, 'max_excess', ex, 'T', float(T), 'TJ', float(TJ))
            print('  best output:', best[:5])
            print('  edges:', edges)
