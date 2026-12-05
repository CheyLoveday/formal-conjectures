"""Audit reflected child slots and the two-step rank-two echo."""

import argparse
from collections import Counter, defaultdict
from gzip import open as gzopen
import hashlib
from itertools import combinations, product
import json
from pathlib import Path

TABLE_SHA = "ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b"


def read_prefix(table, limit):
    assert hashlib.sha256(table.read_bytes()).hexdigest() == TABLE_SHA
    terms = []
    with gzopen(table, "rt") as stream:
        for row in stream:
            if row.startswith("#") or not row.strip():
                continue
            i, x = map(int, row.split())
            assert i == len(terms) + 1
            terms.append(x)
            if i == limit:
                break
    assert len(terms) == limit
    return terms


def slots(freq, earlier, s):
    used = set()
    for z in earlier:
        d = s - z
        if d <= 0 or freq[d] == 0:
            continue
        used.add((min(z, d), max(z, d)))
    weighted = []
    for u, z in sorted(used):
        if u == z:
            pairs = freq[u] * (freq[u] - 1) // 2
        else:
            pairs = freq[u] * freq[z]
        weighted.append((u, z, pairs))
    return weighted


def positive_pairs(freq, s):
    total = sum(count * freq[s - value] for value, count in freq.items() if 0 < 2 * value < s)
    if s % 2 == 0:
        m = freq[s//2]
        total += m * (m - 1) // 2
    return total


def row_panel(terms):
    freq = Counter(terms[:2])
    history = defaultdict(list)
    totals = Counter()
    examples = {}
    for t in range(3, len(terms)):
        p, s = terms[t-1:t+1]
        freq[p] += 1
        row = history[p]
        if t >= 64 and s > 47 and freq[s] < 2:
            visit = "first" if freq[s] == 0 else "second"
            totals[f"{visit}_arrivals"] += 1
            if row:
                totals[f"{visit}_with_prior_incoming_parent_child"] += 1
            weighted = slots(freq, row, s)
            weight = sum(k for _, _, k in weighted)
            if weight >= 4:
                totals[f"{visit}_protected_four"] += 1
            if weight >= 8:
                totals[f"{visit}_protected_eight"] += 1
            if len(row) >= 2:
                deltas = [s-row[-1],row[-1]-row[-2]]
                if deltas == [2, 2]:
                    assert weight >= 4
                    totals[f"{visit}_two_flat_debts"] += 1
                if 2 * sum(deltas) < s and deltas != [2, 2] and weight >= 4:
                    key = "earlier_row_protects"
                elif weight < 4:
                    key = "earlier_row_still_insufficient"
                else:
                    key = None
                if key and key not in examples and visit == "first":
                    exact = positive_pairs(freq, s)
                    assert weight <= exact
                    examples[key] = {"child_position": t+1, "parent": p, "child": s,
                                     "prior_children": row.copy(), "row_slots": weighted,
                                     "protection": weight, "all_positive_pairs": exact}
        if row:
            assert s >= row[-1] + 2
        row.append(s)
    return {"last_index": len(terms), "scope": "t>=64, s>47, visit of s at t+1 is first or second",
            "counts": dict(totals), "controls": examples}


def birth_count(word, y):
    return sum(u+v == y for u, v in combinations(word, 2) if u > 0 and v > 0)


def forced_echo_checks():
    tested = 0
    for word in product(range(1, 5), repeat=4):
        freq = Counter(word)
        for y in range(2, 11):
            for h, e in ((2, 3), (2, 2), (3, 2), (3, 8), (3, 15)):
                old = birth_count(word, y)
                after = birth_count(word + (h, e), y)
                new = (freq[y-h] if h < y else 0) + (freq[y-e] if e < y else 0) + (h+e == y)
                assert after - old == new
                tested += 1
    return tested


def even_span_checks():
    tested = 0
    for cap in range(2, 75):
        evens = list(range(2, 2*cap + 1, 2))
        sums = Counter(u+v for u, v in combinations(evens, 2))
        assert all(sums[s] for s in range(6, 4*cap - 1, 2))
        assert sums[4*cap] == 0
        if cap >= 4:
            assert all(sums[s] >= 2 for s in range(10, 4*cap-5, 2))
        tested += 1
    return tested


def main():
    arg = argparse.ArgumentParser(description=__doc__)
    arg.add_argument("irvine_table", type=Path)
    table = arg.parse_args().irvine_table
    result = {"table_sha256": TABLE_SHA, "two_arrival_budgets_checked": forced_echo_checks(),
              "even_intervals_checked": even_span_checks(), "row_panel": row_panel(read_prefix(table, 16384))}
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
