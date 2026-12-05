"""Replay the matched 2- and 3-row histories by counting pairs of prefix positions."""
from collections import Counter
from itertools import combinations
import json


def seed():
    seq = [0, 0, 1]
    while len(seq) < 66:
        seq.append(sum(a + b == seq[-1] for a, b in combinations(seq, 2)))
    assert seq[63:] == [46, 44, 48] and max(seq) == 48
    assert seq.count(1) == 1 and seq.count(2) == 2 and seq.count(3) == 1
    return seq


def pair_count(seq, n, target):
    seen = Counter()
    pairs = 0
    for value in seq[:n]:
        pairs += seen[target - value]
        seen[value] += 1
    return pairs


def branch(a, b, top_count):
    assert a >= 53 and a % 2 == 1 and b >= a + 4 and top_count in (3, 9)
    seq = seed()
    seq.extend([a + 2] * top_count)
    seq.extend([a - 2] * (12 - top_count))
    for j in range(2, b):
        seq.extend([3, 2 * j + 2])
    for r in range(3, a + 1):
        seq.extend([2, 2 * r])
    s = 2 * b + a
    seq.extend([3, s, top_count + 2])
    before_s = seq[:-2]
    assert max(before_s) == 2 * b and s not in before_s
    assert before_s.count(2 * b - 2) == 1
    assert before_s.count(2 * b + 2) == 0
    assert before_s.count(2) == a and before_s.count(3) == b
    assert not ({5, 9} & set(before_s))
    low_checked = Counter()
    failed = None
    for n in range(1, len(seq)):
        x, y = seq[n - 1:n + 1]
        expected = pair_count(seq, n, x)
        if x in (2, 3):
            assert expected == y
            low_checked[x] += 1
        if expected != y and failed is None:
            failed = dict(departure=n, parent=x, proposed=y, required=expected)
    assert failed == dict(departure=66, parent=48, proposed=a + 2, required=46)
    pairs = [(i, j) for i, x in enumerate(before_s, 1)
             for j, y in enumerate(before_s, 1) if i < j and x + y == s]
    assert len(pairs) == top_count
    assert {(min(before_s[i-1], before_s[j-1]), max(before_s[i-1], before_s[j-1]))
            for i, j in pairs} == {(a + 2, 2*b - 2)}
    assert pair_count(seq, len(seq) - 1, s) == seq[-1]
    profile = Counter(Counter(before_s).values())
    summary = {'new_record': s, 'first_unmatched_edge': failed,
               'verified_departures': dict(sorted(low_checked.items())),
               'before_record_length': len(before_s),
               'position_pairs': pairs, 'next': seq[-1]}
    return dict(profile), set(before_s), summary


def main():
    cases = []
    for a, b in [(53, 61), (55, 120), (103, 170)]:
        p, support, h = branch(a, b, 3)
        q, same_support, k = branch(a, b, 9)
        assert p == q and support == same_support
        cases.append({'A': a, 'B': b, 'hazard': h, 'mate': k})
    print(json.dumps(cases, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
