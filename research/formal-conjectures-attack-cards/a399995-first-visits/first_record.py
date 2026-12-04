"""Restart every record bound at the true first visit of that record's parent."""

import argparse
import gzip
import json
from collections import Counter, defaultdict
from pathlib import Path

import numpy as np

from prefix import load_terms


def run(terms):
    indices = np.flatnonzero(terms[1:] > np.maximum.accumulate(terms)[:-1])
    records = {int(i) for i in indices if i + 1 >= 64}
    parents = set(int(terms[i]) for i in records)
    first = np.full(int(terms.max()) + 1, len(terms), dtype=int)
    labels, births = np.unique(terms, return_index=True)
    first[labels] = births
    fresh = np.zeros(len(terms), dtype=np.int64)
    fresh[births[labels > 0]] = 1
    distinct = np.cumsum(fresh)
    histories = defaultdict(list)
    totals = Counter()
    extremes = {}
    for t, y in enumerate(terms[:-1]):
        y = int(y)
        if y not in parents:
            continue
        history = histories[y]
        w = int(terms[t + 1])
        if t in records:
            b = int(first[y])
            f = int(terms[b + 1])
            k = len(history)
            if len(set(history)) != k or any(
                v + 2 > u for v, u in zip(history, history[1:])
            ):
                raise ValueError("children of one parent must increase by at least two")
            old = sum(int(first[v]) <= b for v in history)
            other = int(distinct[t] - distinct[b]) - (k - old)
            added_pairs = w - f - 2 * k
            initial_gap = 2 * int(distinct[b]) - f
            gap = 2 * int(distinct[t]) - w
            debt = added_pairs + 2 * old - 2 * other
            if min(other, added_pairs) < 0 or initial_gap - debt != gap:
                raise ValueError("first-visit identity failed")
            # The fresh arrival adds two zero partners, and one new support label.
            if initial_gap != 2 * int(distinct[b - 1]) - (f - 2):
                raise ValueError("first-visit cancellation failed")
            case = "first visit" if k == 0 else "return"
            totals[case] += 1
            totals["return with previously seen child"] += int(old > 0)
            totals["anchor gap decreased"] += int(debt > 0)
            row = dict(
                index=t + 2,
                first_parent_index=b + 1,
                parent=y,
                first_child=f,
                record=w,
                additional_visits=k,
                old_children=old,
                other_new=other,
                added_positive_pairs=added_pairs,
                initial_gap=initial_gap,
                gap=gap,
                loss_from_anchor=debt,
            )
            for key, score in (
                ("largest_loss", debt),
                ("smallest_gap", -gap),
                ("largest_old_child_count", old),
            ):
                if key not in extremes or score > extremes[key][0]:
                    extremes[key] = (score, row)
        history.append(w)
    if sum(totals[c] for c in ("first visit", "return")) != len(records):
        raise ValueError("lost record")
    # Literal recount of every new positive pair of the worst drop, by its later index.
    row = extremes["largest_loss"][1]
    b, t, y = row["first_parent_index"], row["index"] - 1, row["parent"]
    counts = Counter(map(int, terms[:b]))
    added = 0
    for z in map(int, terms[b:t]):
        if 0 < z < y:
            added += counts[y - z]
        counts[z] += 1
    if added != row["added_positive_pairs"]:
        raise ValueError("literal recount disagrees")
    return dict(
        through=len(terms),
        records=len(records),
        counts=dict(totals),
        examples={k: v[1] for k, v in extremes.items()},
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("table", type=Path)
    parser.add_argument("tail", type=Path)
    args = parser.parse_args()
    original = load_terms(args.table)
    with gzip.open(args.tail, "rt") as f:
        tail = np.loadtxt(f, dtype=np.int64)
    if not np.array_equal(tail[:, 0], np.arange(1_000_001, 1_500_001)):
        raise ValueError("incorrect extension indices")
    print(
        json.dumps(
            run(np.concatenate((original, tail[:, 1]))), indent=2, sort_keys=True
        )
    )
