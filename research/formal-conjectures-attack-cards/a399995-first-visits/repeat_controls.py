"""Check first-departure controls and, optionally, repeat credits on the pinned orbit."""

import argparse
from collections import Counter
import gzip
import hashlib
from itertools import combinations
import json
from pathlib import Path

TABLE_SHA256 = "ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b"

# Each suffix follows the same 64 genuine terms. The two final departures
# after each suffix are reconstructed by literal enumeration of position pairs.
SUFFIXES = {
    5: [
        44,
        47,
        38,
        35,
        40,
        47,
        40,
        49,
        49,
        51,
        54,
        39,
        52,
        45,
        43,
        40,
        52,
        47,
        43,
        43,
        45,
        45,
        47,
        47,
        49,
        54,
        47,
        51,
        70,
        47,
        53,
    ],
    9: [
        44,
        47,
        37,
        51,
        44,
        49,
        45,
        39,
        51,
        49,
        47,
        40,
        38,
        36,
        38,
        38,
        40,
        47,
        45,
        47,
        47,
        49,
        49,
        51,
        51,
        53,
    ],
}


def require(test, message):
    if not test:
        raise ValueError(message)


def pair_count(prefix, target):
    return sum(a + b == target for a, b in combinations(prefix, 2))


def synthetic_controls():
    seed = [0]
    while len(seed) < 64:
        seed.append(pair_count(seed, seed[-1]))
    results = {}
    for forbidden, suffix in SUFFIXES.items():
        history = seed + suffix
        require(all(a not in (5, 9) for a in history), "premature forbidden term")
        t = len(history)
        source = history[-1]
        distinct = len(set(history)) - 1
        record = pair_count(history, source)
        require(
            source not in history[:-1] and record > max(history),
            "fresh parent and record",
        )
        require(2 * distinct - record < 7, "gap test")
        positive_pairs = [
            [i + 1, j + 1]
            for i, j in combinations(range(t), 2)
            if history[i] > 0 and history[j] > 0 and history[i] + history[j] == record
        ]
        require(len(positive_pairs) + 2 == forbidden, "two zero partners")
        history.extend([record, forbidden])
        last = {}
        altered = []
        for i in range(len(history) - 1):
            y, actual = history[i : i + 2]
            prefix = history[: i + 1]
            exact = pair_count(prefix, y)
            deficit = exact - actual
            if i < 63 or y not in last:
                require(deficit == 0, "incorrect first departure or seed")
            elif y:
                previous, old_deficit = last[y]
                require(actual >= previous + 2, "non-increasing positive departures")
                require(deficit >= old_deficit, "restored a previously omitted pair")
            if i >= 63 and i < t - 1 and actual > max(prefix):
                require(
                    2 * (len(set(prefix)) - 1) - actual >= 15, "earlier record failure"
                )
            if deficit:
                altered.append([i + 2, y, actual, exact])
            last[y] = actual, deficit
        require(altered, "control agrees with the actual orbit")
        results[str(forbidden)] = {
            "t": t,
            "D": distinct,
            "M": max(history[:t]),
            "parent": source,
            "exact_record": record,
            "gap": 2 * distinct - record,
            "positive_position_pairs_at_record_sum": positive_pairs,
            "exact_successor": forbidden,
            "repeat_departures_with_omissions": len(altered),
            "first_alteration_index_parent_actual_exact": altered[0],
        }
    return results


def repeat_credits(table):
    """Restart the balance at the last record issued by the same parent.

    Its successive departures increase by at least two, so all k intervening
    departure labels lie above the old maximum. Those k distinct new labels
    cancel the two-zero cost 2k. The remaining change in gap is 2U minus
    the increase in the number of positive position pairs at this source.
    """
    require(
        hashlib.sha256(table.read_bytes()).hexdigest() == TABLE_SHA256, "wrong table"
    )
    counts = Counter()
    anchor = {}
    cases = 0
    preserves = 0
    worst = None
    example = None
    max_value = -1
    previous = None
    records = 0
    with gzip.open(table, "rt") as stream:
        for line in stream:
            if line.startswith("#") or not line.strip():
                continue
            i, w = map(int, line.split())
            if previous is not None and w > max_value:
                x = previous
                visits = counts[x]
                distinct = len(counts) - int(0 in counts)
                if i > 64:
                    records += 1
                if i > 64 and x in anchor and x > 0:
                    old_record, old_visits, old_distinct, b = anchor[x]
                    k = visits - old_visits
                    other_new = distinct - old_distinct - k
                    extra_pairs = (w - 2 * visits) - (old_record - 2 * old_visits)
                    delta = 2 * other_new - extra_pairs
                    require(
                        k > 0 and min(other_new, extra_pairs) >= 0,
                        "invalid repeat credit",
                    )
                    require(
                        delta == (2 * distinct - w) - (2 * old_distinct - old_record),
                        "credit balance",
                    )
                    cases += 1
                    preserves += delta >= 0
                    if worst is None or delta < worst:
                        worst = delta
                        example = {
                            "index": i,
                            "earlier_record_index": b,
                            "parent": x,
                            "additional_visits": k,
                            "other_new_labels": other_new,
                            "new_positive_pairs": extra_pairs,
                        }
                if i > 64:
                    anchor[x] = w, visits, distinct, i
            counts[w] += 1
            max_value = max(max_value, w)
            previous = w
    require(i == 1_000_000 and records == 5289, "incomplete record roster")
    # Independently count the actual positive pairs added on the extremal interval.
    # A record at index r is the departure computed at prefix r-1.
    require(example is not None, "missing credit case")
    before = example["earlier_record_index"] - 1
    after = example["index"] - 1
    seen = Counter()
    start_support = set()
    prior_children = set()
    new_pairs = 0
    source = example["parent"]
    previous = None
    with gzip.open(table, "rt") as stream:
        for line in stream:
            if line.startswith("#") or not line.strip():
                continue
            i, value = map(int, line.split())
            if i > after:
                break
            if i > before:
                if 0 < value < source:
                    new_pairs += seen[source - value]
                if previous == source:
                    prior_children.add(value)
            seen[value] += 1
            if i == before:
                start_support = set(seen)
            previous = value
    require(
        len(prior_children) == example["additional_visits"]
        and not prior_children & start_support,
        "departure labels do not pay return cost",
    )
    other_new = set(seen) - start_support - prior_children
    require(
        len(other_new) == example["other_new_labels"]
        and new_pairs == example["new_positive_pairs"],
        "literal credit replay",
    )
    return {
        "post_seed_records": records,
        "same_parent_as_prior_post_seed_record": cases,
        "gap_nondecreasing": preserves,
        "gap_decreasing": cases - preserves,
        "minimum_gap_change": worst,
        "minimum_example": example,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--table", type=Path, help="Pinned Irvine gzip for the record-credit panel"
    )
    args = parser.parse_args()
    result = {"controls": synthetic_controls()}
    if args.table:
        result["repeat_credits"] = repeat_credits(args.table)
    print(json.dumps(result, sort_keys=True))
