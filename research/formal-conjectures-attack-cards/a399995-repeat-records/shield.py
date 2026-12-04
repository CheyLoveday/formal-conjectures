"""Exact square of the pinned prefix histogram and a forward exclusion bound."""
import gzip
import hashlib
import json
import sys
from pathlib import Path

TABLE = "ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b"


def check(condition, message):
    if not condition:
        raise ValueError(message)


def pair_counts(counts):
    # Cauchy-Schwarz bounds every coefficient, so base-2^(8*width) digits never carry.
    energy = sum(k * k for k in counts)
    width = max(1, (energy.bit_length() + 7) // 8)
    packed = int.from_bytes(b"".join(k.to_bytes(width, "little") for k in counts), "little")
    terms = 2 * len(counts) - 1
    square = (packed * packed).to_bytes(width * terms, "little")
    pairs = []
    for s in range(terms):
        ordered = int.from_bytes(square[width*s:width*(s+1)], "little")
        diagonal = counts[s//2] if s % 2 == 0 else 0
        check(ordered >= diagonal and (ordered - diagonal) % 2 == 0, "invalid coefficient")
        pairs.append((ordered - diagonal) // 2)
    return pairs


def main(path):
    check(hashlib.sha256(path.read_bytes()).hexdigest() == TABLE, "wrong table digest")
    counts = []
    t = 0
    with gzip.open(path, "rt") as stream:
        for line in stream:
            if line.startswith("#") or not line.strip():
                continue
            index, last = map(int, line.split())
            t += 1
            check(index == t and 0 <= last <= 1_000_000 and last not in (5, 9), "invalid trace")
            if last >= len(counts):
                counts.extend([0] * (last + 1 - len(counts)))
            counts[last] += 1
    check(t == 1_000_000 and counts[0] == 2, "wrong seed")
    check(pair_counts([2, 1, 3]) == [1, 2, 6, 3, 3], "zero/midpoint control failed")
    pairs = pair_counts(counts)
    maximum = max(pairs)
    frontier = next(s for s in range(10, len(pairs)) if pairs[s] < 8)
    check(sum(pairs) == t * (t - 1) // 2, "lost pair mass")
    copies = max(counts)

    def ceiling(h):
        two_labels = (h + 5) // 2
        one_label = (h + 2) // 2
        # At an even midpoint use the clique bound for the most frequent case.
        small_midpoint = h * two_labels // 4
        large_midpoint = (one_label * (one_label - 1)
                          + (h - one_label) * (two_labels - one_label)) // 2
        return maximum + h * copies + max(small_midpoint, large_midpoint)

    first_unsupported = 0
    while ceiling(first_unsupported) < frontier:
        first_unsupported += 1
    h = first_unsupported - 1
    check(pairs[last] >= 10, "first successor below seed range")
    print(json.dumps({
        "positions": t, "last": last, "first_successor": pairs[last],
        "max_multiplicity": copies, "energy": sum(k*k for k in counts),
        "max_pairs": maximum, "first_maximizer": pairs.index(maximum),
        "first_sum_below_eight_from_ten": frontier,
        "pairs_at_frontier_and_neighbors": pairs[frontier-1:frontier+2],
        "last_block_size": h, "ceiling_at_h": ceiling(h),
        "ceiling_at_h_plus_one": ceiling(h+1), "certified_through": t+h+2,
    }, sort_keys=True))


if __name__ == "__main__":
    main(Path(sys.argv[1]))
