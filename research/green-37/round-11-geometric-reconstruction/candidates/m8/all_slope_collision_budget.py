#!/usr/bin/env python3
"""Exact all-slope collision budget for 1D rational/integer graphs.

For a finite set of lines (a,d) with pairwise distinct directions d (scalars),
P_t(a,d)=a+t d.  Two distinct lines collide at exactly one rational
t=(a'-a)/(d-d').  Therefore, with n_{t,x}=#{g in G: P_t(g)=x},
    sum_{t in Q} sum_x n_{t,x}(n_{t,x}-1) = N(N-1)
exactly.  Consequence: if |P_t(G)|<=M^{1+o(1)} uniformly for all t of
height <=T outside a bounded exceptional set F, and N=M^{h+o(1)}, h>1,
then T <= M^{1/2+o(1)}.
The script checks the exact budget on integer/rational graphs, including
the Green-Ruza squares graph for Q=15 and Q=105.
"""
from fractions import Fraction
from collections import defaultdict, Counter
from math import isqrt
import json

def graph_squares(Q):
    # x_d = d^2 mod Q (0 <= x_d < Q), directions d=1..Q-1
    return [( (d * d) % Q, d) for d in range(1, Q)]

def collision_budget(lines):
    N = len(lines)
    dirs = [d for a, d in lines]
    assert len(set(dirs)) == N
    by_t = defaultdict(list)
    for i in range(N):
        ai, di = lines[i]
        for j in range(i + 1, N):
            aj, dj = lines[j]
            # P_t(i)=P_t(j) => t = (aj-ai)/(di-dj)
            t = Fraction(aj - ai, di - dj)
            by_t[t].append((i, j))
    total_ordered = 0
    per_t = {}
    for t, pairs in by_t.items():
        # fiber sizes at t
        fib = defaultdict(int)
        for a, d in lines:
            fib[a + t * d] += 1
        coll = sum(n * (n - 1) for n in fib.values())
        assert coll == 2 * len(pairs)
        total_ordered += coll
        per_t[str(t)] = dict(pairs=len(pairs), coll_ordered=coll,
                             num_fibres=len(fib))
    assert total_ordered == N * (N - 1), (N, total_ordered)
    return dict(N=N, distinct_collision_slopes=len(by_t),
                total_ordered_collisions=total_ordered,
                expected=N * (N - 1))

def main():
    results = []
    for Q in [7, 15, 35, 105]:
        g = graph_squares(Q)
        r = collision_budget(g)
        results.append(dict(Q=Q, **r))
        print(f"Q={Q}: N={r['N']}, slopes={r['distinct_collision_slopes']}, "
              f"ordered={r['total_ordered_collisions']}={r['expected']} PASS")
    # a generic small integer graph fixing directions
    g2 = [(0, 0), (1, 2), (-3, 5), (7, 11), (2, -7), (4, 13)]
    r2 = collision_budget(g2)
    results.append(dict(generic=True, **r2))
    print("generic:", r2)
    # exact derivation of the height inequality (symbolic sanity):
    # for each small t, sum_x n(n-1) >= N^2/|P_t| - N; number of t of
    # height <= T is (2T+1)^2 (coprime filter reduces it further).
    # sum over available t <= N(N-1); with |P_t|<=M this gives
    # (#t)(N^2/M - N) <= N^2.
    print("height bound: (#available t)*(N^2/M - N) <= N(N-1) <= N^2;")
    print("with N=M^{h+o(1)}, h>1, and #available t ~ T^2:")
    print("  T^2 <= M^{1+o(1)}  =>  T <= M^{1/2+o(1)}.")
    with open("all_slope_collision_budget.json", "w") as fh:
        json.dump(results, fh, indent=2)
    print("ALL-SLOPE COLLISION BUDGET PASS")

if __name__ == "__main__":
    main()
