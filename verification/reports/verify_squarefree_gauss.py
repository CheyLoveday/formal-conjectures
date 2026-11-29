#!/usr/bin/env python3
"""Independent numerical assessment of `SquarefreeGauss`.

`SquarefreeGauss` (erdos-code archive, GaussCount.lean) is

    forall d, Squarefree d -> d % 8 = 3 -> 3 < d -> 24 * h d <= r3 d

where r3 d counts all signed ordered integer triples with x^2+y^2+z^2 = d and
h d counts reduced primitive positive definite forms of discriminant -d.

For each squarefree d = 3 mod 8 with d > 3 this script computes, from scratch:

  r3(d)  direct count of unordered magnitude triples, weighted 48 for
         pairwise-distinct magnitudes and 24 for a repeated one (this weighting
         is itself checked by an independent signed-ordered enumeration on a
         sample).
  h(d)   reduced primitive forms a X^2 + bXY + cY^2 of discriminant -d:
         1 <= a, |b| <= a, a <= c, (a = |b| or a = c -> 0 <= b), b^2-4ac = -d,
         gcd(a,b,c) = 1.
  S(d)   #{ (a,b) : a,b >= 1, 2a^2 + b^2 = d }   (repeated-coordinate pairs)
  D(d)   #{ {a<b<c} : a^2+b^2+c^2 = d }          (distinct-coordinate orbits)

and reports whether r3 = 24h, r3 = 24S + 48D, h = S + 2D, and which d are
non-representable by three pairwise distinct positive squares (the `Bad` set).
"""
import json
import sys
from math import isqrt

LIMIT = int(sys.argv[1]) if len(sys.argv) > 1 else 20000


def is_squarefree(n: int) -> bool:
    if n <= 0:
        return False
    m, p = n, 2
    while p * p <= m:
        if m % p == 0:
            m //= p
            if m % p == 0:
                return False
        p += 1
    return True


def prime_factors(n: int):
    fs, m, p = [], n, 2
    while p * p <= m:
        if m % p == 0:
            fs.append(p)
            while m % p == 0:
                m //= p
        p += 1
    if m > 1:
        fs.append(m)
    return fs


def magnitude_triples(d: int):
    """All 0 < a <= b <= c with a^2+b^2+c^2 = d."""
    out = []
    for a in range(1, isqrt(d) + 1):
        rem = d - a * a
        if rem <= 0:
            break
        for b in range(a, isqrt(rem) + 1):
            r2 = rem - b * b
            if r2 < b * b:
                break
            c = isqrt(r2)
            if c * c == r2:
                out.append((a, b, c))
    return out


def r3_from_magnitudes(d: int):
    """Signed ordered count derived from the magnitude triples."""
    total = 0
    for (a, b, c) in magnitude_triples(d):
        if a == b == c:
            total += 8          # only d = 3; excluded by 3 < d below
        elif a == b or b == c:
            total += 24
        else:
            total += 48
    return total


def r3_bruteforce(d: int):
    """Independent signed ordered enumeration (slow; for cross-checks)."""
    r = isqrt(d)
    n = 0
    for x in range(-r, r + 1):
        for y in range(-r, r + 1):
            rem = d - x * x - y * y
            if rem < 0:
                continue
            z = isqrt(rem)
            if z * z == rem:
                n += 1 if z == 0 else 2
    return n


def reduced_primitive_forms(d: int):
    """Reduced primitive positive definite forms of discriminant -d."""
    out = []
    a = 1
    while 3 * a * a <= d:
        for b in range(-a, a + 1):
            num = b * b + d
            if num % (4 * a):
                continue
            c = num // (4 * a)
            if c < a:
                continue
            if (abs(b) == a or a == c) and b < 0:
                continue
            from math import gcd
            if gcd(gcd(a, abs(b)), c) != 1:
                continue
            out.append((a, b, c))
        a += 1
    return out


def repeated_pairs(d: int):
    out = []
    a = 1
    while 2 * a * a < d:
        r = d - 2 * a * a
        b = isqrt(r)
        if b * b == r and b >= 1:
            out.append((a, b))
        a += 1
    return out


def distinct_orbits(d: int):
    return [(a, b, c) for (a, b, c) in magnitude_triples(d) if a < b < c]


def main():
    rows = []
    bad_squarefree = []
    failures = []
    crosscheck_ok = True
    for d in range(3, LIMIT + 1):
        if d % 8 != 3:
            continue
        if not is_squarefree(d):
            continue
        mags = magnitude_triples(d)
        r3 = r3_from_magnitudes(d)
        if d <= 3000:
            if r3_bruteforce(d) != r3:
                crosscheck_ok = False
                failures.append({"d": d, "kind": "r3 weighting"})
        h = len(reduced_primitive_forms(d))
        S = len(repeated_pairs(d))
        D = len(distinct_orbits(d))
        w = len(prime_factors(d))
        G = 2 ** (w - 1)
        bad = (D == 0)
        rows.append({"d": d, "r3": r3, "h": h, "S": S, "D": D,
                     "omega": w, "G": G, "bad": bad})
        if bad:
            bad_squarefree.append(d)
        if r3 != 24 * h:
            failures.append({"d": d, "kind": "r3 = 24h", "r3": r3, "h": h})
        if r3 != 24 * S + 48 * D:
            failures.append({"d": d, "kind": "r3 decomposition"})
        if h != S + 2 * D:
            failures.append({"d": d, "kind": "h = S+2D"})
        if bad and S != G:
            failures.append({"d": d, "kind": "bad: S != 2^(omega-1)",
                             "S": S, "G": G})
        if S > G:
            failures.append({"d": d, "kind": "S > 2^(omega-1)", "S": S,
                             "G": G})

    summary = {
        "limit": LIMIT,
        "count_squarefree_3mod8_gt3": len(rows),
        "r3_bruteforce_crosscheck_upto_3000": crosscheck_ok,
        "squarefree_bad_d": bad_squarefree,
        "claimed_cores": [3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627],
        "bad_set_matches_cores": bad_squarefree == [3, 11, 19, 43, 51, 67,
                                                    123, 163, 187, 267, 627],
        "failures": failures[:40],
        "num_failures": len(failures),
        "min_slack_r3_minus_24h": min(r["r3"] - 24 * r["h"] for r in rows),
        "max_slack_r3_minus_24h": max(r["r3"] - 24 * r["h"] for r in rows),
        "samples": [r for r in rows if r["d"] in
                    (11, 35, 43, 59, 163, 627, 2027, 8731, 19979)],
        "count_S_equals_G": sum(1 for r in rows if r["S"] == r["G"]),
        "count_bad": sum(1 for r in rows if r["bad"]),
        "r3_divisible_by_24": all(r["r3"] % 24 == 0 for r in rows),
    }
    print(json.dumps(summary, indent=1))


if __name__ == "__main__":
    main()
