"""Two actual incoming parents, with the first parent's child labels frozen at first arrival."""

from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path
import gzip
import hashlib
import json

ROOT = Path(__file__).resolve().parents[3]
SEED = ROOT / "inputs/seed-16384.json.gz"
SOURCE_SHA = "9c186d1900fcd737401daba281ec741ea371defde181f1bb164b68cbb8f87d3f"


def selected(positions, labels, s):
    pairs = set()
    for v in labels:
        if 0 < v < s:
            for a in positions[v]:
                for b in positions[s-v]:
                    if a != b:
                        pairs.add((min(a,b), max(a,b)))
    return pairs


def buckets(pairs, first):
    counts = Counter()
    for a,b in pairs:
        counts["old" if b <= first else "bridge" if a <= first else "new_new"] += 1
    return counts


def run():
    raw = gzip.decompress(SEED.read_bytes())
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA
    terms = json.loads(raw)["prefix"]
    positions = defaultdict(list)
    rows = defaultdict(set)
    arrival = {}
    stats = Counter()
    details = {}
    totals = Counter()
    for i,s in enumerate(terms, 1):
        p = terms[i-2] if i>1 else None
        if i>1 and s>47:
            if not positions[s]:
                arrival[s] = (i, p, frozenset(rows[p]))
            elif i>=65 and len(positions[s]) == 1:
                j, u, anchored = arrival[s]
                a = selected(positions, anchored, s)
                b = selected(positions, rows[p], s)
                union = a | b
                parts = buckets(union, j)
                totals.update(parts)
                good = len(union) >= 2
                strict = good and max(len(a), len(b)) < 2 and p != u
                after = strict and parts["old"] < 2
                incoming = selected(positions, rows[terms[i-3]], s) | b
                flags = {"arrivals": True, "first_parent_passes": len(a)>=2,
                         "return_parent_passes": len(b)>=2, "union_passes": good, "union_fails": not good,
                         "first_parent_prebirth_passes": sum(y<=j for x,y in a)>=2,
                         "first_row_acquires_pair_after_anchor": any(y>j for x,y in a),
                         "old_only_passes": parts["old"]>=2, "new_birth_essential": good and parts["old"]<2,
                         "distinct_parents_both_fail_then_union_passes": strict,
                         "strict_gain_requires_new_birth": after, "same_supplier": p==u,
                         "rescues_previous_round_failed": good and len(incoming)<2,
                         "loses_previous_round_passed": not good and len(incoming)>=2}
                for key, truth in flags.items():
                    stats[key] += truth
                for key in ["union_fails","distinct_parents_both_fail_then_union_passes",
                            "strict_gain_requires_new_birth","new_birth_essential","rescues_previous_round_failed"]:
                    if flags[key] and key not in details:
                        # Crosscheck using literal distinct positions for these few retained examples.
                        literal_pairs={(x+1,y+1) for x,y in combinations(range(i-1), 2)
                                       if terms[x]>0 and terms[y]>0 and terms[x]+terms[y]==s}
                        assert a == {pair for pair in literal_pairs if any(terms[h-1] in anchored for h in pair)}
                        assert b == {pair for pair in literal_pairs if any(terms[h-1] in rows[p] for h in pair)}
                        details[key]={"first":j,"second":i,"s":s,"first_parent":u,"second_parent":p,
                                      "first_row":sorted(a),"second_row":sorted(b),"births":parts,
                                      "literal_at_first":sum(y<=j for x,y in literal_pairs),
                                      "literal_before_return":len(literal_pairs)}
        positions[s].append(i)
        if p is not None:
            rows[p].add(s)
    assert stats["arrivals"] == 4772
    assert sum(totals.values()) == totals['old']+totals['bridge']+totals['new_new']
    # A midpoint needs two distinct positions. The later endpoint sets the birth time.
    assert buckets({(1,2),(2,3),(3,4)},2)=={"old":1,"bridge":1,"new_new":1}
    points = defaultdict(list, {2:[3,4],6:[2,5]})
    assert selected(points, {2}, 4)=={(3,4)}
    assert selected(points, {2,6}, 8)=={(2,3),(2,4),(3,5),(4,5)}
    return {"seed_sha256":SOURCE_SHA,"rule_counts":stats,"birth_totals_within_distinct_targets":totals,
            "examples":details}


if __name__ == "__main__":
    print(json.dumps(run(), indent=2, sort_keys=True))
