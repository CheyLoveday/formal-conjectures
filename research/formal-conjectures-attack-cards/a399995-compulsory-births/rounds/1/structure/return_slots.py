"""Check exact occupancy tests for the one positive pair at a dangerous return."""
import json
from collections import Counter
from itertools import combinations, combinations_with_replacement


def literal(xs, s):
    return sum(x > 0 and y > 0 and x + y == s for x, y in combinations(xs, 2))


def occupied(xs, s):
    c = Counter(xs)
    result = []
    for u in range(1, (s+1)//2):
        if c[u] and c[s-u]:
            result.append((u, s-u, c[u]*c[s-u]))
    if s % 2 == 0 and c[s//2] >= 2:
        m = c[s//2]
        result.append((s//2, s//2, m*(m-1)//2))
    return result


def main():
    cases = first_zero = first_one = 0
    for s in range(2, 11):
        labels = tuple(range(1, min(s, 5)+1))
        for length in range(4):
            for old in combinations_with_replacement(labels, length):
                frozen = literal(old, s)
                if frozen > 1:
                    continue
                for n in range(3):
                    for block in combinations_with_replacement(labels, n):
                        whole = literal((*old, *block), s)
                        slots = occupied((*old, *block), s)
                        assert (whole == 1) == (len(slots) == 1 and slots[0][2] == 1)
                        if frozen == 1:
                            allowed = all(u >= s or s-u not in old for u in block)
                            allowed = allowed and literal(block, s) == 0
                            assert (whole == 1) == allowed
                            first_one += whole == 1
                        else:
                            first_zero += whole == 1
                        cases += 1
    # Midpoints require two distinct positions and cannot be revisited afterwards.
    assert occupied([7], 14)==[] and occupied([7,7], 14)==[(7,7,1)]
    assert literal([7,7,7], 14)==3
    print(json.dumps(dict(checked=cases, accepted_from_zero=first_zero,
                          accepted_from_one=first_one), indent=2))


if __name__ == '__main__':
    main()
