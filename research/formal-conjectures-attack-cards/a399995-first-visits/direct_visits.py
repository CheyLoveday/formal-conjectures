"""Certify lifelong output exclusions for old parents and first-visit frontiers."""

import argparse
from array import array
from collections import Counter
from gzip import open as gzopen
import hashlib
from itertools import combinations, product
import json
from pathlib import Path
import sys

import gmpy2


TABLE_SHA = "ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b"


def require(test, message):
    if not test:
        raise ValueError(message)


def positive_pairs(count, target):
    unequal = sum(count[v] * count[target - v] for v in range(1, (target + 1) // 2))
    midpoint = count[target // 2] if target % 2 == 0 else 0
    return unequal + midpoint * (midpoint - 1) // 2


def frozen_pairs(count):
    # Each ordered coefficient is at most the histogram's sum of squares.
    require(sum(n * n for n in count) < 2**32, "packed coefficient overlap")
    digits = array("I", count)
    require(digits.itemsize == 4, "requires four-byte unsigned int")
    if sys.byteorder == "big":
        digits.byteswap()
    packed = gmpy2.mpz.from_bytes(digits.tobytes(), "little")
    width = 2 * len(count) - 1
    raw = array("I")
    raw.frombytes((packed * packed).to_bytes(4 * width, "little"))
    if sys.byteorder == "big":
        raw.byteswap()
    for s, ordered in enumerate(raw):
        diagonal = count[s // 2] if s % 2 == 0 else 0
        require(
            ordered >= diagonal and (ordered - diagonal) % 2 == 0, "diagonal mismatch"
        )
        raw[s] = (ordered - diagonal) // 2
    return raw


def controls():
    # Arbitrary positive append words exercise the identities independently of reachability.
    tested = 0
    for y in range(1, 6):
        for word in product(range(1, 6), repeat=4):
            prefix = [0, 0, *word, y]
            counts = Counter(prefix)
            positive = positive_pairs(counts, y)
            literal = sum(a + b == y for a, b in combinations(prefix, 2))
            require(literal == 2 * counts[y] + positive, "visit identity")
            child = literal
            credit = counts[y - child] if child < y else 0
            counts[child] += 1
            require(
                positive_pairs(counts, y) == positive + credit,
                "forced child contribution",
            )
            tested += 1
    return tested


def inspect(table, tail=None):
    require(
        hashlib.sha256(table.read_bytes()).hexdigest() == TABLE_SHA,
        "unexpected Irvine table",
    )
    terms = []
    expected_length = 1_500_000 if tail else 1_000_000
    for path in [table, tail] if tail else [table]:
        digest = hashlib.sha256()
        with gzopen(path, "rb") as stream:
            for row in stream:
                digest.update(row)
                if not row.strip() or row.startswith(b"#"):
                    continue
                i, v = map(int, row.split())
                require(i == len(terms) + 1 and v >= 0, "invalid term")
                terms.append(v)
        if path == table:
            require(len(terms) == 1_000_000, "wrong Irvine table length")
        else:
            require(
                digest.hexdigest()
                == "1ea6c3895668003f309626d80b540f44afd2c62fa6da7a2fbb023adb41438e11",
                "wrong checked continuation",
            )
    require(len(terms) == expected_length and not ({5, 9} & set(terms)), "wrong prefix")
    freq = Counter(terms)
    require(
        freq[0] == 2 and freq[1] == 1 and terms[:3] == [0, 0, 1], "zero and unit counts"
    )
    first = {}
    for i, (p, child) in enumerate(zip(terms, terms[1:]), 1):
        if p > 0 and p not in first:
            first[p] = (i, child)
    if terms[-1] not in first:
        p = terms[-1]
        first[p] = (len(terms), 2 * freq[p] + positive_pairs(freq, p))
    require(set(first) == set(freq) - {0}, "first-departure roster")
    small = []
    for p, (i, child) in first.items():
        if child < 10:
            small.append([p, i, child, 2 * (freq[p] + 1) + positive_pairs(freq, p)])
    require(
        small
        == [
            [1, 3, 2, 4],
            [2, 4, 2, 6],
            [4, 6, 3, 8],
            [3, 7, 4, 6],
            [6, 9, 6, 14],
            [8, 11, 7, 16],
            [7, 12, 6, 10],
            [11, 15, 6, 10],
            [15, 20, 8, 19],
        ],
        "small parent census",
    )
    nine_from_3 = [
        [c3, c2]
        for c3 in range(freq[3] + 1, 5)
        for c2 in range(freq[2], 10)
        if 2 * c3 + c2 == 9
    ]
    nine_from_4 = [
        [c4, c3, c2]
        for c4 in range(freq[4] + 1, 5)
        for c3 in range(freq[3], 10)
        for c2 in range(freq[2], 10)
        if 2 * c4 + c3 + c2 * (c2 - 1) // 2 == 9
    ]
    require(
        nine_from_3 == [[2, 5], [3, 3]] and nine_from_4 == [[3, 2, 2]], "low arithmetic"
    )
    count = [freq[v] for v in range(max(freq) + 1)]
    q = frozen_pairs(count)
    require(sum(q) == len(terms) * (len(terms) - 1) // 2, "pair mass")
    thresholds = {r: next(s for s in range(10, len(q)) if q[s] <= r) for r in range(8)}
    for r, s in thresholds.items():
        require(
            s > max(freq) and positive_pairs(freq, s) == q[s] <= r, "frontier witness"
        )
    require(q[5] == 4 and min(q[6:10]) >= 8, "early unvisited-parent check")
    escapes = {}
    for limit in (5, 9):
        traces = {}
        for low in range(2, limit + 1):
            current = low
            local = Counter(terms[:64])
            trace = [low]
            while current <= limit:
                local[current] += 1
                current = 2 * local[current] + positive_pairs(local, current)
                trace.append(current)
            traces[low] = trace
        escapes[limit] = traces
    return {
        "prefix_length": len(terms),
        "positive_parent_count": len(first),
        "small_first_departures_parent_index_child_next_lower": small,
        "future_9_from_3_c3_c2": nine_from_3,
        "future_9_from_4_c4_c3_c2": nine_from_4,
        "first_sum_at_least_10_with_at_most_r_frozen_pairs": thresholds,
        "first_descent_after_seed_forced_values": escapes,
        "literal_controls": controls(),
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("table", type=Path)
    parser.add_argument("--tail", type=Path)
    args = parser.parse_args()
    print(json.dumps(inspect(args.table, args.tail), indent=2, sort_keys=True))
