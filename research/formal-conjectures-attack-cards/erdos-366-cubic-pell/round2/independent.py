"""Exhaust the unfiltered coprime, cube-free coefficient pairs through 13.

Group rows by the pure cubic field. For a*b^2 = d*c^3, solve
X^3-d*Y^3=b^2 and recover v=X/b and u=Y/c before testing fullness.
Requires Python 3 and PARI/GP on PATH. No height or modular filter is used.
"""
from ast import literal_eval
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from itertools import product
from math import gcd, prod
import json
import re
import subprocess


PRIMES = (2, 3, 5, 7, 11, 13)


def coefficients():
    divisors = [prod(p**e for p, e in zip(PRIMES, row))
                for row in product(range(3), repeat=len(PRIMES))]
    fields = defaultdict(list)
    for a in divisors:
        for b in divisors:
            if (a, b) == (1, 1) or gcd(a, b) != 1:
                continue
            raw = a * b**2
            c = 1
            for p in PRIMES:
                if raw % p**3 == 0:
                    c *= p
            d = raw // c**3
            if d == 1 or raw != c**3 * d or any(d % p**3 == 0 for p in PRIMES):
                raise ValueError("Invalid nontrivial cubic field")
            fields[d].append((a, b, c))
    return fields


def solve(batch):
    commands = ["default(parisizemax,1600000000)"]
    expected = {}
    for d, cases in batch:
        commands.append(f"field=thueinit(x^3-{d},1);")
        for a, b, c in cases:
            expected[a, b] = d, c
            commands.append(f'print({a}," ",{b}," ",thue(field,{b**2}))')
    proc = subprocess.run(["gp", "--default", "nbthreads=1", "-q", "-f"], input="\n".join(commands)+"\n",
                          text=True, capture_output=True, check=True)
    if re.search(r"\*\*\*(?!.*Warning)", proc.stderr):
        raise RuntimeError(proc.stderr)
    results = {}
    for line in proc.stdout.splitlines():
        first, second, points = line.split(" ", 2)
        key = a, b = int(first), int(second)
        if key in results:
            raise ValueError("Duplicate field equation")
        d, c = expected[key]
        lifts = []
        for x, y in literal_eval(points):
            if x**3 - d*y**3 != b**2:
                raise ValueError("Wrong monic solution")
            if x % b == 0 and y % c == 0:
                u, v = y // c, x // b
                if b*v**3 - a*u**3 != 1:
                    raise ValueError("Wrong inverse")
                lifts.append((u, v))
        if len(set(lifts)) != len(lifts):
            raise ValueError("Repeated lift")
        results[key] = sorted(lifts)
    if results.keys() != expected.keys():
        raise ValueError("Incomplete family list")
    return results


def main():
    fields = coefficients()
    if len(fields) != 3**len(PRIMES)-1:
        raise ValueError("Incomplete field inventory")
    items = sorted(fields.items())
    results = {}
    with ThreadPoolExecutor(max_workers=3) as pool:
        for rows in pool.map(solve, (items[i::3] for i in range(3))):
            if results.keys() & rows.keys():
                raise ValueError("Overlapping batches")
            results.update(rows)
    if len(results) != 5**len(PRIMES)-1:
        raise ValueError("Incomplete coefficient inventory")
    before = []
    guarded = []
    for (a, b), lifts in results.items():
        d1 = prod(p for p in PRIMES if a % p == 0 and a % p**2 != 0)
        radical = prod(p for p in PRIMES if b % p == 0)
        for u, v in lifts:
            if min(u, v) > 0:
                before.append((a, b, u, v))
            if u % d1 == v % radical == 0:
                guarded.append((a*d1**3, b*radical**3, u//d1, v//radical))
    if (4, 5, 1, 1) not in before:
        raise ValueError("Failed to recover the adverse example (4,5)")
    rows = sorted(guarded)
    print(json.dumps({
        "primes": PRIMES,
        "nontrivial_fields": len(fields),
        "unfiltered_thue_solves": len(results),
        "unfiltered_integer_lifts": sum(map(len, results.values())),
        "positive_before_fullness": sorted(before),
        "guarded_rows": len(rows),
        "guarded_rows_sha256": sha256(json.dumps(rows, separators=(",", ":")).encode()).hexdigest(),
        "guarded_positive": [row for row in rows if min(row[-2:]) > 0],
        "gp_version": subprocess.check_output(["gp", "--version-short"], text=True).strip(),
    }, indent=2))


if __name__ == "__main__":
    main()
