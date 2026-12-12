"""Literal residue-pair checks, given the producer's exact trace forms."""

from collections import Counter
from functools import lru_cache
from hashlib import sha256
import json

from mixed import cover

PLACES = [(2, 8), (3, 9), (5, 5), (7, 7), (11, 11), (13, 13), (17, 17), (19, 19)]
TRACE = [(3, 9), (7, 7), (13, 13), (19, 19)]


def digest(obj):
    return sha256(json.dumps(obj, separators=(",", ":")).encode()).hexdigest()


@lru_cache(None)
def source(B, c, a):
    for p, m in PLACES:
        for h in range(m):
            H = c * h * h * h
            if p == 2 and ((a == 1 and H % 2 == 0) or (a == 2 and H % 8)):
                continue
            if c % p == 0 and h % p:
                continue
            if any(
                (H - B * u * u) % m == 1 and (B % p or u % p == 0) for u in range(m)
            ):
                break
        else:
            return "source_mod_" + str(p)


@lru_cache(None)
def represented(m, A, D, E, F, rhs):
    return any(
        (A * x * x * x + D * x * x * y + E * x * y * y + F * y * y * y) % m == rhs
        for x in range(m)
        for y in range(m)
    )


def reason(B, c, a, T, U):
    bad = source(B, c, a)
    if bad:
        return bad
    for p, m in TRACE:
        if not represented(m, *(u % m for u in T), 2 // a):
            return "trace_mod_" + str(p)
    return "keep"


def audit(cases):
    labels = [reason(*r) for r in cases]
    selected = [r for r, k in zip(cases, labels, strict=True) if k == "keep"]
    return {
        "bound": 19,
        "forms_hash": digest(cases),
        "selected_hash": digest(selected),
        "labels_hash": digest(labels),
        "counts": dict(sorted(Counter(labels).items())),
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(audit(cover(19)[2]), indent=2))
