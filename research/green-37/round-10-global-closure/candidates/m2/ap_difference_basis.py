#!/usr/bin/env python3
"""Search Z/(p^5Z) for a small set containing a 3-AP of every difference.

If x,y,z in S and y-x=d, z-y=d, then f(d)=x gives f(d),f(d)+d,
f(d)+2d in S.  Thus |S|<=p^3 yields a direction-unique graph with three
small projections in a group of size p^5.
"""
import random
from collections import Counter

P = 3
N = P**5
SIZE = P**3
RNG = random.Random(20261228)


def aps(S):
    S = set(S)
    out = []
    for y in S:
        for x in S:
            z = (2*y-x) % N
            if z in S:
                out.append((x, y, z, (y-x) % N))
    return out


def coverage(S):
    cnt = Counter()
    for x, y, z, d in aps(S):
        cnt[d] += 1
    return cnt


def main():
    S = {0}
    while len(S) < SIZE:
        old = coverage(S)
        best_gain = -1
        best = []
        best_new = None
        for cand in range(N):
            if cand in S:
                continue
            T = S | {cand}
            now = coverage(T)
            gain = sum(1 for d in now if not old[d])
            if gain > best_gain:
                best_gain, best, best_new = gain, [cand], now
            elif gain == best_gain:
                best.append(cand)
        if best_gain == 0:
            print("GREEDY STALL", len(S), "uncovered", N-len(old), flush=True)
            cand = RNG.choice([x for x in range(N) if x not in S])
            S.add(cand)
        else:
            cand = RNG.choice(best)
            S.add(cand)
            print("ADD", cand, "size", len(S), "new", best_gain,
                  "uncovered", N-len(best_new), flush=True)
    cnt = coverage(S)
    print("GREEDY RESULT", sorted(S), "covered", len(cnt), flush=True)
    best_S = set(S)
    best_uncovered = N-len(cnt)
    # Random swap descent, with occasional neutral moves and restarts.
    for restart in range(30):
        if restart:
            S = set(best_S)
            for _ in range(restart % 5):
                S.remove(RNG.choice(tuple(S)))
                S.add(RNG.choice([x for x in range(N) if x not in S]))
        cnt = coverage(S)
        uncovered = N-len(cnt)
        stale = 0
        for it in range(4000):
            if uncovered == 0:
                print("FULL COVER", sorted(S), flush=True)
                witnesses = {}
                for x, y, z, d in aps(S):
                    witnesses.setdefault(d, (x, y, z))
                assert len(witnesses) == N
                print("WITNESSES", [witnesses[d] for d in range(N)], flush=True)
                return
            rem = RNG.choice(tuple(S - {0}))
            add = RNG.choice([x for x in range(N) if x not in S])
            T = (S-{rem}) | {add}
            tcnt = coverage(T)
            tu = N-len(tcnt)
            if tu <= uncovered or (stale > 100 and RNG.random() < 0.002):
                S, cnt, uncovered = T, tcnt, tu
                stale = 0 if tu < best_uncovered else stale+1
                if tu < best_uncovered:
                    best_uncovered = tu
                    best_S = set(T)
                    print("BEST", best_uncovered, "restart", restart, "iter", it,
                          sorted(best_S), flush=True)
            else:
                stale += 1
        print("RESTART", restart, "current", uncovered, "best", best_uncovered, flush=True)
    print("FAILED TO REACH FULL COVER; best uncovered", best_uncovered)


if __name__ == "__main__":
    main()
