"""Check necessary congruences of the homogeneous trace form before solving."""

from mixed import PRIMES, cover, classify, digest, evaluate, thue
from collections import Counter
from functools import lru_cache
import json
import sys


@lru_cache(maxsize=None)
def possible(B, c, a, p):
    # Local compatibility of the original equality, tested before descent.
    m = 8 if p == 2 else 9 if p == 3 else p
    left = {(1 + B * u * u) % m for u in range(m) if B % p or u % p == 0}
    right = {c * h**3 % m for h in range(m) if c % p or h % p == 0}
    if p == 2:
        right &= {1, 3, 5, 7} if a == 1 else {0}
    return bool(left & right)


@lru_cache(maxsize=None)
def cubes(m):
    return {pow(x, 3, m) for x in range(m) if x % m}


def trace_ok(T, a, p):
    # T(1,y) and T(0,1) cover the projective line at a prime.
    # At 9 add (3,1) and (6,1) to cover the other primitive vectors.
    m = 9 if p == 3 else p
    rhs = 2 // a
    representatives = [(1, y) for y in range(m)] + [(x, 1) for x in range(0, m, p)]
    for x, y in representatives:
        v = evaluate(T, x, y) % m
        if any(v * k % m == rhs for k in cubes(m)):
            return True
    return False


def sieve(bound):
    counts, coverage, cases = cover(bound)
    left = []
    tests = Counter()
    for row in cases:
        B, c, a, T, U = row
        primes = [p for p in PRIMES if p <= bound]
        bad = next((q for q in primes if not possible(B, c, a, q)), None)
        if bad:
            tests["source_mod_" + str(bad)] += 1
            continue
        bad = next(
            (q for q in primes if q % 3 == 1 or q == 3 if not trace_ok(T, a, q)), None
        )
        if bad:
            tests["trace_mod_" + str(bad)] += 1
            continue
        left.append(row)
    return counts, coverage, cases, tests, left


def run(bound, solver=thue):
    counts, coverage, cases, tests, left = sieve(bound)
    rows = solver(left)
    checks, starts = classify(left, rows)
    return {
        "bound": bound,
        "assignments": 4 ** (PRIMES.index(bound) + 1),
        "full_cover": dict(counts),
        "coverage_hash": digest(coverage),
        "forms_hash": digest(cases),
        "discarded": dict(tests),
        "selected": len(left),
        "selected_hash": digest(left),
        "solver_hash": digest(rows),
        "nonempty_solution_lists_one_based": [
            [i, r] for i, r in enumerate(rows, 1) if r
        ],
        "checks": dict(checks),
        "both": sum(r[-1] * r[-2] for r in starts),
        "unique": len(starts),
        "columns": ["N", "B", "c", "u", "h", "powerful", "cube_full"],
        "rows": starts,
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(run(int(sys.argv[1])), indent=2))
