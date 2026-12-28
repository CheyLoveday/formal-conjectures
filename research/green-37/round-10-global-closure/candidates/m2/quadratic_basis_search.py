#!/usr/bin/env python3
"""Search quadratic-graph 3-AP difference bases in F_p^3 x F_p^2."""
import itertools
import random

RNG = random.Random(3715)
MONOS = [(i, j) for i in range(3) for j in range(i, 3)] + [(i,) for i in range(3)] + [()]


def terms(t):
    x0, x1, x2 = t
    return [x0*x0, x0*x1, x0*x2, x1*x1, x1*x2, x2*x2,
            x0, x1, x2, 1]


def make_map(p, coeff):
    table = {}
    for t in itertools.product(range(p), repeat=3):
        tt = terms(t)
        table[t] = tuple(sum(c*u for c, u in zip(coef, tt)) % p for coef in coeff)
    return table


def evaluate(p, trials):
    best = (p**5, None)
    for trial in range(trials):
        coeff = [[[RNG.randrange(p) for _ in MONOS] for _ in range(2)] for _ in range(3)]
        QX, QY, QZ = (make_map(p, c) for c in coeff)
        missing = 0
        worst = 0
        witnesses = {}
        for a in itertools.product(range(p), repeat=3):
            covered = {}
            for t in itertools.product(range(p), repeat=3):
                ta = tuple((t[i]+a[i]) % p for i in range(3))
                taa = tuple((t[i]+2*a[i]) % p for i in range(3))
                if all((QZ[taa][j]-2*QY[ta][j]+QX[t][j]) % p == 0 for j in range(2)):
                    b = tuple((QY[ta][j]-QX[t][j]) % p for j in range(2))
                    covered.setdefault(b, (t, ta, taa))
            miss = p*p-len(covered)
            missing += miss
            worst = max(worst, miss)
            for b, w in covered.items():
                witnesses[(a, b)] = w
        if missing < best[0]:
            best = (missing, coeff)
            print("BEST trial", trial, "missing", missing, "worst_a", worst,
                  "coeff", coeff, flush=True)
        if missing == 0:
            print("FULL COVER trial", trial, "coeff", coeff, flush=True)
            assert len(witnesses) == p**5
            print("WITNESS_COUNT", len(witnesses), flush=True)
            return coeff, witnesses
    print("NO FULL COVER; best missing", best[0], flush=True)
    return None, None


if __name__ == "__main__":
    import sys
    p = int(sys.argv[1]) if len(sys.argv) > 1 else 3
    trials = int(sys.argv[2]) if len(sys.argv) > 2 else 10000
    evaluate(p, trials)
