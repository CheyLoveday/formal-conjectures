"""Reproduce the finite checks for the A399995 and Erdős #936 research round."""

import argparse
import gzip
import json
from array import array
from collections import Counter
from hashlib import sha256
from itertools import combinations
from math import isqrt, prod
from pathlib import Path


TABLE_DIGEST = "ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b"
TABLE_ROWS = 1_000_000
PAIR_WINDOW = 64
TARGET_START = 512
TUNING_END = 4000
PRIME_CAP = 100_000
MERSENNE_127 = 2**127 - 1


def reconstruct_seed():
    terms = [0]
    counts_by_sum = Counter()
    while len(terms) < 513:
        next_term = counts_by_sum[terms[-1]]
        for value in terms:
            counts_by_sum[value + next_term] += 1
        terms.append(next_term)
    assert all(term not in (5, 9) for term in terms)
    # Literal pairs of positions give a separate check of the induction base.
    seed_counts = Counter(left + right for left, right in combinations(terms[:512], 2))
    minimum = min((seed_counts[s], s) for s in range(10, 512))
    assert minimum == (8, 11) and terms[-1] == 391
    return terms, {"prefix": 512, "minimum_pair_count": minimum[0],
                   "first_minimizer": minimum[1], "next_term": terms[-1]}


def window_counts(first_visit, target, pair_window):
    deadline = 4 * target // 5
    lowest = (target + 1) // 2 - pair_window
    occupied = complete_pairs = 0
    for left in range(lowest, lowest + pair_window):
        left_seen = first_visit[left] <= deadline
        right_seen = first_visit[target - left] <= deadline
        occupied += left_seen + right_seen
        complete_pairs += left_seen and right_seen
    return occupied, complete_pairs


def check_table(path, seed):
    assert sha256(path.read_bytes()).hexdigest() == TABLE_DIGEST, "OEIS gzip differs"
    counts = Counter()
    terms = array("I", [0])  # The first official value goes at index 1.
    energy = 0
    least_slack = (1_000_000, 0)
    with gzip.open(path, "rt", encoding="ascii") as table:
        for line in table:
            cells = line.partition("#")[0].split()
            if not cells:
                continue
            index, value = map(int, cells)
            assert index == len(terms) and 0 <= value <= TABLE_ROWS
            if index <= len(seed):
                assert value == seed[index - 1]
            energy += 2 * counts[value] + 1
            counts[value] += 1
            terms.append(value)
            if index >= 64:
                slack = 5 * index - 2 * energy
                assert slack >= 0, (index, value, slack)
                least_slack = min(least_slack, (slack, index))
    assert len(terms) == TABLE_ROWS + 1
    maximum = max(counts)
    assert maximum == 708_796 and least_slack == (58, 78)
    assert energy == 2_416_972
    first_visit = array("I", [TABLE_ROWS + 1]) * (maximum + 1)
    for index, value in enumerate(terms[1:], start=1):
        if index < first_visit[value]:
            first_visit[value] = index

    minima = []
    for low, high in ((TARGET_START, TUNING_END), (TUNING_END + 1, maximum)):
        smallest = (2 * PAIR_WINDOW + 1, 0)
        for target in range(low, high + 1):
            occupied, paired = window_counts(first_visit, target, PAIR_WINDOW)
            assert occupied >= PAIR_WINDOW + 8 and paired >= 8, (target, occupied, paired)
            smallest = min(smallest, (occupied, target))
        minima.append({"targets": [low, high], "count": high - low + 1,
                       "min_occupied": smallest[0], "first_minimizer": smallest[1]})
    assert [(m["min_occupied"], m["first_minimizer"]) for m in minima] == [
        (72, 512), (73, 237_986)
    ]

    early = window_counts(first_visit, 508, PAIR_WINDOW)
    narrow = window_counts(first_visit, 184_725, 48)
    assert early == (71, 16)
    assert narrow[0] == 54 and narrow[1] >= 8
    return {
        "source_sha256": TABLE_DIGEST, "source_rows": TABLE_ROWS, "maximum": maximum,
        "collision_moment": {"prefixes": [64, TABLE_ROWS], "end_energy": energy,
                             "min_slack": least_slack[0], "first_minimizer": least_slack[1]},
        "deadline": "floor(4*s/5)", "central_pairs": PAIR_WINDOW, "windows": minima,
        "controls": [{"target": 508, "pairs": 64, "occupied": early[0], "complete": early[1]},
                     {"target": 184_725, "pairs": 48, "occupied": narrow[0], "complete": narrow[1]}],
    }


def trial_factors(n):
    exponents = {}
    for p in range(2, isqrt(n) + 1):
        if p * p > n:
            break
        while n % p == 0:
            exponents[p] = exponents.get(p, 0) + 1
            n //= p
    if n > 1:
        exponents[n] = 1
    return exponents


def smallest_factors(cap):
    table = list(range(cap + 1))
    for p in range(2, isqrt(cap) + 1):
        if table[p] == p:
            for multiple in range(p * p, cap + 1, p):
                if table[multiple] == multiple:
                    table[multiple] = p
    return table


def order_from_sieve(prime, sieve):
    order = remainder = prime - 1
    while remainder > 1:
        p = sieve[remainder]
        while order % p == 0 and pow(2, order // p, prime) == 1:
            order //= p
        while remainder % p == 0:
            remainder //= p
    return order


def has_order(d, modulus):
    return pow(2, d, modulus) == 1 and all(
        pow(2, d // p, modulus) != 1 for p in trial_factors(d)
    )


def check_mersenne_127():
    assert trial_factors(127) == {127: 1}
    residue = 4
    for _ in range(127 - 2):
        residue = (residue * residue - 2) % MERSENNE_127
    assert residue == 0  # Lucas–Lehmer test for prime exponent 127.


def verify_forcing_trace(trace):
    forced = 2
    for d, prime in trace:
        if prime == MERSENNE_127:
            check_mersenne_127()
        else:
            assert trial_factors(prime) == {prime: 1}
        assert forced % d == 0 and forced % prime != 0
        assert has_order(d, prime) and pow(2, d, prime * prime) != 1
        forced *= prime
    return forced


def check_cyclotomic_control():
    cyclotomic = {}
    squarefree_cases = 0
    for d in range(1, 43):
        earlier_factors = prod(value for e, value in cyclotomic.items() if d % e == 0)
        value, remainder = divmod(2**d - 1, earlier_factors)
        assert remainder == 0
        cyclotomic[d] = value
        factors = trial_factors(d)
        if d == 1 or any(v > 1 for v in factors.values()):
            continue
        squarefree_cases += 1
        assert value % 8 == (7 if d % 2 else 3)
        for q, depth in trial_factors(value).items():
            if has_order(d, q):
                assert q % 8 in ((1, 7) if d % 2 else (1, 3))
            else:
                assert q == max(factors) and depth == 1 and has_order(d // q, q)
    assert cyclotomic[6] == 3 and cyclotomic[21] == 7 * 337
    return {"squarefree_indices": squarefree_cases, "max_index": 42,
            "phi_6": cyclotomic[6], "phi_21": cyclotomic[21]}


def check_erdos936():
    sieve = smallest_factors(PRIME_CAP)
    initial = []
    rejected = []
    for q in range(3, PRIME_CAP + 1, 2):
        if sieve[q] != q:
            continue
        d = order_from_sieve(q, sieve)
        if pow(2, d, q * q) == 1:
            rejected.append(q)
        else:
            initial.append((d, q))
    assert len(initial) == 9589 and rejected == [1093, 3511]
    assert has_order(364, 1093) and pow(2, 364, 1093**2) == 1
    initial.append((127, MERSENNE_127))

    lower_divisor = 2
    trace = []
    for d, q in initial:
        if lower_divisor % d == 0:
            trace.append((d, q))
            lower_divisor *= q
    assert verify_forcing_trace(trace) == lower_divisor

    # Recheck saturation independently of the scan order within this finite panel.
    assert all(lower_divisor % d or lower_divisor % q == 0 for d, q in initial)
    forced_primes = len(trace) + 1
    assert forced_primes == 30 and 10**138 < lower_divisor < 10**139
    return {
        "prime_cap": PRIME_CAP, "filtered_rules_before_mersenne_127": len(initial) - 1,
        "rejected_square_divisors": rejected, "seed": 2,
        "trace": [{"order": d, "prime": str(q)} for d, q in trace],
        "forced_divisor": str(lower_divisor), "forced_distinct_primes": forced_primes,
        "required_prime_cubes": 2 ** (forced_primes - 1) - 1,
        "required_per_mod_8_class": 2 ** (forced_primes - 2) - 1,
        "cyclotomic_controls": check_cyclotomic_control(),
    }


def main():
    if not __debug__:
        raise SystemExit("Run without -O so the checks execute.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--oeis-table", type=Path, help="OEIS million-term a399995_1.txt.gz")
    args = parser.parse_args()
    seed, base = reconstruct_seed()
    result = {"schema": "formal-conjectures/round-checks-v1", "a399995_seed": base,
              "erdos936": check_erdos936()}
    if args.oeis_table:
        result["a399995_table"] = check_table(args.oeis_table, seed)
    print(json.dumps(result, sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
