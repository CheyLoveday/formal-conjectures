"""Check the even-output frontier for a dangerous arrival supplied by 3."""
import argparse
import gzip
import hashlib
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
EXPECTED = (
    "ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b",
    "056aa4dd5f6ee3bac55f6eb8b8156ff7891602b6ab4a6fc3583974a761c8e91c",
)


def odd_anchors(paths):
    top = []
    index = 0
    for path, digest, end in zip(paths, EXPECTED, (1_000_000, 1_500_000)):
        if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
            raise ValueError("changed source")
        with gzip.open(path, "rt") as stream:
            for line in stream:
                if not line.strip() or line.startswith("#"):
                    continue
                position, value = map(int, line.split())
                if position != index + 1 or value < 0:
                    raise ValueError("malformed sequence")
                index = position
                if value % 2 and (len(top) < 4 or value > top[-1][0]):
                    top = sorted([*top, (value, position)], reverse=True)[:4]
        if index != end:
            raise ValueError("incomplete sequence")
    return top


def even_pairs(m, k):
    return max(0, (k-1)//2 - max(1, k-m) + 1)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("irvine", type=Path)
    parser.add_argument("continuation", type=Path)
    args = parser.parse_args()
    anchors = odd_anchors((args.irvine, args.continuation))
    controls = 0
    for m in range(1, 20):
        for k in range(2, 2*m+4):
            literal = sum(a+b == k for a in range(1, m+1) for b in range(a+1, m+1))
            assert literal == even_pairs(m, k)
            controls += 1
    old = HERE.parents[2] / "a399995-governed-rounds/rounds/3/three-row.json"
    prior = json.loads(old.read_text())
    results = {}
    for rank, q in (("first_visit", 3), ("second_visit", 1)):
        m = prior[rank]["stages"][-1]["minimum_total_visits_to_2"]
        min_odd_m = m + (m % 2 == 0)
        min_even_m = m + m % 2
        assert anchors[0][0] < prior[rank]["minimum_hazardous_parent"]
        results[rank] = {
            "odd_start": 2 * min_odd_m + anchors[q][0] + 2,
            "even_start": 4 * min_even_m - 4*q,
            "old_min_visits_to_two": m,
            "positive_pair_budget": q,
        }
        k = results[rank]["even_start"] // 2
        assert even_pairs(min_even_m, k-1) == q+1 and even_pairs(min_even_m, k) == q
    assert 1135*1136//2 == 644680 < 644854
    print(json.dumps(dict(odd_anchors=anchors, even_controls=controls, bounds=results), indent=2))


if __name__ == "__main__":
    main()
