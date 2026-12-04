"""Verify chronological row demands and the pinned repeat-loss witness."""

import argparse
from collections import Counter, defaultdict
from gzip import open as gzopen
import hashlib
from itertools import combinations
import json
from pathlib import Path


TABLE_SHA = "ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b"


def small_sequence(n):
    terms = [0]
    freq, pairs = Counter(terms), Counter()
    while len(terms) < n:
        new = pairs[terms[-1]]
        terms.append(new)
        for old, count in freq.items():
            pairs[new + old] += count
        freq[new] += 1
    return terms


def literal_row_births(terms, parent, start, end):
    # start and end are one-based prefix lengths.
    return sum(
        left + right == parent
        for pos, right in enumerate(terms[start:end], start)
        if right > 0
        for left in terms[:pos]
        if left > 0
    )


def all_row_test(terms, checkpoint, end):
    rows = defaultdict(list)
    base = terms[:checkpoint]
    initial = Counter(a + b for a, b in combinations(base, 2))
    claimed_positions = {}
    total_demand = 0
    for pos in range(checkpoint + 1, end + 1):
        p, child = terms[pos - 1 : pos + 1]
        assert p > 0
        if rows[p]:
            prev, last = rows[p][-1]
            debt = child - last - 2
        else:
            prev = checkpoint
            debt = child - initial[p] - 2
        born = []
        for second in range(prev + 1, pos + 1):
            z = terms[second - 1]
            for first in range(1, second):
                u = terms[first - 1]
                if u > 0 and z > 0 and u + z == p:
                    pair = (first, second)
                    assert pair not in claimed_positions
                    claimed_positions[pair] = (p, pos)
                    born.append(pair)
        assert debt == len(born)
        total_demand += debt
        rows[p].append((pos, child))
    assert len(claimed_positions) == total_demand
    return {"checkpoint": checkpoint, "last_parent": end, "departures": end - checkpoint,
            "parent_rows": len(rows), "distinct_charged_pairs": total_demand}


def middle_child_control(terms):
    times = [116, 117, 134]
    actual = [terms[i] for i in times]
    assert all(terms[i - 1] == 80 for i in times)
    assert [i for i in range(116, 135) if terms[i-1] == 80] == times
    mutant = terms.copy()
    mutant[117] = 83
    altered = [mutant[i] for i in times]
    demands = lambda outputs: [b - a - 2 for a, b in zip(outputs, outputs[1:])]
    checked = {}
    for word, key in [(terms, "source"), (mutant, "altered")]:
        children = [word[i] for i in times]
        debts = demands(children)
        births = [
            literal_row_births(word, 80, a, b)
            for a, b in zip(times, times[1:])
        ]
        assert sum(debts) == sum(births) and min(debts) >= 0
        checked[key] = {"children": children, "interval_demands": debts, "actual_interval_births": births}
    assert actual == [80, 82, 92] and altered == [80, 83, 92]
    assert checked["source"]["interval_demands"] == [0, 8]
    assert checked["altered"]["actual_interval_births"] == [0, 8]
    assert checked["altered"]["interval_demands"] == [1, 7]
    return {"parent": 80, "positions": times, **checked}


def table_prefix(source, length):
    assert hashlib.sha256(source.read_bytes()).hexdigest() == TABLE_SHA
    values = []
    with gzopen(source, "rt") as stream:
        for row in stream:
            if row.startswith("#") or not row.strip():
                continue
            pos, value = map(int, row.split())
            assert pos == len(values) + 1
            values.append(value)
            if pos == length:
                break
    assert len(values) == length
    return values


def outgoing(counts, p):
    positive = sum(
        c * counts[p - v] for v, c in counts.items() if 0 < 2 * v < p
    )
    if p % 2 == 0:
        m = counts[p // 2]
        positive += m * (m - 1) // 2
    return counts[0] * counts[p] + positive


def large_control(source):
    terms = table_prefix(source, 706264)
    t = len(terms) - 1  # final departure position (one-based)
    x = terms[t - 1]
    assert x == 499106 and terms[t] > max(terms[:t])
    visits = [i for i, v in enumerate(terms[:t], 1) if v == x]
    b = visits[0]
    prefix = terms[:b]
    counts = Counter(prefix)
    source_support = set(counts) - {0}
    assert counts[0] == 2
    first = outgoing(counts, x)
    assert first == terms[b]
    row = [{"position": b, "child": first}]
    previous = first
    left = b
    added = 0
    for right in visits[1:]:
        birth_count = 0
        for z in terms[left:right]:
            if 0 < z < x:
                birth_count += counts[x-z]
            counts[z] += 1
        child = terms[right]
        assert child - previous - 2 == birth_count and child == outgoing(counts, x)
        row.append({"position": right, "child": child, "interval_births": birth_count})
        added += birth_count
        previous, left = child, right
    other_new = (set(counts) - {0}) - source_support - {a["child"] for a in row[:-1]}
    old_children = sum(a["child"] in source_support for a in row[:-1])
    g = 2 * len(source_support) - first
    loss = added + 2 * old_children - 2 * len(other_new)
    assert (added, old_children, len(other_new), loss, g) == (4708, 1, 1928, 854, 255437)
    assert g - loss == 2 * (len(counts) - 1) - terms[t] == 254583
    incoming = []
    for pos in [t - 2, t - 1]:
        p = terms[pos-1]
        value = outgoing(Counter(terms[:pos]), p)
        assert value == terms[pos]
        incoming.append([pos, p, value])
    return {"table_sha256": TABLE_SHA, "record_position": t + 1, "parent": x,
            "row": row, "incoming_departures": incoming, "positive_births": added,
            "previously_seen_children": old_children, "other_new_labels": len(other_new),
            "first_gap": g, "loss": loss, "record_gap": g - loss}


def main():
    arg = argparse.ArgumentParser(description=__doc__)
    arg.add_argument("irvine_table", type=Path)
    table = arg.parse_args().irvine_table
    seq = small_sequence(150)
    data = {"row_partition": all_row_test(seq, 64, 135),
            "middle_child": middle_child_control(seq), "genuine_loss": large_control(table)}
    print(json.dumps(data, sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
