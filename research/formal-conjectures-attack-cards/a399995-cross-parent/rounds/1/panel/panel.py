"""Two fixed supplier rows at every eligible arrival in the authenticated prefix."""

import gzip
import hashlib
import json
from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parents[2] / "inputs/seed-16384.json.gz"
HASH = "9c186d1900fcd737401daba281ec741ea371defde181f1bb164b68cbb8f87d3f"


def witnesses(values, positions, s, indices, saturate):
    # positions and indices refer to the same one-based prefix.
    pairs = set()
    for i in indices:
        v = values[i - 1]
        if not 0 < v < s:
            continue
        for a in positions[v] if saturate else [i]:
            for j in positions[s - v]:
                if a != j:
                    pairs.add((min(a, j), max(a, j)))
    return pairs


def literal(values, s, before):
    return {(i + 1, j + 1) for i, j in combinations(range(before), 2)
            if values[i] > 0 and values[j] > 0 and values[i] + values[j] == s}


def main():
    raw = gzip.decompress(SOURCE.read_bytes())
    assert hashlib.sha256(raw).hexdigest() == HASH
    values = json.loads(raw)["prefix"]
    positions, rows = defaultdict(list), defaultdict(list)
    counts = defaultdict(Counter)
    examples = {}
    for idx, s in enumerate(values, start=1):
        rank = len(positions[s]) + 1
        if idx >= 65 and s > 47 and rank <= 2:
            p, q = values[idx - 2], values[idx - 3]
            threshold = 6 - 2 * rank
            for method, saturate in (("tagged", False), ("slots", True)):
                a = witnesses(values, positions, s, rows[p], saturate)
                b = witnesses(values, positions, s, rows[q], saturate)
                union = a | b
                k = f"{method}-rank{rank}"
                stats = counts[k]
                stats["arrivals"] += 1
                stats["incoming_pass"] += len(a) >= threshold
                stats["predecessor_pass"] += len(b) >= threshold
                stats["union_pass"] += len(union) >= threshold
                stats["both_alone_fail_but_union_passes"] += max(len(a), len(b)) < threshold <= len(union)
                stats["same_parent"] += p == q
                stats["overlap_nonempty"] += bool(a & b)
                stats["union_fails"] += len(union) < threshold
                kind = ("strict_gain" if max(len(a), len(b)) < threshold <= len(union)
                        else "failure" if len(union) < threshold else None)
                exkey = f"{k}/{kind}"
                if (kind is not None and exkey not in examples) or idx == 108:
                    example = {"index": idx, "value": s, "rank": rank, "threshold": threshold,
                               "incoming_parent": p, "second_parent": q, "incoming_pairs": sorted(a),
                               "second_pairs": sorted(b), "all_positive_pair_count": len(literal(values, s, idx-1))}
                    assert union <= literal(values, s, idx-1)
                    examples[f"{k}/at108" if idx == 108 else exkey] = example
                if idx <= 128:
                    all_pairs = literal(values, s, idx-1)
                    for parent, pairs in ((p, a), (q, b)):
                        tag = set(rows[parent])
                        words = {values[i-1] for i in tag}
                        oracle = {(i, j) for i, j in all_pairs
                                  if ((values[i-1] in words or values[j-1] in words) if saturate
                                      else (i in tag or j in tag))}
                        assert oracle == pairs
        positions[s].append(idx)
        if idx >= 2:
            rows[values[idx-2]].append(idx)
    # Synthetic overlap in both orientations; two equal-valued endpoints must be distinct.
    probe = [0, 0, 2, 2, 4, 6, 6]
    by_value = defaultdict(list)
    for i, v in enumerate(probe, 1):
        by_value[v].append(i)
    assert witnesses(probe, by_value, 4, [3, 4], False) == {(3, 4)}
    a = witnesses(probe, by_value, 8, [3], False)
    b = witnesses(probe, by_value, 8, [6], False)
    assert a & b == {(3, 6)} and len(a | b) == 3 < len(a) + len(b)
    assert (4, 7) not in a | b and (4, 7) in witnesses(probe, by_value, 8, [3], True)
    before = {v: [i for i in ids if i <= 6] for v, ids in by_value.items()}
    assert witnesses(probe, before, 8, [3], False) == {(3, 6)}
    print(json.dumps({"source_sha256": HASH, "first_arrival_position": 65, "last_arrival_position": len(values),
                      "lower_threshold_by_rank": [4, 2], "counts": counts, "examples": examples,
                      "controls": ["reversed overlap", "equal-label midpoint", "tag versus slot", "late endpoint"]},
                     indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
