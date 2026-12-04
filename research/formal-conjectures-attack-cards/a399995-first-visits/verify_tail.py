"""Independently replay the extension using exact NTTs at new block boundaries."""

import argparse
import gzip
import hashlib
import json
from pathlib import Path

import numpy as np

from prefix import load_terms
from first_arrivals import pair_spectrum


def require(test, message):
    if not test:
        raise ValueError(message)


def forward_bound(counts, pairs):
    distinct = len(counts.nonzero()[0]) - 1
    maximum = int(pairs.max())
    multiplicity = int(counts.max())

    def upper(h):
        two, one = (h + 5) // 2, (h + 2) // 2
        two_labels = h * two // 4
        midpoint = (one * (one - 1) + (h - one) * (two - one)) // 2
        return maximum + multiplicity * h + max(two_labels, midpoint)

    results = {}
    for gap in (7, 15):
        h = 0
        while upper(h) <= 2 * distinct - gap:
            h += 1
        results[str(gap)] = dict(
            last_h=h - 1,
            last_safe_index=int(counts.sum()) + h,
            ceiling=upper(h - 1),
            next_ceiling=upper(h),
        )
    # Starting at the verified positive last value, every arrival of s in
    # [lower, frontier) gains two new zero partners on top of the old pairs.
    for avoid, lower, minimum in ((5, 6, 4), (9, 10, 8)):
        frontier = lower + int(np.flatnonzero(pairs[lower:] < minimum)[0])
        h = 0
        while upper(h) < frontier:
            h += 1
        results[f"exclude_{avoid}"] = dict(
            frontier=frontier,
            last_h=h - 1,
            last_safe_index=int(counts.sum()) + h + 1,
            ceiling=upper(h - 1),
            next_ceiling=upper(h),
        )
    return results


def check(table, tail):
    original = load_terms(table)
    with gzip.open(tail, "rb") if tail.suffix == ".gz" else tail.open("rb") as stream:
        data = np.loadtxt(stream, dtype=np.int64)
    end = 1_500_000
    require(
        np.array_equal(data[:, 0], np.arange(len(original) + 1, end + 1)),
        "wrong continuation",
    )
    values = data[:, 1]
    require(np.all((values >= 600000) & (values <= 1199999)), "unexpected strip")
    terms = np.concatenate((original, values))
    # Establish the old histogram freshly at each checkpoint; the producer used one fixed base.
    for start in range(len(original), end, 8192):
        stop = min(end, start + 8192)
        block = terms[start:stop]
        counts = np.bincount(terms[:start])
        pairs = pair_spectrum(counts, True)
        sources = terms[start - 1 : stop - 1]
        require(2 * block.min() > sources.max(), "new-new pairs need enumeration")
        for k, source in enumerate(sources):
            differences = source - block[:k]
            valid = differences[(differences >= 0) & (differences < len(counts))]
            exact = pairs[source] + counts[valid].sum()
            require(exact == block[k], f"recurrence mismatch at {start+k+1}")
    distinct = set(map(int, original))
    maximum = max(distinct)
    record_checks = []
    for i, value in enumerate(map(int, values), len(original) + 1):
        if value > maximum:
            record_checks.append((2 * (len(distinct) - 1) - value, i))
            maximum = value
        distinct.add(value)
    counts = np.bincount(terms)
    pairs = pair_spectrum(counts, True)
    require(pairs[int(terms[-1])] >= 10, "first future term below ten")
    return dict(
        positions=end,
        extension=len(values),
        minimum=int(values.min()),
        maximum=int(values.max()),
        last=int(values[-1]),
        distinct=len(distinct) - 1,
        maximum_pairs=int(pairs.max()),
        maximum_multiplicity=int(counts.max()),
        new_records=len(record_checks),
        minimum_new_record_gap=min(record_checks),
        first_sum_with_less_than_four_pairs_from_ten=int(
            np.flatnonzero(pairs[10:] < 4)[0]
        )
        + 10,
        first_sum_with_less_than_eight_pairs_from_ten=int(
            np.flatnonzero(pairs[10:] < 8)[0]
        )
        + 10,
        forward=forward_bound(counts, pairs),
        value_digest_i64le=hashlib.sha256(values.astype("<i8").tobytes()).hexdigest(),
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("table", type=Path)
    parser.add_argument("tail", type=Path)
    args = parser.parse_args()
    print(json.dumps(check(args.table, args.tail), indent=2, sort_keys=True))
