"""Check the prefix histogram by modular convolution, then generate the certified tail."""
import gzip
import hashlib
import json
import sys
from collections import Counter
from pathlib import Path

import numpy as np

from shield import TABLE, check

PRIME = 998244353
GENERATOR = 3


def transform(values, inverse):
    """Radix-two transform in F_p. Products fit signed 64-bit integers."""
    size = len(values)
    indices = np.arange(size)
    reverse = np.zeros(size, dtype=np.int64)
    for bit in range(size.bit_length() - 1):
        reverse = (reverse << 1) | ((indices >> bit) & 1)
    data = values[reverse]
    length = 2
    while length <= size:
        half = length // 2
        root = pow(GENERATOR, (PRIME-1)//length, PRIME)
        if inverse:
            root = pow(root, -1, PRIME)
        # Double the list of successive powers in each step.
        powers = np.ones(half, dtype=np.int64)
        filled = 1
        while filled < half:
            powers[filled:2*filled] = powers[:filled] * pow(root, filled, PRIME) % PRIME
            filled *= 2
        blocks = data.reshape(-1, length)
        left = blocks[:, :half].copy()
        right = blocks[:, half:] * powers % PRIME
        blocks[:, :half] = (left + right) % PRIME
        blocks[:, half:] = (left - right) % PRIME
        length *= 2
    return data * pow(size, -1, PRIME) % PRIME if inverse else data


def main(path, output=None):
    check(hashlib.sha256(path.read_bytes()).hexdigest() == TABLE, "wrong table")
    c = Counter()
    n = 0
    with gzip.open(path, "rt") as stream:
        for line in stream:
            if not line.strip() or line.startswith("#"):
                continue
            i, last = map(int, line.split())
            n += 1
            check(i == n and last >= 0, "invalid input")
            c[last] += 1
    count = 2 * max(c) + 1
    size = 1 << (count-1).bit_length()
    check(n == 1_000_000 and (PRIME-1) % size == 0, "unsupported transform")
    check(sum(v*v for v in c.values()) < PRIME, "coefficient may wrap")
    counts = np.zeros(size, dtype=np.int64)
    for u, k in c.items():
        counts[u] = k
    spectrum = transform(counts, False)
    ordered = transform(spectrum * spectrum % PRIME, True)[:count]
    ordered[::2] -= counts[:len(ordered[::2])]
    check(np.all(ordered >= 0) and np.all(ordered % 2 == 0), "diagonal control")
    old = ordered // 2
    check((int(old.max()), int(old.argmax()), int(np.flatnonzero(old[10:] < 8)[0])+10)
          == (709648,706459,1415502), "frontier disagrees")
    check(int(old.sum()) == n*(n-1)//2, "lost pairs")
    later = Counter()
    tail = []
    for _ in range(2336):
        cross = sum(k*c[last-u] for u,k in later.items() if u <= last)
        both = sum(k*later[last-u] for u,k in later.items() if u < last-u)
        if last % 2 == 0:
            m = later[last//2]
            both += m*(m-1)//2
        last = (int(old[last]) if last < count else 0) + cross + both
        later[last] += 1
        tail.append(last)
    rows = "".join(f"{i} {v}\n" for i,v in enumerate(tail,n+1)).encode()
    digest = hashlib.sha256(rows).hexdigest()
    check(digest == "d599dec938ca3448c4b8d4f0a7251a038bb777b73b3403ef37c1531b407e7aee",
          "tail digest disagrees")
    if output is not None:
        output.write_bytes(rows)
    print(json.dumps({"start":n+1,"end":n+len(tail),"first":tail[0],"last":tail[-1],
                      "minimum":min(tail),"maximum":max(tail),"rows_sha256":digest},
                     sort_keys=True))


if __name__ == "__main__":
    main(*map(Path, sys.argv[1:]))
