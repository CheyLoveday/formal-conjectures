"""Exact exposed-sum controls. Run with Python 3 and no external inputs."""
from collections import Counter, defaultdict
from itertools import combinations, product
import json
from pathlib import Path


def totals(values, positive=False):
    return Counter(a + b for a, b in combinations(values, 2)
                   if not positive or (a > 0 and b > 0))


def exposed(counts, s):
    m = max((v for v in counts if counts[v]), default=0)
    if not s > m:
        raise ValueError("Every positive support label must be strictly below the tested sum.")
    d = sum(v > 0 and n > 0 for v, n in counts.items())
    complete = empty = extra = 0
    for u in range(1, (s + 1) // 2):
        l, r = counts[u], counts[s - u]
        complete += l > 0 and r > 0
        empty += l == r == 0
        extra += max(0, l*r - 1)
    missing_midpoint = int(s % 2 == 0 and counts[s//2] == 0)
    mid = counts[s//2] if s % 2 == 0 else 0
    diagonal = mid * (mid - 1) // 2
    support = d - s//2
    assert support + empty + missing_midpoint == complete
    return {"support": support, "empty_unequal": empty,
            "missing_midpoint": missing_midpoint, "complete_unequal": complete,
            "extra": extra, "midpoint_pairs": diagonal,
            "positive_pairs": complete + extra + diagonal}


def family(m, modified):
    c = Counter({v: 2 for v in range(m + 1)})
    for v in [1, 3, 7, m]:
        c[v] = 1
    c[5] = c[9] = 0
    c[6] = 4
    for v in [13, 22, 26, 27, m - 1, m - 3]:
        c[v] = 3
    if modified:
        c[m - 1] = 9
        for d in (2, 3, 4):
            c[m - d] = 1
    return c


def seed(n):
    seq = [0]
    while len(seq) < n:
        seq.append(totals(seq)[seq[-1]])
    return seq


def family_test(m, modified):
    c = family(m, modified)
    base = seed(64)
    rest = c.copy()
    rest.subtract(base + [m])
    assert min(rest.values()) >= 0
    h = base + sorted(rest.elements()) + [m]
    assert Counter(h) == c
    all_counts = totals(h)
    ps = totals(h, positive=True)
    w = all_counts[m]
    child = totals(h + [w])[w]
    assert (w, child) == (2*m - 1, 11 if modified else 5)
    rows = {s: exposed(c,s) for s in range(m + 1, w + 1)}
    assert all(ps[s] == r["positive_pairs"] for s, r in rows.items())
    if modified:
        for s, row in rows.items():
            u0 = (s - 1)//2
            products = [c[u]*c[s-u] for u in range(max(1, u0 - 7), u0 + 1)]
            bound = (row["midpoint_pairs"] + sum(max(0, p-1) for p in products)
                     + max(0, row["support"], sum(p > 0 for p in products)))
            assert 8 <= bound <= ps[s]
    result = {"M": m, "modified": modified, "D": sum(n > 0 and v > 0 for v,n in c.items()),
              "record": w, "next": child, "interval": [m + 1, w],
              "minimum_positive_pairs_on_interval": min(ps[s] for s in rows),
              "sums_with_at_most_three": [s for s in rows if ps[s] <= 3]}
    if m == 100 and modified:
        positions = {u: [i for i,v in enumerate(h, 1) if v == u] for u in [91,92]}
        pairs = list(product(positions[91],positions[92]))
        assert len(pairs) == 4 and all(h[i-1]+h[j-1] == 183 and i != j for i,j in pairs)
        f = rows[183]
        assert f["support"] == 7 and len(pairs) - 1 + f["support"] == 10
        result.update(target183=f, positions183=pairs, hybrid_bound183=10)
    return result


def matched_family(m):
    """Swap the heights at m-3 and m-1, preserving every frequency moment."""
    rows = []
    for narrow in (True, False):
        c = family(m, False)
        c[m-1], c[m-3] = (3, 9) if narrow else (9, 3)
        for j in (2, 4, 8):
            c[m-j] = 1
        base = seed(64)
        rest = c.copy()
        rest.subtract(base + [m])
        assert min(rest.values()) >= 0
        h = base + sorted(rest.elements()) + [m]
        pos = totals(h, positive=True)
        w = totals(h)[m]
        after = totals(h + [w])[w]
        assert (w, after) == (2*m-1, 5 if narrow else 11)
        interval = range(m+1, w+1)
        if not narrow:
            assert min(pos[v] for v in interval) >= 8
        rows.append({"high_at_m_minus_1": c[m-1], "high_at_m_minus_3": c[m-3],
                     "positive_frequency_profile": dict(sorted(Counter(n for v,n in c.items() if v>0 and n).items())),
                     "length": len(h), "energy": sum(n*n for n in c.values()), "record": w,
                     "next": after, "minimum_positive_pairs": min(pos[v] for v in interval)})
    assert rows[0]["positive_frequency_profile"] == rows[1]["positive_frequency_profile"]
    return {"M": m, "rows": rows}


def small_box():
    histograms = cases = 0
    tags = Counter()
    matches = defaultdict(dict)
    for tail in product(range(4), repeat=6):
        c = Counter({0: 2, **dict(enumerate(tail, 1))})
        h = list(c.elements())
        m = max(h)
        positive = totals(h, positive=True)
        all_counts = totals(h)
        d = sum(n > 0 for n in tail)
        for s in range(m + 1, 2*m + 3):
            r = exposed(c, s)
            assert r["positive_pairs"] == positive[s]
            tags["odd" if s%2 else "even"] += 1
            for tag in ("empty_unequal", "extra", "missing_midpoint", "midpoint_pairs"):
                if r[tag]:
                    tags[tag] += 1
            cases += 1
        histograms += 1
        if not m or c[1] == 0 or c[5] > 0:
            continue
        w = all_counts[m]
        if w <= m or 2*d-w >= 7 or w in (5,9):
            continue
        out = 2 + positive[w]
        if out == 5 or (out >= 6 and min(positive[s] for s in range(m+1,w+1)) >= 4):
            key = (m, d, w, len(h), sum(n*n for n in c.values()))
            matches[key].setdefault("hazard" if out == 5 else "safe", (tail, out))
    both = [(key, group) for key, group in matches.items() if len(group) == 2]
    witness = min(both, default=None)
    return {"histograms":histograms,"exposed_targets":cases,"nonzero_and_parity_counts":tags,
            "matched_record_cases_with_length_and_energy":len(both),"first_matched":witness}


def boundary():
    # The midpoint exists but has only one position; self-pairing is forbidden.
    c = Counter({0:2, 2:1})
    one = exposed(c,4)
    c[2] = 2
    two = exposed(c,4)
    assert (one["midpoint_pairs"],two["midpoint_pairs"]) == (0,1)
    missing = exposed(Counter({0:2,1:1}),4)
    assert missing["missing_midpoint"] == 1
    # Appending w creates its two zero-pairs only when exactly two zeros exist.
    a = [0,0,1,2]
    after = [totals([0]*z + a[2:] + [3])[3] for z in (0,1,2,3)]
    assert after == [1,2,3,4]
    # Naively adding all first positional realizations twice can overstate the total.
    h = [0,0] + list(range(1,11))
    overlap = exposed(Counter(h),11)
    assert overlap["positive_pairs"] == 5 and overlap["support"] == 5
    return {"one_midpoint":one,"duplicated_midpoint":two,"missing_midpoint":missing,
            "sum3_after_insertion_by_zero_count_0_to_3":after,
            "overlap_counted_twice":10,"overlap_literal":totals(h)[11]}


if __name__ == "__main__":
    result = {"histogram_box":small_box(), "boundary_controls":boundary(),
              "matched_families":[matched_family(m) for m in (100,102,222)],
              "relaxed_cases":[family_test(m,mod) for m in (100,102,222) for mod in (False,True)]}
    print(json.dumps(result,indent=2,sort_keys=True))
