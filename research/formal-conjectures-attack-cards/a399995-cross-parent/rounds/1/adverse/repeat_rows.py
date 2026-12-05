"""Matched relaxed words with complete exact rows for arbitrarily many repeated suppliers."""
from collections import Counter, defaultdict
from itertools import combinations
import json


def count(c, target):
    ordered = sum(n * c[target - v] for v, n in c.items())
    diagonal = c[target // 2] if target % 2 == 0 else 0
    return (ordered - diagonal) // 2


def prefix(n):
    w = [0]
    c = Counter(w)
    while len(w) < n:
        y = count(c, w[-1])
        c[y] += 1
        w.append(y)
    return w


def check(base, k, low_at_top, positions):
    assert k >= 0 and low_at_top in (1, 7)
    c = Counter(base)
    assert [c[v] for v in (0, 1, 2, 5)] == [2, 1, 2, 0]
    b = max(12, max(base) + 1)
    h = 2 * (b + 1)
    M = 4 * (k + 2) * (b + 1)
    s = 2 * M + 1
    p = [M - (k-i)*h for i in range(k+1)]
    final_children = p[1:] + [s]
    first_children = [z-2 for z in final_children]
    c[b] = 1
    c[s-1], c[s-5] = low_at_top, 8-low_at_top
    for i, x in enumerate(p):
        c[x-b] = first_children[i] - 2 - (2 if i else 0)
    assert not set(p) & set(c) and min(c.values()) > 0
    rows = defaultdict(list)
    literal = base + sorted((c - Counter(base)).elements()) if positions else None

    def append(z):
        c[z] += 1
        if literal is not None:
            literal.append(z)

    for x, z in zip(p, first_children):
        append(x)
        assert count(c, x) == z
        rows[x].append(z)
        append(z)
    for x, z in zip(p, final_children):
        append(x)
        assert count(c, x) == z and c[x] == 2 and 2*x <= s
        rows[x].append(z)
    assert max(c) < s and all(c[x] == 2 for x in p)
    positive = []
    for x in c:
        y = s - x
        if 0 < x < y and c[y]:
            positive.append([x, y, c[x] * c[y]])
    assert sorted(positive) == [[1, s-1, low_at_top], [2, s-2, 2]]
    direct = []
    if literal is not None:
        indexed = [(i,x) for i,x in enumerate(literal,1) if x in (1,2,s-1,s-2)]
        direct = [[i,j] for (i,x),(j,y) in combinations(indexed,2) if x+y == s]
        assert len(direct) == low_at_top+2
    profile = Counter(c.values())
    append(s)
    assert count(c,s) == 4+low_at_top
    return {"seed_length":len(base), "depth":k, "target":s, "exact_rows":dict(rows),
            "positive_slots":sorted(positive), "child":count(c,s),
            "witness_positions":direct}, profile


def main():
    results = []
    for n, k in [(10,0), (64,2), (512,6), (16384,12)]:
        base = prefix(n) if n < 16384 else read_seed()
        a, pa = check(base, k, 1, n == 10)
        b, pb = check(base, k, 7, n == 10)
        assert pa == pb and a["exact_rows"] == b["exact_rows"]
        results.append({"bad":a, "safe_child":b["child"], "profile_matched":True})
    print(json.dumps(results, indent=2))


def read_seed():
    import gzip
    from pathlib import Path
    source = Path(__file__).resolve().parents[3] / "inputs" / "seed-16384.json.gz"
    return json.loads(gzip.decompress(source.read_bytes()))["prefix"]


if __name__ == "__main__":
    main()
