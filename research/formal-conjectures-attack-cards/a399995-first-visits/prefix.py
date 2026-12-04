"""Load the frozen official prefix and export its exact unordered pair counts."""

import gzip
import hashlib
import sys
from pathlib import Path

import numpy as np

from first_arrivals import TABLE_HASH, pair_spectrum


def load_terms(path):
    if hashlib.sha256(path.read_bytes()).hexdigest() != TABLE_HASH:
        raise ValueError("unexpected Irvine table")
    with gzip.open(path, "rt") as stream:
        data = np.loadtxt(stream, dtype=np.int64)
    if not np.array_equal(data[:, 0], np.arange(1, 1_000_001)):
        raise ValueError("invalid official positions")
    return data[:, 1]


if __name__ == "__main__":
    terms = load_terms(Path(sys.argv[1]))
    counts = np.bincount(terms)
    pairs = pair_spectrum(counts, False)
    if pairs.sum() != len(terms) * (len(terms) - 1) // 2:
        raise ValueError("wrong pair mass")
    # Portable text input for the independent native producer.
    with Path(sys.argv[2]).open("w") as out:
        print(len(terms), terms[-1], len(counts), len(pairs), file=out)
        np.savetxt(out, counts, fmt="%d")
        np.savetxt(out, pairs, fmt="%d")
