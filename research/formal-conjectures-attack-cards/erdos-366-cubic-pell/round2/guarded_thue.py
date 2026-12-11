"""Exhaust all cube-free phase allocations on 2, 3, 5, 7, 11, 13.

Run with Python 3 and PARI/GP on PATH. The only nonstandard dependency is gp.
The JSON contains a hash of the complete sorted list of finite Thue returns.
"""

import ast
import hashlib
import itertools
import json
import math
import re
import subprocess
from collections import Counter


PRIMES = (2, 3, 5, 7, 11, 13)


def local_obstructions(a, b, primes):
    places = set()
    # Both rings have precisely 0, 1, -1 as their cubes.
    for modulus, place in ((9, 3), (7, 7)):
        if all((b * v - a * u - 1) % modulus for u, v in itertools.product((0, 1, -1), repeat=2)):
            places.add(place)
    for p in primes:
        if p % 3 != 1:
            continue
        opposite = b if a % p == 0 else a if b % p == 0 else 1
        if pow(opposite, (p - 1) // 3, p) != 1:
            places.add(p)
    return sorted(places)


def phase_families():
    # Each pair stores the absorbed left/right exponents for a single prime.
    owner_depths = ((0, 0), (4, 0), (2, 0), (0, 4), (0, 5))
    for allocation in itertools.product(owner_depths, repeat=len(PRIMES)):
        left = math.prod(p ** exponents[0] for p, exponents in zip(PRIMES, allocation))
        right = math.prod(p ** exponents[1] for p, exponents in zip(PRIMES, allocation))
        yield left, right


def solve_thue(equations):
    gp_input = ["default(parisizemax,1600000000)"]
    for a, b in equations:
        gp_input.append(f'print({a}," ",{b}," ",thue(thueinit({b}*x^3-{a},1),1))')
    gp = subprocess.run(
        ["gp", "-q", "-f", "--default", "nbthreads=1"], input="\n".join(gp_input) + "\n",
        capture_output=True, text=True, check=True,
    )
    if re.search(r"\*\*\*(?!.*Warning)", gp.stderr):
        raise RuntimeError(gp.stderr)
    rows = {}
    for line in gp.stdout.splitlines():
        a, b, solution_text = line.split(" ", 2)
        key = int(a), int(b)
        assert key not in rows
        solutions = []
        for v, u in ast.literal_eval(solution_text):
            assert key[1] * v**3 - key[0] * u**3 == 1
            solutions.append((u, v))
        assert len(set(solutions)) == len(solutions)
        rows[key] = sorted(solutions)
    assert rows.keys() == set(equations)
    return rows


def verify_controls():
    for a, b, support, expected in (
        (17**2, 2**4, (2, 17), [7]),
        (3**2, 2**5, (2, 3), [3]),
        (13**2, 17**4, (13, 17), [13]),
        (13**2, 1, (13,), []),
    ):
        assert local_obstructions(a, b, support) == expected
    # The same solver must recover a positive non-full solution in the
    # unabsorbed equation. It is excluded by the right-hand fullness guard.
    assert (1, 1) in solve_thue([(4, 5)])[(4, 5)]


def main():
    verify_controls()
    families = list(phase_families())
    assert len(families) == len(set(families)) == 5**len(PRIMES)
    obstructions = Counter()
    equations = []
    for a, b in families:
        places = local_obstructions(a, b, PRIMES)
        if places:
            obstructions[",".join(map(str, places))] += 1
        elif (a, b) != (1, 1):
            equations.append((a, b))
    # With (A,B)=(1,1), two positive consecutive cubes are impossible.
    rows = solve_thue(sorted(equations))
    ledger = [[a, b, rows[a, b]] for a, b in sorted(rows)]
    encoded = json.dumps(ledger, separators=(",", ":")).encode("ascii")
    flat = sorted((a, b, u, v) for a, b in rows for u, v in rows[a, b])
    flat_bytes = json.dumps(flat, separators=(",", ":")).encode("ascii")
    positives = [
        [a, b, u, v, a * u**3, b * v**3] for a, b in rows
        for u, v in rows[a, b] if min(u, v) > 0
    ]
    assert sum(obstructions.values()) + 1 + len(ledger) == len(families)
    print(json.dumps({
        "primes": PRIMES,
        "tested_allocations": len(families),
        "locally_excluded_by_places": dict(sorted(obstructions.items())),
        "elementary_consecutive_cubes": 1,
        "certified_thue_equations": len(ledger),
        "integer_solutions": sum(map(len, rows.values())),
        "positive_solutions": positives,
        "complete_sorted_rows_sha256": hashlib.sha256(encoded).hexdigest(),
        "sorted_guarded_integer_rows_sha256": hashlib.sha256(flat_bytes).hexdigest(),
        "gp_version": subprocess.check_output(["gp", "--version-short"], text=True).strip(),
    }, indent=2))


if __name__ == "__main__":
    main()
