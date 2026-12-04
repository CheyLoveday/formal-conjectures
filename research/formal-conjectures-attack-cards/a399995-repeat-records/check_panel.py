"""Check the record producer against exact ordered convolutions on the pinned orbit."""
import csv
import gzip
import hashlib
import json
import sys
from collections import Counter
from pathlib import Path

import numpy as np

from shield import TABLE, check


def ordered_pairs(vector, target):
    ordered = int(vector[:target+1] @ vector[target::-1])
    diagonal = int(vector[target//2]) if target % 2 == 0 else 0
    return (ordered - diagonal) // 2


def main(table, record_file):
    check(hashlib.sha256(table.read_bytes()).hexdigest() == TABLE, "wrong table")
    counts = np.zeros(1_000_001, dtype=np.int64)
    present = np.zeros_like(counts)
    extras = np.zeros_like(counts)
    records = []
    covered = []
    unprotected = []
    visit_classes = Counter()
    last_three = {}
    flat = 0
    t = x = maximum = distinct = 0
    with gzip.open(table, "rt") as data, record_file.open() as panel:
        rows = csv.DictReader(panel, delimiter="\t")
        for line in data:
            if not line.strip() or line.startswith("#"):
                continue
            index, w = map(int, line.split())
            check(index == t+1 and 0 <= w < len(counts), "invalid trace row")
            if t == 64:
                seed = [(u, int(n)) for u, n in enumerate(counts[:maximum+1]) if u and n]
            if t >= 64 and w > maximum:
                h = ordered_pairs(extras, x)
                first = ordered_pairs(present, x)
                total = ordered_pairs(counts, x)
                check(total == w, f"record recurrence at {index}")
                B = t - distinct - 1
                K = 5 * distinct - 2*t - 2*h
                expected = [index, x, w, distinct, B, first, total-first-h, h, K]
                received = next(rows)
                check(expected == list(map(int, received.values())), f"record partitions at {index}")
                records.append((index, K, B-2*h, 2*distinct-t))
                visit_classes[min(4, int(counts[x]))] += 1
                flat += last_three.get(x) == (w-6, w-4, w-2)

                # A fixed collection of seed positions paired with earlier, larger labels.
                # Every new sum must pass. Stop on the first one that lacks eight witnesses.
                for s in range(maximum+1, w+1):
                    witnesses = sum(n for u, n in seed if 2*u < s and present[s-u])
                    if witnesses < 8:
                        unprotected.append((index, K, s))
                        break
                else:
                    covered.append(index)
            if t:
                history = last_three.get(x, ())
                last_three[x] = (*history[-2:], w)
            if counts[w] == 0:
                distinct += int(w != 0)
                present[w] = 1
            else:
                extras[w] += 1
            counts[w] += 1
            maximum = max(maximum, w)
            t, x = index, w
        check(next(rows, None) is None and t == 1_000_000, "incomplete panel")
    after = [(K, i) for i, K, _, _ in records if i > 82]
    answer = {
        "records":len(records), "post82":len(after), "min_K_post82_and_index":min(after),
        "K_below_28":[[i, K] for i, K, _, _ in records if K < 28],
        "negative_B_minus_2H":[[i, z] for i, _, z, _ in records if z < 0],
        "seed_anchor_covered":len(covered), "seed_anchor_misses":len(unprotected),
        "seed_covers_low_K_indices":[i for i, K, _, _ in records if K < 28 and i in covered],
        "min_K_on_anchor_misses_and_index":min((K,i) for i,K,_ in unprotected),
        "first_anchor_miss":unprotected[0],
        "visits_1_2_3_4plus":[visit_classes[j] for j in range(1,5)], "last_three_step_two":flat,
        "record_rows_sha256":hashlib.sha256(record_file.read_bytes()).hexdigest(),
    }
    check((len(records), len(after), min(after)) == (5289, 5283, (30, 162)), "panel extrema")
    check(answer["K_below_28"] == [[80,25],[82,24]], "adverse records changed")
    check(answer["negative_B_minus_2H"] == [[162,-4]], "repeat obstruction changed")
    print(json.dumps(answer, sort_keys=True))


if __name__ == "__main__":
    main(*map(Path, sys.argv[1:]))
