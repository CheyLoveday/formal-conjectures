"""Construct two relaxed continuations of a fixed prefix with identical guarded incoming edges."""

from collections import Counter
from itertools import combinations
import json


def prefix(n):
    terms = [0]
    counts = Counter(terms)
    while len(terms) < n:
        s = terms[-1]
        matches = sum(c * counts[s - a] for a, c in counts.items() if 2 * a < s)
        if s % 2 == 0:
            k = counts[s // 2]
            matches += k * (k - 1) // 2
        terms.append(matches)
        counts[matches] += 1
    return terms


def pair_count(hist, s):
    ordered = sum(c * hist[s - x] for x, c in hist.items())
    diagonal = hist[s // 2] if s % 2 == 0 else 0
    return (ordered - diagonal) // 2


def make_case(seed, depth, top, literal):
    assert depth >= 0 and top in (3, 9)
    counts = Counter(seed)
    assert counts[0] == 2 and counts[1] == 1
    q = max(12, max(seed) + 1)
    b = q + 1
    step = 2 * (b + 1)
    m = 4 * (depth + 2) * (b + 1)
    chain = [m - (depth - i) * step for i in range(depth + 1)]
    counts[q] = counts[b] = 1
    for y, successor in zip(chain, chain[1:]):
        counts[y - b] = successor - 2
    counts[m - b] = 2 * m - 15
    counts[m - 1], counts[m - q] = top, 12 - top

    def checked(s):
        result = pair_count(counts, s)
        if literal:
            direct = sum(a + b == s for a, b in combinations(counts.elements(), 2))
            assert result == direct
        return result

    margins = []
    for y, successor in zip(chain, chain[1:] + [2 * m - 1]):
        assert counts[y] == 0
        counts[y] = 1
        margins.append(2 * y - max(counts))
        assert margins[-1] > 0 and checked(y) == successor
    profile = sorted((k, n) for k, n in Counter(counts.values()).items())
    counts[2 * m - 1] = 1
    assert checked(2 * m - 1) == top + 2
    return {"seed_length": len(seed), "depth": depth, "M": m, "shared_chain": chain,
            "record": 2 * m - 1, "next": top + 2, "smallest_half_guard": min(margins),
            "profile": profile}


def first_shortage():
    seq = prefix(512)
    taken = Counter()
    for j, v in enumerate(seq, 1):
        taken[v] += 1
        if v > 90:
            raise ValueError("uniform low-label check exceeded domain")
        capacity = {1: 1, 3: 1, 5: 0, 6: 4, 7: 1, 9: 0,
                    13: 3, 22: 3, 26: 3, 27: 3}.get(v, 2)
        if taken[v] > capacity:
            assert j > 64
            return {"source_index": j, "value": v, "required": taken[v], "available": capacity,
                    "positions": [i for i, x in enumerate(seq[:j], 1) if x == v]}
    raise ValueError("no source discrepancy")


def main():
    cases = []
    for length, depth in [(3, 0), (3, 2), (64, 2), (128, 5), (512, 10), (1024, 24)]:
        a, b = [make_case(prefix(length), depth, top, length == 3) for top in (3, 9)]
        assert a["profile"] == b["profile"] and a["shared_chain"] == b["shared_chain"]
        del a["profile"]
        a["next_pair"] = [a.pop("next"), b["next"]]
        cases.append(a)
    print(json.dumps({"old_family_first_shortage": first_shortage(), "matched_cases": cases},
                     indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
