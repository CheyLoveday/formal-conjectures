#!/usr/bin/env python3
"""Independent exact-integer checks for A343099's finite obstruction sieve.

This is an oracle/debugging aid, not a Lean proof.  The two algorithms use no
third-party packages and each visits the complete exclusive 10^8 range.
"""
import hashlib
import json
import math
import time
from pathlib import Path

BOUND = 100_000_000
PRIMES = [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41,
          43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97]
EXCEPTIONS = [3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627]
EXPECTED39 = [3, 11, 19, 27, 35, 43, 51, 67, 75, 91, 99, 115, 123,
              147, 163, 187, 195, 235, 267, 315, 387, 403, 427, 435,
              483, 555, 595, 603, 627, 715, 795, 1155, 1435, 1467,
              1995, 2907, 3003, 3315, 4075]


def nonzero_root(n, q):
    return any((r * r + n) % q == 0 for r in range(1, q))


def survives(n):
    return all(n <= 4 * q * q or not nonzero_root(n, q) for q in PRIMES)


def direct():
    current = list(range(3, BOUND, 8))
    stages = {"initial": len(current)}
    for q in PRIMES:
        good = [nonzero_root(r, q) for r in range(q)]
        current = [n for n in current if n <= 4*q*q or not good[n % q]]
        stages[str(q)] = len(current)
    return current, stages


def crt_wheel():
    # Sieve the modulus first for the high range, where all primes through 19
    # are active.  The low range is checked separately below, so no prime is
    # used before its strict activation threshold.
    modulus = 8
    classes = [3]
    for q in PRIMES[:7]:  # through 19
        good = [nonzero_root(r, q) for r in range(q)]
        classes = [r + j*modulus for r in classes for j in range(q)
                   if not good[(r + j*modulus) % q]]
        modulus *= q
    high = [r + k*modulus for r in classes
            for k in range(1, (BOUND - 1 - r)//modulus + 1)]
    # Below the wheel modulus, test the strict activation thresholds directly.
    low = list(range(3, min(BOUND, modulus), 8))
    candidates = low + high
    survivors = sorted(n for n in candidates if survives(n))
    return survivors, modulus, len(classes), len(candidates)


def witness(n):
    for x in range(1, math.isqrt(n) + 1, 2):
        for y in range(x + 2, math.isqrt(n - x*x) + 1, 2):
            z = math.isqrt(n - x*x - y*y)
            if z > y and z % 2 == 1 and z*z == n-x*x-y*y:
                return [x, y, z]
    return None


def main():
    start = time.perf_counter()
    left, stages = direct()
    right, modulus, classes, visited = crt_wheel()
    assert left == right == EXPECTED39
    assert stages == {"initial": 12500000, "3": 8333335, "5": 5000006,
        "7": 2857153, "11": 1558461, "13": 839189, "17": 444291,
        "19": 233835, "23": 121998, "29": 63216, "31": 32759,
        "37": 17013, "41": 8741, "43": 4536, "47": 2320, "53": 1186,
        "59": 602, "61": 310, "67": 153, "71": 89, "73": 60,
        "79": 46, "83": 42, "89": 41, "97": 39}
    representations = {n: witness(n) for n in left if n not in EXCEPTIONS}
    # 27 and 99 are non-squarefree exceptions; every other non-core survivor
    # has a checked distinct odd-square representation.
    assert len(representations) == 26
    assert all(w is not None for w in representations.values())
    assert all(len(set(w)) == 3 for w in representations.values() if w)
    assert all(sum(t*t for t in w) == n
               for n, w in representations.items() if w)
    assert witness(627) is None
    assert 243 == 5**2 + 7**2 + 13**2
    assert 243 != 5**2 + 7**2 + 11**2
    assert 891 == 1**2 + 7**2 + 29**2
    assert not nonzero_root(51, 3)  # ramified zero root must not count
    assert not nonzero_root(75, 3)  # the corrected adverse control
    assert nonzero_root(59, 3)      # 59 = 2^2 mod 3, so -59 has root 1
    result = {
        "bound_exclusive": BOUND,
        "input_count": (BOUND - 3 + 7)//8,
        "direct_stages": stages,
        "direct_survivors": left,
        "crt_modulus": modulus,
        "crt_admissible_classes": classes,
        "crt_candidates_visited": visited,
        "algorithms_agree": left == right,
        "nonexception_representations": representations,
        "elapsed_seconds": time.perf_counter() - start,
        "python_standard_library_only": True,
    }
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
