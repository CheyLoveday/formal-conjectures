"""Check A399995 at first-visit epochs and test joint constraints on new parents.

Usage: python3 first_arrivals.py IRVINE.gz [CONTINUATION ...] [--ntt]
Input tables have consecutive one-based index/value rows, plain text or gzip.
GMP exact integer packing and the optional independent modular transform both
use NumPy. The modular verifier can run without gmpy2.
"""

import argparse
from collections import Counter, defaultdict
from functools import lru_cache
import gzip
import hashlib
import itertools
import json
from pathlib import Path

import numpy as np


TABLE_HASH = "ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b"
PRIME = 998244353


def require(ok, message):
    if not ok:
        raise ValueError(message)


def read_table(path):
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "rt") as f:
        return np.loadtxt(f, dtype=np.int64, ndmin=2)


def transform(vec, inverse):
    """Decimation in frequency forward; decimation in time inverse."""
    n = len(vec)
    length = 2 if inverse else n
    while length <= n if inverse else length >= 2:
        half = length // 2
        root = pow(3, (PRIME - 1) // length, PRIME)
        if inverse:
            root = pow(root, -1, PRIME)
        powers = np.ones(half, dtype=np.int64)
        i = 1
        while i < half:
            powers[i : 2 * i] = powers[:i] * pow(root, i, PRIME) % PRIME
            i *= 2
        block = vec.reshape(-1, length)
        a = block[:, :half].copy()
        b = block[:, half:]
        if inverse:
            b = b * powers % PRIME
            block[:, :half] = (a + b) % PRIME
            block[:, half:] = (a - b) % PRIME
            length *= 2
        else:
            block[:, :half] = (a + b) % PRIME
            block[:, half:] = (a - b) * powers % PRIME
            length //= 2
    if inverse:
        vec[:] = vec * pow(n, -1, PRIME) % PRIME


def pair_spectrum(hist, modular):
    count = 2 * len(hist) - 1
    energy = sum(int(n) ** 2 for n in hist)
    if modular:
        size = 1 << (count - 1).bit_length()
        require((PRIME - 1) % size == 0 and energy < PRIME, "NTT range")
        vec = np.zeros(size, dtype=np.int64)
        vec[: len(hist)] = hist
        transform(vec, False)
        vec = vec * vec % PRIME
        transform(vec, True)
        ordered = vec[:count]
    else:
        import gmpy2

        require(energy < 2**32, "base too small for coefficient bound")
        num = gmpy2.mpz.from_bytes(hist.astype("<u4").tobytes(), "little")
        square = (num * num).to_bytes(4 * count, "little")
        ordered = np.frombuffer(square, dtype="<u4").astype(np.int64)
    ordered[::2] -= hist
    n = int(hist.sum())
    require(
        int(ordered.sum()) == n * (n - 1)
        and np.all(ordered >= 0)
        and np.all(ordered % 2 == 0),
        "diagonal or mass",
    )
    return ordered // 2


def joint_constraint(word, b, parents, children, h):
    """Necessary constraint from a shared prefix, common deadline and trajectories."""
    base = Counter(word[:b])
    require(
        base[0] == 2
        and len(set(parents)) == len(parents)
        and all(y > 0 and y not in base for y in parents),
        "parent premise",
    )
    positive = [v for v in word[:b] if v > 0]
    pair = Counter(a + c for a, c in itertools.combinations(positive, 2))
    capacity = defaultdict(int)
    for y in parents:
        for a, multiplicity in base.items():
            if 0 < a < y:
                capacity[y - a] += multiplicity
    peak = max(capacity.values(), default=0)
    deltas = [v - 2 - pair[y] for y, v in zip(parents, children, strict=True)]
    bound = h * peak + h * (h - 1) // 2
    return {
        "deficits": deltas,
        "joint_upper": bound,
        "peak": peak,
        "passes": min(deltas) >= 0 and sum(deltas) <= bound,
    }


def controls(word, modular):
    for sample in ([0, 0, 1, 2, 2, 4], [0, 0, 2, 2, 2, 6], [0, 0, 3, 5, 5, 8]):
        a = pair_spectrum(np.bincount(sample), modular)
        direct = Counter(x + y for x, y in itertools.combinations(sample, 2))
        require(all(int(v) == direct[i] for i, v in enumerate(a)), "literal pairs")
    # Reconstruct the seed from the recurrence, independent of the supplied rows.
    seed = [0]
    while len(seed) < 240:
        last = seed[-1]
        seed.append(sum(a + c == last for a, c in itertools.combinations(seed, 2)))
    require(word[:240].tolist() == seed, "first-birth replay")
    accepted = 0
    duplicate_groups = 0
    first_duplicate = None
    for b in (16, 32, 48, 64, 80, 96, 112, 128):
        first = {}
        for i, y in enumerate(seed[b : b + 32], b):
            if y not in seed[:b] and y not in first:
                first[y] = (i + 1, seed[i + 1])
        child_groups = defaultdict(list)
        for y, (idx, child) in first.items():
            child_groups[child].append(y)
        for child, ys in child_groups.items():
            h = max(first[y][0] for y in ys) - b - 1
            check = joint_constraint(seed, b, ys, [child] * len(ys), h)
            require(check["passes"], "genuine cohort failed")
            accepted += 1
            if len(ys) >= 2:
                duplicate_groups += 1
                if first_duplicate is None:
                    first_duplicate = dict(b=b, h=h, parents=ys, child=child, **check)
    # Three hypothetical first parents, tested against the *same* genuine prefix.
    ys = [111, 211, 311]
    h = 7
    proposed = [25, 25, 25]
    alone = [joint_constraint(seed, 64, [y], [v], h) for y, v in zip(ys, proposed)]
    cohort = joint_constraint(seed, 64, ys, proposed, h)
    require(all(r["passes"] for r in alone) and not cohort["passes"], "joint control")
    # An exact first departure at 63 uses only earlier positive summands.
    positive = [v for v in seed[:82] if v > 0]
    require(
        seed[81:83] == [63, 52]
        and sum(a + c == 63 for a, c in itertools.combinations(positive, 2)) == 50,
        "first-departure mutation",
    )
    return {
        "first_departure_63": 52,
        "first_departure_49_rejected": True,
        "genuine_cohorts": accepted,
        "genuine_repeated_child_cohorts": duplicate_groups,
        "first_repeated_child_cohort": first_duplicate,
        "joint_adverse": dict(
            checkpoint=64,
            parents=ys,
            children=proposed,
            h=h,
            individual_upper=[r["joint_upper"] for r in alone],
            **cohort,
        ),
    }


def build(word, modular):
    birth = np.zeros(len(word), dtype=np.int64)
    birth[np.unique(word, return_index=True)[1]] = 1
    distinct = np.cumsum(birth) - 1

    @lru_cache(maxsize=3)
    def max_pair(t):
        pairs = pair_spectrum(np.bincount(word[:t]), modular)
        s = int(pairs.argmax())
        return int(pairs[s]), s

    rows = []
    lo = 64
    while lo <= len(word):
        d = int(distinct[lo - 1])
        hi = max(lo, int(np.searchsorted(distinct, max(d + 1, 5 * d // 4))))
        while True:
            q, s = max_pair(hi)
            margin = 2 * d - q
            if margin >= 15 or lo == hi:
                break
            hi = (lo + hi) // 2
        require(
            margin >= 15, "strong all-sum condition failed; inspect source and record"
        )
        rows.append([lo, hi, d, s, q, margin])
        lo = hi + 1
    require(
        rows[0][0] == 64
        and rows[-1][1] == len(word)
        and all(a[1] + 1 == b[0] for a, b in zip(rows, rows[1:])),
        "interval coverage",
    )
    return {
        "from": 64,
        "through": len(word),
        "epochs": len(rows),
        "minimum_certified_margin": min(r[-1] for r in rows),
        "columns": [
            "first_t",
            "last_t",
            "D_first",
            "maximizing_sum_at_last",
            "maximum_Q_at_last",
            "2D_first_minus_max_Q_last",
        ],
        "epoch_certificates": rows,
        "first_visit_controls": controls(word, modular),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("table", type=Path)
    parser.add_argument("continuations", type=Path, nargs="*")
    parser.add_argument("--ntt", action="store_true")
    args = parser.parse_args()
    require(
        hashlib.sha256(args.table.read_bytes()).hexdigest() == TABLE_HASH, "Irvine hash"
    )
    data = np.concatenate([read_table(p) for p in [args.table, *args.continuations]])
    require(
        data.shape[1] == 2
        and np.array_equal(data[:, 0], np.arange(1, len(data) + 1))
        and np.all(data[:, 1] >= 0),
        "input indices/values",
    )
    print(json.dumps(build(data[:, 1], args.ntt), indent=2))


if __name__ == "__main__":
    main()
