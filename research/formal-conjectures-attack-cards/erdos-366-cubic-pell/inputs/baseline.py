from ast import literal_eval
from collections import Counter
from itertools import product
from math import gcd, prod
import json
import re
import subprocess

PRIMES = (2, 3, 5, 7, 11)
MODULI = (9, 7, 13, 19, 31, 37, 43, 61, 128, 243, 343)
CUBES = {modulus: {j**3 % modulus for j in range(modulus)} for modulus in MODULI}


def thue(families, monic):
    commands = ["default(parisizemax,1600000000)"]
    for a, b in sorted(families):
        polynomial = f"x^3-({a}*{b}^2)" if monic else f"{b}*x^3-{a}"
        constant = b**2 if monic else 1
        commands.append(f'print("RESULT {a} {b} ",thue(thueinit({polynomial},1),{constant}))')
    run = subprocess.run(
        ["gp", "-f", "-q"], input="\n".join(commands) + "\n", text=True,
        capture_output=True, check=True,
    )
    assert not re.search(r"\*\*\*(?!.*Warning)", run.stderr), run.stderr
    results = {}
    for line in run.stdout.splitlines():
        row_type, coefficient_a, coefficient_b, solutions = line.split(" ", 3)
        assert row_type == "RESULT"
        key = (int(coefficient_a), int(coefficient_b))
        assert key not in results and key in families
        results[key] = literal_eval(solutions)
    assert results.keys() == families.keys()
    return results


def pair_phases():
    """Generate exactly one owner and residue state per prime."""
    for state in product(range(5), repeat=len(PRIMES)):
        a = prod(p**r for p, r in zip(PRIMES, state) if r in (1, 2))
        b = prod(p**(r-2) for p, r in zip(PRIMES, state) if r in (3, 4))
        d = prod(p for p, r in zip(PRIMES, state) if r == 1)
        radical = prod(p for p, r in zip(PRIMES, state) if r in (3, 4))
        yield a, b, d, radical


def guarded_solve():
    """Put the powers forced by fullness directly into the coefficients."""
    phases = list(pair_phases())
    families = {}
    for a, b, d, radical in phases:
        A, B = a * d**3, b * radical**3
        if all(
            {A * x % m for x in CUBES[m]} & {(B * y - 1) % m for y in CUBES[m]}
            for m in MODULI
        ):
            families[A, B] = (a, b, d, radical)
    assert len(phases) == len({(a, b) for a, b, _, _ in phases}) == 5**len(PRIMES)
    assert families.pop((1, 1)) == (1, 1, 1, 1)  # Consecutive positive cubes are impossible.
    rows = []
    for (A, B), solutions in thue(families, monic=False).items():
        for v, u in solutions:
            assert B * v**3 - A * u**3 == 1
            rows.append((A, B, u, v))
    assert len(rows) == len(set(rows))
    return phases, families, rows


def independent_solve():
    """Enumerate coprime cubefree divisors independently and check guards afterward."""
    cube_free_divisors = sorted(prod(p**r for p, r in zip(PRIMES, exponents))
                                for exponents in product(range(3), repeat=len(PRIMES)))
    phases = {}
    for a in cube_free_divisors:
        for b in cube_free_divisors:
            if gcd(a, b) != 1:
                continue
            d = prod(p for p in PRIMES if a % p == 0 and a % p**2 != 0)
            radical = prod(p for p in PRIMES if b % p == 0)
            phases[a, b] = d, radical
    impossible = phases.pop((1, 1))
    assert impossible == (1, 1)
    rows = []
    for (a, b), solutions in thue(phases, monic=True).items():
        d, radical = phases[a, b]
        for bv, u in solutions:
            assert bv**3 - a * b**2 * u**3 == b**2
            if bv % b == 0:
                v = bv // b
                assert b * v**3 - a * u**3 == 1
                rows.append((a, b, u, v, u % d == 0 and v % radical == 0))
    assert len(rows) == len(set(rows))
    return phases, rows


phases, families, guarded_rows = guarded_solve()
direct_phases, direct_rows = independent_solve()
assert direct_phases == {(a, b): (d, r) for a, b, d, r in phases if (a, b) != (1, 1)}
direct_guarded_rows = set()
for a, b, u, v, guard in direct_rows:
    if guard:
        d, r = direct_phases[a, b]
        direct_guarded_rows.add((a*d**3, b*r**3, u//d, v//r))
assert set(guarded_rows) == direct_guarded_rows
guarded_positive = [row for row in guarded_rows if min(row[-2:]) > 0]
assert not guarded_positive
controls = [row for row in direct_rows if min(row[2:4]) > 0]
assert (4, 5, 1, 1, False) in controls
assert len(controls) == len([row for row in controls if not row[-1]])

print(json.dumps({
    "primes": PRIMES, "phase_count": len(phases), "moduli": MODULI,
    "guard_absorbed_families_including_elementary": len(families) + 1,
    "guard_absorbed_equation_rows": len(guarded_rows), "guarded_positive": guarded_positive,
    "direct_unfiltered_monic_families": len(direct_phases),
    "direct_equation_rows": len(direct_rows), "direct_positive_controls": controls,
    "independent_replay_equal": True,
}, indent=2))
