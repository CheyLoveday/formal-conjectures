"""Exact positive-pair and one-tag square-lift checks for Erdős #943."""
from collections import Counter, defaultdict
from functools import cache
from math import gcd, isqrt
import json


LIMIT = 12_000


def factor_sieve(limit):
    least = list(range(limit + 1))
    for p in range(2, isqrt(limit) + 1):
        if least[p] == p:
            for multiple in range(p * p, limit + 1, p):
                if least[multiple] == multiple:
                    least[multiple] = p
    return least


def exponents(n, least):
    factors = Counter()
    while n > 1:
        p = least[n]
        factors[p] += 1
        n //= p
    return factors


def normal_form(factors):
    tag = kernel = multiplier = 1
    for p, e in factors.items():
        if e == 1:
            tag *= p
        else:
            cubic = e % 2
            kernel *= p**cubic
            multiplier *= p ** ((e - 3 * cubic) // 2)
    return tag, kernel, multiplier


def squarefree_divisors(primes):
    choices = [1]
    for p in primes:
        choices += [p * d for d in choices]
    return choices


def direct_pairs(factors, forms):
    powerful = [x for x in range(1, LIMIT + 1) if 1 not in factors[x].values()]
    powerful_set = set(powerful)
    tagged_left = set()
    rows = 0
    for a in powerful:
        for b in powerful:
            if a + b > LIMIT:
                break
            d = gcd(a, b)
            x, y = a // d, b // d
            tx, rx, ux = forms[x]
            ty, ry, uy = forms[y]
            assert d in powerful_set and gcd(x, y) == 1
            assert d % (tx * ty) == 0 and gcd(tx * ty, x + y) == 1
            assert gcd(tx, rx * ux) == gcd(ty, ry * uy) == 1
            assert (d * tx * rx**3 * ux**2, d * ty * ry**3 * uy**2) == (a, b)
            rows += 1
            if tx > 1 and ty == 1:
                tagged_left.add((a, b))
    return powerful, rows, tagged_left


@cache
def convergents(numerator, denominator):
    partials = []
    while denominator:
        quotient, remainder = divmod(numerator, denominator)
        partials.append(quotient)
        numerator, denominator = denominator, remainder
    expansions = [partials]
    if len(partials) > 1 and partials[-1] > 1:
        expansions.append(partials[:-1] + [partials[-1] - 1, 1])
    result = set()
    for expansion in expansions:
        p0, p1, q0, q1 = 0, 1, 1, 0
        for a in expansion:
            p0, p1, q0, q1 = p1, a * p1 + p0, q1, a * q1 + q0
            result.add((p1, q1))
    return tuple(sorted(result))


def lifts_from_unit_root(h, A, B, tag, rho):
    lifts = set()
    for k, v in convergents(rho, h):
        u = rho * v - h * k
        if u <= 0 or gcd(tag, u) != 1 or gcd(A * u, B * v) != 1:
            continue
        if A * u * u + B * v * v == h:
            lifts.add((u, v))
    assert len(lifts) <= 1
    return lifts


def lifts_from_cube_congruence(h, A, B, tag):
    lifts = set()
    congruent = admissible = 0
    for u in range(1, isqrt((h - B) // A) + 1):
        square, rest = divmod(h - A * u * u, B)
        if rest:
            continue
        congruent += 1
        if gcd(tag, u) != 1 or gcd(A * u, B * square) != 1:
            continue
        admissible += 1
        v = isqrt(square)
        if v * v == square:
            lifts.add((u, v))
    return lifts, congruent, admissible


def replay_one_side(powerful, factors):
    squarefree = [r for r in range(1, LIMIT + 1)
                  if all(e == 1 for e in factors[r].values())]
    cubes = [r**3 for r in squarefree if r**3 <= LIMIT // 4]
    denominators = [(d, squarefree_divisors(factors[d])[1:])
                    for d in powerful if 4 <= d <= LIMIT // 2]
    found = set()
    statistics = defaultdict(Counter)
    for h in range(3, LIMIT // 4 + 1):
        units_by_square = defaultdict(list)
        for rho in range(1, h):
            if gcd(rho, h) == 1:
                units_by_square[rho**2 % h].append(rho)
        for d, tags in denominators:
            if d * h > LIMIT:
                break
            for tag in tags:
                if tag >= h or gcd(tag, h) != 1:
                    continue
                kind = "prime_tag" if len(factors[tag]) == 1 else "multiple_tag_primes"
                for r_cubed in cubes:
                    A = tag * r_cubed
                    if A >= h:
                        break
                    if gcd(tag, r_cubed) != 1 or gcd(A, h) != 1:
                        continue
                    for B in cubes:
                        if A + B > h:
                            break
                        if gcd(A, B) != 1 or gcd(B, h) != 1:
                            continue
                        category = "modulus_one" if B == 1 else "nontrivial_cube_modulus"
                        totals = statistics[f"{kind}/{category}"]
                        totals["coefficient_branches"] += 1
                        roots = units_by_square[-B * pow(A, -1, h) % h]
                        unit_lifts = set()
                        for rho in roots:
                            unit_lifts.update(lifts_from_unit_root(h, A, B, tag, rho))
                        assert len(unit_lifts) <= len(roots) // 2
                        exact, congruent, admissible = lifts_from_cube_congruence(h, A, B, tag)
                        assert exact == unit_lifts, (d, h, tag, A, B)
                        totals["unit_roots_mod_h"] += len(roots)
                        totals["cube_congruent_integers"] += congruent
                        totals["admissible_before_square"] += admissible
                        totals["exact_square_lifts"] += len(exact)
                        for u, v in exact:
                            pair = d * A * u * u, d * B * v * v
                            assert pair not in found
                            found.add(pair)
        convergents.cache_clear()
    return found, dict(statistics)


def main():
    least = factor_sieve(LIMIT)
    factors = [Counter()] + [exponents(n, least) for n in range(1, LIMIT + 1)]
    forms = [normal_form(factor) for factor in factors]

    powerful, rows, expected = direct_pairs(factors, forms)
    assert forms[2] == (2, 1, 1) and forms[3] == (3, 1, 1)
    assert gcd(72, 108) == 36 and (36 * 2, 36 * 3) == (72, 108)
    assert 2 % (forms[2][0] * forms[1][0]) == 0
    assert 4 in powerful and 2 not in powerful  # Removing the powerful-gcd guard would accept (4, 2).
    assert lifts_from_cube_congruence(83, 3, 8, 3) == ({(5, 1)}, 3, 2)
    assert lifts_from_unit_root(3, 2, 1, 2, 1) == {(1, 1)}
    assert lifts_from_unit_root(3, 2, 1, 2, 2) == set()

    found, statistics = replay_one_side(powerful, factors)
    assert found == expected
    prime_rows = sum(report["exact_square_lifts"] for lane, report in statistics.items()
                     if lane.startswith("prime_tag/"))
    print(json.dumps({
        "max_sum_inclusive": LIMIT,
        "positive_ordered_rows_reconstructed": rows,
        "one_tag_side_left_rows": len(found),
        "one_tag_side_both_orientations": 2 * len(found),
        "single_prime_tag_left_rows": prime_rows,
        "single_prime_tag_both_orientations": 2 * prime_rows,
        "lane_counts": statistics,
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so the checks execute.")
    main()
