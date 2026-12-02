"""Reweight Yi Yu's published one-sign certificates for a prescribed first split prime."""

import argparse
import sys
from decimal import Decimal, localcontext
from fractions import Fraction
from functools import cache
from hashlib import sha256
from itertools import accumulate
import json
from math import isqrt
from pathlib import Path
from zipfile import ZipFile

ARCHIVE_SHA = "06ac36cc69bc5fad479b10d90eabc1415138533e785fbf7502b84fa8997219d8"
DATA_SHA = "53e2f0f9ae08656689b397dd0a0c4f865d9234025604be9ac894d0e7c8cf53e3"
# Yu, section 5.2, a=1, s=-1. Each value is rounded down in the source.
BASES = {
    1709: "41.635",
    2143: "47.108",
    2213: "47.658",
    2311: "48.916",
    2389: "49.897",
    2477: "50.971",
    2593: "51.919",
    2693: "53.099",
    2819: "54.637",
    2971: "56.231",
    3137: "57.617",
    3319: "59.268",
}
LOWER = 31 * 10**19
UPPER = 22 * 10**24


if not __debug__:
    sys.exit("Mathematical checks require assertions, so run Python without -O.")


def primes(limit):
    return [
        p for p in range(2, limit + 1) if all(p % t for t in range(2, isqrt(p) + 1))
    ]


@cache
def enclosure(n, operation):
    # Decimal ln and sqrt are correctly rounded at ROUND_HALF_EVEN. Move one ULP on both sides.
    with localcontext() as ctx:
        ctx.prec = 45
        v = Decimal(n).ln() if operation == "log" else Decimal(n).sqrt()
        return Fraction(v.next_minus()), Fraction(v.next_plus())


def weights(f, denominator, q):
    n = len(f)
    correlation = [sum(x * y for x, y in zip(f, f[j:])) for j in range(n)] + [0, 0]
    # The changed primes are >=701, so only the first power is in the support.
    assert Fraction(n, denominator) < enclosure(701**2, "log")[0]
    inert, split = [], []
    for p in q:
        ll, lu = enclosure(p, "log")
        rl, ru = enclosure(p, "sqrt")
        j = int(denominator * ll)
        assert j == int(denominator * lu)
        if j >= n:
            inert.append((0, 0))
            split.append((0, 0))
            continue
        slope = correlation[j + 1] - correlation[j]
        gs = [correlation[j] + slope * (denominator * v - j) for v in (ll, lu)]
        ws = [
            4 * logarithm * g / (root * correlation[0])
            for g in gs
            for logarithm in (ll, lu)
            for root in (rl, ru)
        ]
        wl, wu = min(ws), max(ws)
        # Enclose each signed gain on a common fixed grid so long sums stay small.
        scale = 10**12

        def enclose(lo, hi):
            return (lo * scale).__floor__(), (hi * scale).__ceil__()

        inert.append(enclose(max(0, -wu), max(0, -wl)))
        split.append(enclose(max(0, wl), max(0, wu)))
    return inert, split


def load_entries(file):
    assert sha256(file.read_bytes()).hexdigest() == ARCHIVE_SHA
    with ZipFile(file) as z:
        raw = z.read("small-quadratic-residues-grh/anc/cert_res_C1.json")
    assert sha256(raw).hexdigest() == DATA_SHA
    part = next(k for k in json.loads(raw)["parts"] if k["a"] == 1)
    return {e["X"]: e for e in part["chain"]}


def first_bounds(entries, qs):
    scale = 10**12
    profiles = {}
    for base, floor in BASES.items():
        e = entries[base]
        inert, split = weights(e["f"], e["den"], qs)
        lo = list(accumulate((v[0] for v in inert), initial=0))
        hi = list(accumulate((v[1] for v in inert), initial=0))
        k = qs.index(base) + 1
        old = int(Fraction(floor) * scale)
        levels = []
        for i in range(len(qs)):
            delta = lo[i] - lo[k] if i >= k else hi[i] - hi[k]
            levels.append(old + delta + split[i][0])
        profiles[base] = levels
    return [
        max(Fraction(profile[i], scale) for profile in profiles.values())
        for i in range(len(qs))
    ]


def run(file):
    # Independently establish the coarse endpoints used by the separate trace sieve.
    t = Fraction(1459, 25)
    term = total = Fraction(1)
    for k in range(1, 79):
        term *= t / k
        total += term
    assert total > UPPER and 4 * t**14 < UPPER and t * t < 3406
    assert 4 * 691**7 < LOWER < 4 * 701**7
    assert [q for q in primes(3405) if q >= 701][-1] == 3391
    qs = [q for q in primes(3319) if 4 * q**7 > LOWER]
    assert qs[0] == 701 and Fraction(BASES[3319]) > enclosure(UPPER, "log")[1]
    bd = first_bounds(load_entries(file), qs)
    surviving = [q for q, v in zip(qs, bd) if v <= enclosure(4 * q**7, "log")[1]]
    rejected = sorted(set(qs) - set(surviving))
    qmax = max(surviving)
    print("Number of possible least split primes tested:", len(qs))
    print("Smallest and largest surviving prime:", min(surviving), qmax)
    print("Number of surviving primes:", len(surviving))
    print("Remaining discriminant upper bound:", 4 * qmax**7)
    print("First rejected prime:", min(rejected))
    for q in qs:
        if q >= qmax - 40 and q <= qmax + 35:
            idx = qs.index(q)
            print(
                q,
                "log p >=",
                f"{float(bd[idx]):.7f}",
                "log(4q^7) =",
                f"{float(enclosure(4 * q**7, 'log')[1]):.7f}",
            )
    return qs, bd


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    run(parser.parse_args().archive)
