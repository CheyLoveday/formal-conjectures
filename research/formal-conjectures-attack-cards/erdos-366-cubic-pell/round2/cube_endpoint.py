"""Exhaust cube-endpoint candidates with restricted cyclotomic phase primes.

In Z[w], w^2+w+1=0. An element (r,c) means r+c*w.
Every nonzero non-3 phase prime of m*m-m+1 is a split prime.
The other factor of the neighbor of the cube has unrestricted factorization.
"""

import argparse
import ast
import hashlib
import itertools
import json
import math
import re
import subprocess


SPLIT_GENERATORS = {7: (3, 1), 13: (4, 1), 19: (5, 2), 31: (6, 1)}
UNITS_MODULO_CUBES = ((1, 0), (0, 1), (-1, -1))


def multiply(x, y):
    r, c = x
    s, d = y
    return r * s - c * d, c * s + r * d - c * d


def norm(z):
    r, c = z
    return r*r - r*c + c*c


def phase_coefficients(primes):
    choices = []
    for p in primes:
        generator = SPLIT_GENERATORS[p]
        r, c = generator
        conjugate = (r - c, -c)
        assert norm(generator) == norm(conjugate) == p
        choices.append(((1, 0), generator, conjugate,
                        multiply(generator, generator), multiply(conjugate, conjugate)))
    for allocation in itertools.product(*choices):
        base = (1, 0)
        for factor in allocation:
            base = multiply(base, factor)
        for ramified in ((1, 0), (1, -1)):
            for unit in UNITS_MODULO_CUBES:
                yield multiply(multiply(base, ramified), unit)


def run_gp(commands):
    gp = subprocess.run(
        ["gp", "-q", "-f", "--default", "nbthreads=1"], input="\n".join(commands) + "\n",
        capture_output=True, text=True, check=True,
    )
    if re.search(r"\*\*\*(?!.*Warning)", gp.stderr):
        raise RuntimeError(gp.stderr)
    return gp.stdout.splitlines()


def coefficient_returns(coefficients):
    rows = {}
    commands = ["default(parisizemax,1600000000)"]
    for r, c in coefficients:
        if math.gcd(c, 3*r) != 1:
            # This gcd is precisely the content of the binary cubic.
            rows[r, c] = []
        elif c == 0:
            raise ArithmeticError("A zero leading coefficient always has content divisible by 3")
        elif (r, c) == (1, 2):
            # (x+y)(2x-y)(x-2y)=1 requires x+y, 2x-y in {1,-1}.
            roots = []
            for first, second in itertools.product((-1, 1), repeat=2):
                if (first + second) % 3:
                    continue
                x = (first + second) // 3
                y = first - x
                if first * second * (x - 2*y) == 1:
                    roots.append((x, y))
            rows[r, c] = roots
        else:
            poly = f"({c})*x^3+({3*(r-c)})*x^2+({-3*r})*x+({c})"
            commands.append(f'print("{r} {c} ",thue(thueinit({poly},1),1))')
    for line in run_gp(commands):
        r, c, raw = line.split(" ", 2)
        key = int(r), int(c)
        assert key not in rows
        rows[key] = sorted(tuple(pair) for pair in ast.literal_eval(raw))
        assert len(set(rows[key])) == len(rows[key])
    assert rows.keys() == set(coefficients)
    return rows, len(commands) - 1


def positive_indices(rows):
    indices = set()
    for coefficient, roots in rows.items():
        for x, y in roots:
            root = x, y
            z = multiply(coefficient, multiply(multiply(root, root), root))
            assert z[1] == 1
            m = max(z[0], 1-z[0])
            assert m*m-m+1 == norm(coefficient) * norm(root)**3
            indices.add(m)
    return sorted(indices)


def deficient_primes(endpoints):
    # PARI returns a prime and its exact depth, or [0,0] when every depth passes.
    commands = []
    for n, depth in endpoints:
        commands.append(
            f'{{my(f=factor({n}),w=[0,0]);'
            f'for(i=1,matsize(f)[1],if(!isprime(f[i,1]),error("primality")));'
            f'for(i=1,matsize(f)[1],if(f[i,2]<{depth},w=[f[i,1],f[i,2]];break));'
            f'print("{n} {depth} ",w)}}'
        )
    deficient = {}
    for line in run_gp(commands):
        raw_n, raw_depth, raw_witness = line.split(" ", 2)
        n, depth = int(raw_n), int(raw_depth)
        p, e = ast.literal_eval(raw_witness)
        if p:
            assert 0 < e < depth and n % p**e == 0 and n % p**(e+1) != 0
        else:
            assert e == 0
        deficient[n, depth] = [p, e]
    assert deficient.keys() == set(endpoints)
    return deficient


def source_panel(primes, indices):
    def admitted(m):
        v = m*m-m+1
        for p in (3, *primes):
            while v % p == 0:
                v //= p
        # An exact integer cube root suffices for this small independent control.
        lo, hi = 0, v+1
        while hi-lo > 1:
            mid = (lo+hi)//2
            if mid**3 <= v:
                lo = mid
            else:
                hi = mid
        return lo**3 == v
    reference = [m for m in range(1, 10001) if admitted(m)]
    assert reference == [m for m in indices if m <= 10000]
    return len(reference)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-split-prime", type=int, choices=SPLIT_GENERATORS, default=31)
    args = parser.parse_args()
    primes = tuple(p for p in SPLIT_GENERATORS if p <= args.max_split_prime)
    coefficients = list(phase_coefficients(primes))
    assert len(set(coefficients)) == len(coefficients) == 6 * 5**len(primes)
    rows, nsolves = coefficient_returns(coefficients)
    indices = positive_indices(rows)
    assert 1 in indices and 2 in indices and 19 in indices
    checked_small = source_panel(primes, indices)
    endpoints = {(m**3+1, 3) for m in indices}
    endpoints.update(((m-1)**3-1, 2) for m in indices if m >= 3)
    deficient = deficient_primes(sorted(endpoints))
    verdicts = []
    for m in indices:
        n = m**3
        verdicts.append([n, n+1, "left_cube", *deficient[n+1, 3]])
        if m >= 3:
            n = (m-1)**3-1
            verdicts.append([n, n+1, "right_cube", *deficient[n, 2]])
    ledger = [[*a, rows[a]] for a in sorted(rows)]
    encoded = json.dumps(ledger, separators=(",", ":")).encode("ascii")
    print(json.dumps({
        "split_phase_primes": primes, "orientations_and_units": len(coefficients),
        "thue_equations": nsolves, "integer_roots": sum(map(len, rows.values())),
        "distinct_positive_indices": len(indices), "largest_index": max(indices),
        "checked_indices_through_10000": checked_small, "endpoint_pairs": len(verdicts),
        "positive_witnesses": [v for v in verdicts if v[-2] == 0],
        "endpoint_verdicts": verdicts,
        "sorted_thue_return_sha256": hashlib.sha256(encoded).hexdigest(),
    }, indent=2))


if __name__ == "__main__":
    main()
