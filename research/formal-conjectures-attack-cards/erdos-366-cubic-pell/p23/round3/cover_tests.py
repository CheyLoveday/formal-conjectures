"""Test the remaining positive squareclasses at split odd primes, using exact arithmetic."""

from itertools import product
from math import prod
from pathlib import Path
import json
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "round2"))
from rank_certificate import F, PowerBasis, fingerprint, norm


# The stored generators can have either sign in each embedding. We use their
# real signs to choose a unit, then independently prove that the resulting
# generator is totally positive by its characteristic polynomial.
from kernel_sieve import isolate, signature


def add(ring, a, b):
    return ring.reduce(x + y for x, y in zip(a, b))


def at(poly, x, modulus):
    value = 0
    for c in reversed(poly):
        value = (value * x + c) % modulus
    return value


def compose(ring, polynomial, element):
    answer = ring.reduce(())
    for c in reversed(polynomial):
        answer = add(ring, ring.mul(answer, element), ring.reduce([c]))
    return answer


def positive_norm(ring, element):
    # The coefficients of prod_j (Z + sigma_j(element)) are all positive
    # precisely when every real conjugate is positive. Recover them from
    # evaluations at 0,...,11 by integer interpolation in the Newton basis.
    from fractions import Fraction

    values = [norm(ring, add(ring, element, ring.reduce([i]))) for i in range(12)]
    coeff = [Fraction(0) for _ in range(12)]
    binomial = [Fraction(1)]
    for i in range(12):
        for j, c in enumerate(binomial):
            coeff[j] += values[0] * c
        values = [b - a for a, b in zip(values, values[1:])]
        n = [Fraction(0)] * (len(binomial) + 1)
        for j, c in enumerate(binomial):
            n[j] -= i * c / (i + 1)
            n[j + 1] += c / (i + 1)
        binomial = n
    assert coeff[-1] == 1 and all(c.denominator == 1 and c > 0 for c in coeff)
    return int(coeff[0])


def conjugates(q, poly, intervals):
    ring = PowerBasis(F)
    cosines = [ring.reduce([2]), ring.x]
    for _ in range(2, 22):
        high = ring.mul(ring.x, cosines[-1])
        cosines.append(ring.reduce(a - b for a, b in zip(high, cosines[-2])))
    units = {}
    for i, a in enumerate(range(21, 0, -2)):
        units[i] = signature(cosines[a], intervals)
    masks = {0: 0}
    for i, signs in units.items():
        masks.update({old ^ signs: mask | (1 << i) for old, mask in masks.items()})
    assert len(masks) == 2048
    sign_mask = masks[signature(poly, intervals)]
    generator = ring.reduce(poly)
    for i, a in enumerate(range(21, 0, -2)):
        if sign_mask >> i & 1:
            generator = ring.mul(generator, cosines[a])
    assert positive_norm(ring, generator) == q
    # Frobenius at two sends alpha to 2-alpha² in the real field.
    replacement = ring.reduce([2, 0, -1])
    orbit = [generator]
    for _ in range(10):
        orbit.append(compose(ring, orbit[-1], replacement))
    assert compose(ring, orbit[-1], replacement) == generator and len(set(orbit)) == 11
    return orbit


def survivors_at(prime, orbits, orientations, ramified=False):
    roots = [r for r in range(prime) if at(F, r, prime) == 0]
    assert len(roots) == 11
    squares = {k * k % prime for k in range(1, prime)}
    patterns = set()
    for x in range(prime):
        bits = sum(
            1 << j
            for j, r in enumerate(roots)
            if x != r and (x - r) % prime not in squares
        )
        patterns.add(bits)
        if x in roots:
            patterns.add(bits | (1 << roots.index(x)))
    accepted = []
    for orient in orientations:
        bits = 0
        for j, root in enumerate(roots):
            delta = (2 + root) if ramified else 1
            for orbit, index in zip(orbits, orient):
                delta = delta * at(orbit[index], root, prime) % prime
            assert delta % prime
            if delta % prime not in squares:
                bits |= 1 << j
        if bits in patterns:
            accepted.append(orient)
    return accepted


def remaining_rows(obj):
    if isinstance(obj, dict):
        if "D" in obj and "primes" in obj:
            yield obj
        else:
            for value in obj.values():
                yield from remaining_rows(value)
    elif isinstance(obj, list):
        for item in obj:
            yield from remaining_rows(item)


def compute():
    here = Path(__file__).resolve().parent
    report = json.loads((here / "kernel-sieve.json").read_text())
    table = {}
    for line in (here / "kernel-generators.tsv").read_text().splitlines():
        q, coefficients = line.split("\t")
        table[int(q)] = tuple(map(int, coefficients.split()))
    intervals = isolate()
    ring4 = PowerBasis(F, 4)
    assert fingerprint(ring4, [2, 1]) == 1 and fingerprint(ring4, [2, -1]) == 0
    rows = []
    for row in sorted(remaining_rows(report), key=lambda item: item["D"]):
        kernel, factors = row["D"], row["primes"]
        assert prod(factors) == kernel and kernel % 552 in (1, 505, 551)
        ramified = kernel % 552 == 551
        orbits = [conjugates(q, table[q], intervals) for q in factors]
        classes = [[fingerprint(ring4, g) for g in orbit] for orbit in orbits]
        allowed = []
        for indices in product(range(11), repeat=len(factors)):
            total = int(ramified)
            for choices, j in zip(classes, indices):
                total ^= choices[j]
            if total == 0:
                allowed.append(indices)
        assert allowed
        start = len(allowed)
        filters = []
        for prime in (
            47,
            137,
            139,
            229,
            277,
            367,
            461,
            599,
            643,
            691,
            827,
            829,
            919,
            967,
        ):
            if prime in factors:
                continue
            allowed = survivors_at(prime, orbits, allowed, ramified)
            filters.append({"prime": prime, "surviving_orientations": allowed})
            if not allowed:
                break
        assert not allowed, (kernel, allowed)
        rows.append(
            {
                "kernel": kernel,
                "primes": factors,
                "ramified_at_23": ramified,
                "dyadic_orientations": start,
                "split_prime_checks": filters,
            }
        )
    assert len(rows) == 11 and len({r["kernel"] for r in rows}) == 11
    ring = PowerBasis(F)
    for x in (6, 646):
        elem = ring.reduce([x, -1])
        for prime in (47, 137, 139):
            assert survivors_at(prime, [[elem]], [(0,)]) == [(0,)]
    return {"remaining_kernels": rows, "known_integral_controls_X": [6, 646]}


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(compute(), indent=2))
