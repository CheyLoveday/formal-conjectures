"""Cross-check the simultaneous sieve by following viable orientations prime by prime."""

from collections import Counter
from fractions import Fraction
from itertools import chain
from json import dumps, loads
from pathlib import Path

N = 11
SIZE = 1 << N
ALL = SIZE - 1
F = [1, -6, -15, 35, 35, -56, -28, 36, 9, -10, -1, 1]


def evaluate(coefficients, x, q):
    value = 0
    for a in reversed(coefficients):
        value = (value * x + a) % q
    return value


def rotate(mask, i):
    return ((mask << i) | (mask >> (N - i))) & ALL


def patterns(q):
    r = next(x for x in range(q) if evaluate(F, x, q) == 0)
    roots = []
    # Use sigma_5 in place of the primary checker's sigma_3.
    while r not in roots:
        roots.append(r)
        r = (r**5 - 5 * r**3 + 5 * r) % q
    assert len(roots) == N and all(evaluate(F, x, q) == 0 for x in roots)
    bits = {d: int(pow(d, (q - 1) // 2, q) == q - 1) for d in range(1, q)}

    def masks(x):
        v = sum(bits[(x - r) % q] << j for j, r in enumerate(roots) if (x - r) % q)
        zeros = [j for j, r in enumerate(roots) if (x - r) % q == 0]
        return (v, v | (1 << zeros[0])) if zeros else (v,)

    admissible = set(chain.from_iterable(masks(x) for x in range(q)))
    orientations = []
    for label in range(SIZE):
        orientations.append(
            sum(1 << i for i in range(N) if rotate(label, i) in admissible)
        )
    (passing_prime_label,) = masks(646)
    assert orientations[passing_prime_label] & 1
    return Counter(orientations), len(admissible)


def compute():
    previous = loads(Path(__file__).with_name("ray-classes.json").read_text())
    canonical = [min(rotate(m, j) for j in range(N)) for m in range(SIZE)]
    live = Counter({ALL: 1})
    denominator = 1024
    for i, (q, expected_size) in enumerate(
        previous["auxiliary_sign_mask_counts"].items(), 1
    ):
        orientation_counts, size = patterns(int(q))
        assert size == expected_size
        counts = Counter()
        for prior, weight in live.items():
            for mask, ways in orientation_counts.items():
                join = prior & mask
                if join:
                    counts[canonical[join]] += weight * ways
        # All orientations within each cyclic orbit have the same multiplicity.
        live = counts
        denominator *= SIZE
        if i == 3:
            assert Fraction(sum(live.values()), denominator) == Fraction(
                previous["dyadic_and_first_three"]
            )
    computed = Fraction(sum(live.values()), denominator)
    assert computed == Fraction(previous["dyadic_and_all"])
    return {
        "method": "intersection of feasible orientations with cyclically symmetric multiplicities",
        "alternative_galois_generator": "alpha -> alpha^5 - 5 alpha^3 + 5 alpha",
        "primes": i,
        "same_orientation_explicit_prime": "verified for every auxiliary",
        "dyadic_and_all": str(computed),
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with ordinary Python assertions")
    print(dumps(compute(), indent=2))
