"""Replay the ASA Grimm panel and retain the exact matching certificates."""

import json
from functools import cache
from math import isqrt


LIMIT = 200_000


def factor_sieve(limit):
    smallest = list(range(limit + 1))
    for prime in range(2, isqrt(limit) + 1):
        if smallest[prime] == prime:
            for multiple in range(prime * prime, limit + 1, prime):
                if smallest[multiple] == multiple:
                    smallest[multiple] = prime
    return smallest


def prime_support(number, smallest):
    support = []
    while number > 1:
        prime = smallest[number]
        support.append(prime)
        while number % prime == 0:
            number //= prime
    return tuple(support)


def peel(support, reverse=False):
    """Assign a prime with exactly one remaining neighbour until none exists."""
    remaining = dict(support)
    assigned = {}
    while remaining:
        unique = {}
        shared = set()
        for site, primes in remaining.items():
            for prime in primes:
                if prime in unique:
                    shared.add(prime)
                unique[prime] = site
        eligible = unique.keys() - shared
        if not eligible:
            break
        prime = (max if reverse else min)(eligible)
        site = unique[prime]
        assigned[site] = prime
        del remaining[site]
    return remaining, assigned


def match(support):
    """Return a full assignment, or None if an augmenting path fails."""
    owner = {}

    def augment(site, visited):
        for prime in support[site]:
            if prime in visited:
                continue
            visited.add(prime)
            if prime not in owner or augment(owner[prime], visited):
                owner[prime] = site
                return True
        return False

    if all(augment(site, set()) for site in support):
        return {site: prime for prime, site in owner.items()}
    return None


@cache
def prime_by_trial(number):
    return number >= 2 and all(number % d for d in range(2, isqrt(number) + 1))


def certify(support, assigned):
    assert support.keys() == assigned.keys()
    assert len(set(assigned.values())) == len(assigned)
    for site, prime in assigned.items():
        assert prime in support[site]
        assert prime_by_trial(prime) and site % prime == 0


def main():
    smallest = factor_sieve(LIMIT)
    primes = [prime for prime in range(2, LIMIT + 1) if smallest[prime] == prime]
    result = {
        "endpoint_cap": LIMIT,
        "prime_segments_including_empty": len(primes) - 1,
        "nonempty_runs": 0,
        "runs_with_large_only_residue": 0,
        "runs_with_initial_private_only_residue": 0,
        "runs_with_different_peel_assignments": 0,
        "runs_with_iterative_residue": 0,
        "exact_residuals": [],
        "large_prime_test": "prime > interior diameter",
    }
    for left, right in zip(primes, primes[1:]):
        support = {site: prime_support(site, smallest) for site in range(left + 1, right)}
        if not support:
            continue
        result["nonempty_runs"] += 1
        diameter = right - left - 2
        if any(max(primes_here) <= diameter for primes_here in support.values()):
            result["runs_with_large_only_residue"] += 1
        incidence = {}
        for site, primes_here in support.items():
            for prime in primes_here:
                incidence.setdefault(prime, []).append(site)
        if len({sites[0] for sites in incidence.values() if len(sites) == 1}) < len(support):
            result["runs_with_initial_private_only_residue"] += 1

        residue, assigned = peel(support)
        reverse_residue, reverse_assigned = peel(support, reverse=True)
        assert residue == reverse_residue, (left, right)
        result["runs_with_different_peel_assignments"] += assigned != reverse_assigned
        completion = match(residue)
        assert completion is not None, (left, right, residue)
        certify(support, assigned | completion)
        certify(support, reverse_assigned | completion)
        if residue:
            assert match(support) is not None
            result["runs_with_iterative_residue"] += 1
            result["exact_residuals"].append({
                "prime_endpoints": [left, right],
                "remaining_support": residue,
                "remaining_matching": completion,
            })

    first_triple = {site: prime_support(site, smallest) for site in (8, 9, 10)}
    residue, assigned = peel(first_triple, reverse=True)
    assert residue == {} and list(assigned.items()) == [(10, 5), (9, 3), (8, 2)]
    assert primes[:5] == [2, 3, 5, 7, 11]
    assert [site for site, factors in first_triple.items() if 2 in factors] == [8, 10]
    original = {site: prime_support(site, smallest) for site in (14, 15, 16)}
    assert original == {14: (2, 7), 15: (3, 5), 16: (2,)}
    broken = original | {14: (2,)}
    broken_residue, _ = peel(broken)
    assert broken_residue == {14: (2,), 16: (2,)}
    assert match(broken_residue) is None
    result["controls"] = {
        "first_three_consecutive_composites": [8, 9, 10],
        "revealing_deletion_trace": list(assigned.items()),
        "artificial_14_16_residue_after_deleting_the_14_to_7_edge": broken_residue,
    }
    # Two shapes outside the semiprime hypothesis, within the square-root window.
    arithmetic = []
    for p_power, q_power, scale, p, q, separating_prime in (
        (127, 128, 1, 127, 2, 16139),
        (127, 128, 2, 127, 2, 32261),
        (81, 83, 1, 3, 83, 6563),
    ):
        sites = [scale * p_power**2, scale * p_power * q_power, scale * q_power**2]
        span = sites[-1] - sites[0]
        assert sites[0] >= 4096 and span**2 < 25 * sites[0]
        factor_union = {r for site in sites for r in prime_support(site, smallest)}
        assert factor_union == {p, q}
        assert sites[0] < separating_prime < sites[-1] and prime_by_trial(separating_prime)
        arithmetic.append({"sites": sites, "separating_prime": separating_prime})
    result["controls"]["higher_power_three_site_shapes"] = arithmetic

    assert result["nonempty_runs"] == 17_982
    assert result["runs_with_large_only_residue"] == 1_824
    assert result["runs_with_iterative_residue"] == 2
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so the certificate assertions execute.")
    main()
