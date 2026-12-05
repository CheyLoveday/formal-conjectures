#!/usr/bin/env python3
"""Compare complete x^4*y^5*z^6*w^7 4-full generation with an SPF sieve."""
import math
import sys


def full4_sieve(N):
    spf = list(range(N + 1))
    for p in range(2, math.isqrt(N) + 1):
        if spf[p] == p:
            for n in range(p * p, N + 1, p):
                if spf[n] == n:
                    spf[n] = p
    out = [1]
    for n in range(2, N + 1):
        m, ok = n, True
        while m > 1:
            p, e = spf[m], 0
            while m % p == 0:
                m //= p
                e += 1
            if e < 4:
                ok = False
                break
        if ok:
            out.append(n)
    return out


def generated(N):
    # Every exponent e>=4 is 4a+5b+6c+7d; the proof is in notes.md.
    out = {1}
    x4 = 1
    x = 0
    while True:
        x += 1
        x4 = x**4
        if x4 > N:
            break
        y = 0
        while True:
            y += 1
            xy = x4 * y**5
            if xy > N:
                break
            z = 0
            while True:
                z += 1
                xyz = xy * z**6
                if xyz > N:
                    break
                w = 0
                while True:
                    w += 1
                    n = xyz * w**7
                    if n > N:
                        break
                    out.add(n)
    return out


if __name__ == "__main__":
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 200000
    expected = full4_sieve(N)
    actual = generated(N)
    assert actual == set(expected), (sorted(set(expected) - actual)[:5], sorted(actual - set(expected))[:5])
    print(f"PASS N={N}: generator has {len(actual)} unique values and exactly matches factor-based sieve")
