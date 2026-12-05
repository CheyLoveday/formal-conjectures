"""Bound the number of occurrences of 2 required before a dangerous child of 3."""

import argparse
from collections import Counter
import gzip
import hashlib
import json
from pathlib import Path


def digest(data):
    return hashlib.sha256(data).hexdigest()


def maximal_zero_offsets(c, h, even_limit):
    # A run of r consecutive empty offsets contains at most ceil(r/2) nonadjacent offsets.
    holes = [d for d in range(2, h + 1) if not c[d] and (d % 2 or d > even_limit)]
    maximum = width = 0
    previous = -2
    for d in holes:
        if d == previous + 1:
            width += 1
        else:
            maximum += (width + 1) // 2
            width = 1
        previous = d
    return maximum + (width + 1) // 2


def check_budget(c, s_min, q):
    h = (s_min - 1) // 2
    low = 2
    rows = []
    while True:
        old = low
        even_limit = min(h, 2 * old)
        holes = maximal_zero_offsets(c, h, even_limit)
        j = holes + q + 1
        # If s > 2m+1 then n > s/4. Ensure n-1 contains at least j earlier visits.
        assert 4 * j < s_min
        first_delta = h + 1
        new_twos = first_delta - 2 * j
        low = max(old, 2 + new_twos)
        rows.append({"prior_min_visits_to_2": old, "certified_even_offsets_through": even_limit,
                     "maximum_nonconsecutive_empty_offsets": holes, "earlier_children_of_3": j,
                     "required_new_visits_to_2_in_that_span": new_twos,
                     "minimum_total_visits_to_2": low})
        if low == old or even_limit == h:
            break
    return {"positive_pair_budget": q, "minimum_hazardous_parent": s_min,
            "offset_ceiling": h, "stages": rows}


def read_source(table, tail):
    expected = ["ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b",
                "056aa4dd5f6ee3bac55f6eb8b8156ff7891602b6ab4a6fc3583974a761c8e91c"]
    counts = Counter()
    index = 0
    for path, checksum, end in zip((table, tail), expected, (1000000, 1500000)):
        if digest(path.read_bytes()) != checksum:
            raise ValueError(f"changed source {path.name}")
        with gzip.open(path, "rt") as f:
            for line in f:
                if line.startswith("#") or not line.strip():
                    continue
                i, v = map(int, line.split())
                if i != index + 1 or v < 0:
                    raise ValueError("invalid official row")
                index = i
                counts[v] += 1
        if index != end:
            raise ValueError("incomplete source table")
    return counts


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("irvine", type=Path)
    parser.add_argument("continuation", type=Path)
    args = parser.parse_args()
    c = read_source(args.irvine, args.continuation)
    # The paired companion checker independently closes the frozen coefficient frontiers.
    assert c[2] == 2 and c[3] == 1
    for a in (1, 2, 3, 4, 6, 7, 8, 11):
        assert c[a] > 0
    out = {"through": sum(c.values()), "maximum": max(c), "frozen_visits_to_2": c[2],
           "first_visit": check_budget(c, 2123334, 3), "second_visit": check_budget(c, 2123674, 1)}
    print(json.dumps(out, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
