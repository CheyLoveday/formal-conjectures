"""Independently bound the number of separated reflected offsets at a fixed pair budget."""
import argparse
import gzip
import hashlib
import json
from pathlib import Path

DIGESTS = ['ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b',
           '056aa4dd5f6ee3bac55f6eb8b8156ff7891602b6ab4a6fc3583974a761c8e91c']


def counts(paths):
    frequency = bytearray(1063288)
    count = 0
    for path, digest, end in zip(paths, DIGESTS, [1_000_000, 1_500_000]):
        assert hashlib.sha256(path.read_bytes()).hexdigest() == digest
        with gzip.open(path, 'rb') as stream:
            for line in stream:
                if not line.strip() or line.lstrip().startswith(b'#'):
                    continue
                i, x = map(int, line.split())
                count += 1
                assert i == count and 0 <= x < len(frequency)
                frequency[x] = min(4, frequency[x] + 1)
        assert count == end
    assert frequency[2] == 2 and frequency[3] == 1
    assert all(frequency[d] for d in [1, 3, 7, 11, 2, 4, 6, 8])
    return frequency


def allowed(frequency, height, q, twos):
    # For each budget, separate the best choices in [2,d-2] and [2,d-1].
    older = [0] * (q + 1)
    prior = older.copy()
    for d in range(2, height + 1):
        cost = frequency[d]
        if 6 <= d <= 2 * twos and d % 2 == 0:
            # The (d/2)-th 2 had not yet appeared in the frozen table.
            cost += 1
        best = prior.copy()
        for budget in range(cost, q + 1):
            best[budget] = max(best[budget], 1 + older[budget - cost])
        older, prior = prior, best
    return prior[q]


def result(frequency, floor, q):
    height = (floor - 1) // 2
    twos = 2
    stages = []
    while True:
        capacity = allowed(frequency, height, q, twos)
        children = capacity + 1
        assert 4 * children < floor
        bound = max(twos, 2 + (height + 1) - 2 * children)
        stages.append({'lower_twos_before': twos, 'weighted_capacity': capacity,
                       'forced_earlier_children': children, 'lower_twos_after': bound})
        if twos == bound or 2 * twos >= height:
            return stages
        twos = bound


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('irvine', type=Path)
    parser.add_argument('continuation', type=Path)
    args = parser.parse_args()
    frequency = counts([args.irvine, args.continuation])
    print(json.dumps({'first': result(frequency, 2123334, 3),
                      'second': result(frequency, 2123674, 1)}, indent=2))


if __name__ == '__main__':
    main()
