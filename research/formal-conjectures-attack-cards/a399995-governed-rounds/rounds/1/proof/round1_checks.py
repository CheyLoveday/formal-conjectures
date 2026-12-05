"""Check the exposed-sum identity against unordered pairs of positions."""

from collections import Counter
from itertools import combinations, product
import json
from math import comb


def slot_terms(counts, total):
    distinct = sum(1 for value in counts if value > 0 and counts[value] > 0)
    empty = excess = 0
    for lower in range(1, (total + 1) // 2):
        left, right = counts[lower], counts[total - lower]
        empty += left == right == 0
        if left and right:
            excess += left * right - 1
    even = total % 2 == 0
    middle = counts[total // 2] if even else 0
    return {
        "support": distinct - total // 2,
        "empty": empty,
        "absent_midpoint": int(even and not middle),
        "excess": excess,
        "midpoint_pairs": comb(middle, 2),
    }


def check(counts, total, record):
    positives = list(counts.elements())
    assert all(0 < x < total for x in positives)
    literal = sum(a + b == total for a, b in combinations(positives, 2))
    parts = slot_terms(counts, total)
    assert sum(parts.values()) == literal
    gap = 2 * len(set(positives)) - record
    correction = sum(parts.values()) - parts["support"]
    for limit in (1, 3, 7):
        assert (literal <= limit) == (
            record - total + total % 2 + 2 * correction <= 2 * limit - gap
        )
    return {"pairs": literal, **parts}


def sample_prefix(n):
    terms = [0, 0, 1]
    while len(terms) < n:
        terms.append(sum(a + b == terms[-1] for a, b in combinations(terms, 2)))
    return terms


def main():
    tested = 0
    for hist in product(range(4), repeat=5):
        counts = Counter({value: c for value, c in enumerate(hist, 1) if c})
        first = max(counts, default=0) + 1
        for total in range(first, 13):
            check(counts, total, 13)
            tested += 1
    terms = sample_prefix(80)
    seed = terms[:64]
    assert 5 not in seed and max(seed) == 47
    seed_minimum = min(
        sum(a + b == y for a, b in combinations(seed, 2)) for y in range(2, 48)
    )
    assert seed_minimum == 4
    counts = Counter(x for x in terms[:79] if x)
    assert terms[79] == 61 and max(terms[:79]) < 61
    at_record = check(counts, 61, 61)
    assert at_record["support"] == 13 and at_record["pairs"] == 47
    controls = {}
    for word, target, name in [
        ([1, 4, 4], 6, "absent_even_midpoint"),
        ([1, 3, 3, 3, 4], 6, "present_even_midpoint"),
        ([1, 1, 4, 4], 5, "odd_excess"),
        ([], 1, "empty_domain"),
    ]:
        controls[name] = check(Counter(word), target, target)
    print(json.dumps({
        "exhaustive_histogram_target_checks": tested,
        "max_frequency": 3, "positive_alphabet": [1, 2, 3, 4, 5],
        "seed": {"length": 64, "maximum": 47, "min_total_pairs_at_sums_2_to_47": seed_minimum},
        "actual_record": {"position": 80, "value": 61, **at_record},
        "boundary_cases": controls,
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
