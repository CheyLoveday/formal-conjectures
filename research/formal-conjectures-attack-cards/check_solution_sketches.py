"""Check the finite witnesses in the A399995 and Erdős #936 solution sketches."""

import argparse
import gzip
from collections import Counter
from hashlib import sha256
from itertools import combinations
from math import isqrt
from pathlib import Path


def check_seed():
    values = [0]
    while len(values) < 64:
        pairs = combinations(values, 2)
        values.append(sum(left + right == values[-1] for left, right in pairs))
    pair_counts = Counter(left + right for left, right in combinations(values, 2))
    assert not {5, 9}.intersection(values)
    assert (values[-1], max(values), len(set(values) - {0})) == (46, 47, 37)
    assert pair_counts[46] == 44
    assert min((pair_counts[s], s) for s in range(10, 48)) == (8, 11)
    print("A399995 seed: 64 terms, next term 44, minimum pair count 8 on [10,47].")


def next_from_multiplicities(counts, target):
    pairs = sum(counts[i] * counts[target - i] for i in range((target + 1) // 2))
    if target % 2 == 0:
        copies = counts[target // 2]
        pairs += copies * (copies - 1) // 2
    return pairs


def reflected_square_bounds(counts, target):
    """Upper bounds for twice the number of pairs summing to target."""
    squares = 0
    unequal = 0
    for value, copies in counts.items():
        other = target - value
        if counts[other] > 0:
            squares += copies * copies
            if value < other and copies != counts[other]:
                unequal += 1
    midpoint = counts[target // 2] if target % 2 == 0 else 0
    return squares - midpoint, squares - midpoint - unequal


def check_table(path):
    expected_hash = "ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b"
    assert sha256(path.read_bytes()).hexdigest() == expected_hash, "OEIS gzip differs"
    seen_positive = set()
    counts = Counter()
    prefix_records = []
    later_records = []
    coarse_failures = []
    refined_records = 0
    row_count = largest = last = 0
    with gzip.open(path, "rt", encoding="ascii") as rows:
        for line in rows:
            data = line.partition("#")[0].split()
            if not data:
                continue
            index, value = map(int, data)
            row_count += 1
            assert index == row_count and value >= 0
            if index <= 10_000:
                expected = next_from_multiplicities(counts, last) if index > 1 else 0
                assert value == expected, (index, value, expected)
            if index > 64 and value > largest:
                distinct = len(seen_positive)
                margin = 2 * distinct - 15 - value
                assert margin >= 0, (index, value, distinct)
                if index <= 5000:
                    prefix_records.append((margin, index, value, distinct))
                else:
                    later_records.append((margin, index, value, distinct))
                if index <= 10_000:
                    refined_records += 1
                    coarse, refined = reflected_square_bounds(counts, last)
                    if coarse > 4 * distinct - 30:
                        coarse_failures.append(index)
                    assert 2 * value <= refined <= 4 * distinct - 30, index
            if index <= 10_000:
                counts[value] += 1
            if value > 0:
                seen_positive.add(value)
            largest = max(largest, value)
            last = value
    assert row_count == 1_000_000
    assert len(prefix_records) == 255 and min(prefix_records) == (10, 80, 61, 43)
    assert refined_records == 371 and coarse_failures == [76, 162]
    assert len(later_records) == 5034 and min(later_records) == (1737, 5097, 3732, 2742)
    print("A399995: recurrence checked through 10,000; record inequality checked on")
    print("255 records at indices 65–5,000 and 5,034 more through 1,000,000.")
    print("The refined multiplicity estimate passed at all 371 records through 10,000.")


def check_mersenne_witnesses():
    for exponent, witness in [(2, 3), (3, 7), (5, 31), (7, 127), (11, 23)]:
        for prime in (exponent, witness):
            assert all(prime % d != 0 for d in range(2, isqrt(prime) + 1))
        assert (2**exponent - 1) % witness == 0
        assert (2**exponent - 1) % (witness**2) != 0
    assert (2**6 - 1) == 3**2 * 7  # A smaller prime exponent can lose its witness.
    assert (2**42 - 1) % 127 == 0 and (2**42 - 1) % (127**2) != 0
    assert (2**9 - 1) // (2**3 - 1) == 73
    assert (2**18 - 1) % 73 == 0 and (2**18 - 1) % (73**2) != 0
    print("Erdős #936: five prime-exponent witnesses and the lifting controls passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so the checks execute.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--oeis-table", type=Path, help="OEIS million-term a399995_1.txt.gz")
    args = parser.parse_args()
    check_seed()
    check_mersenne_witnesses()
    if args.oeis_table:
        check_table(args.oeis_table)
