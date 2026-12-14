"""Check the signed injection by two distinct enumerations on small moduli."""

from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
import json
from math import gcd, prod


def sample(radical, m, d, T):
    primes = [p for p in (2, 3, 5, 7, 11, 13) if radical % p == 0]
    assert prod(primes) == radical and m % 2
    places = [p for p in primes if (2 * m) % p]
    P = prod(places)
    assert gcd(d, P) == 1
    M = P**4
    bins = defaultdict(list)
    for t in range(1, T + 1):
        if gcd(t, P) == 1:
            bins[t * t % M].append(t)
    direct = {(s, t) for row in bins.values() for s, t in combinations(row, 2)}
    signed = {}
    for A in range(1, P + 1):
        if P % A:
            continue
        B = P // A
        for minus in range(A**4, T, A**4):
            for plus in range(minus + (B**4 - minus % B**4), 2 * T + 1 - minus, B**4):
                if (plus - minus) % 2:
                    continue
                s, t = (plus - minus) // 2, (plus + minus) // 2
                if gcd(s * t, P) != 1:
                    continue
                assert 0 < s < t <= T and (s, t) not in signed
                signed[s, t] = [A, B]
    assert direct == set(signed)
    assert len(direct) * M <= 4 * 2 ** len(places) * T * T
    # Invert b by residue lookup, then recheck by a direct congruence.
    classes = defaultdict(list)
    for b in range(1, M):
        if gcd(b, P) == 1:
            classes[-pow(d * b**3, -1, M) % M].append(b)
    top = max(map(len, classes.values()))
    assert top <= 3 ** len(places)
    triples = 0
    for s, t in sorted(direct):
        for b in classes[s * s % M]:
            assert (d * b**3 * s * s + 1) % M == (d * b**3 * t * t + 1) % M == 0
            triples += 1
    mixed = sorted([s, t, A, B] for (s, t), (A, B) in signed.items() if min(A, B) > 1)
    return dict(
        radical=radical,
        m=m,
        d=d,
        P=P,
        T=T,
        pairs=len(direct),
        mixed=len(mixed),
        example=mixed[:1],
        max_cube_fibre=top,
        triples=triples,
    )


def main():
    assert (5 - 3 * F(19, 20)) / 2 == F(43, 40)
    assert 2 * F(43, 40) - F(4, 3) == F(49, 60)
    assert F(2, 3) + F(2, 9) + F(2, 100) < 1
    rows = [
        sample(*r)
        for r in [
            (6, 1, 1, 200),
            (10, 1, 3, 250),
            (21, 7, 7, 81),
            (30, 1, 1, 3000),
            (42, 1, 5, 5100),
            (70, 5, 5, 3650),
        ]
    ]
    assert any(r["mixed"] for r in rows) and any(not r["pairs"] for r in rows)
    assert rows[0]["max_cube_fibre"] == 3
    # Removing the unit guard invalidates the fourth-power split at 3.
    s, t = 3, 30
    assert (t * t - s * s) % 81 == 0 and (t - s) % 81 and (t + s) % 81
    print(json.dumps(dict(cases=rows, nonunit_pair=[s, t]), indent=2))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    main()
