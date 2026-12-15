"""Exact Ramanujan prime controls. No claim about the numerical onset of estimates."""
from bisect import bisect_right
import json
from itertools import accumulate
from math import isqrt


def panel(n):
    prime = bytearray([1]) * (n + 1)
    prime[:2] = b"\0\0"
    for p in range(2, isqrt(n) + 1):
        if prime[p]:
            prime[p*p::p] = bytes(1 + (n - p*p)//p)
    pi = list(accumulate(prime))
    bound = pi[-1] // 3  # R_j < p_(3j) for every j <= bound (Laishram)
    D = [pi[i] - pi[i//2] for i in range(n + 1)]
    tail = list(reversed(list(accumulate(reversed(D), min))))
    thresholds = [i for i in range(1, n+1) if tail[i] != tail[i-1]][:bound]
    assert len(thresholds) == bound and thresholds[:5] == [2, 11, 17, 29, 41]
    # Independent forward walk. A step up occurs at p, a step down at 2p.
    latest = [None]*bound
    height = 0
    for i in range(1, n+1):
        height += prime[i] - (prime[i//2] if i % 2 == 0 else 0)
        if height < bound:
            latest[height] = i
    assert thresholds == [last + 1 for last in latest]
    for k, p in enumerate(thresholds, 1):
        assert prime[p] and D[p-1] == k-1 and D[p] == k and pi[p] < 3*k
    # Incidence counts must use the future minimum, not D at one point.
    assert tail[5] == 1 < D[5] == 2
    samples = []
    for base in (1024, 4096, 16384, 65536, 131072):
        assert 4*base < thresholds[-1]
        for h in (isqrt(base), isqrt(base)*4, base):
            increments = [tail[x+h] - tail[x] for x in range(base, 2*base)]
            for x in range(base, 2*base, 127):
                assert increments[x-base] == (bisect_right(thresholds, x+h)
                                               - bisect_right(thresholds, x))
                assert D[x+h]-D[x] == pi[x+h]-pi[x]-pi[(x+h)//2]+pi[x//2]
            samples.append(dict(base=base, length=h, minimum=min(increments),
                                maximum=max(increments), empty=increments.count(0)))
    return dict(sieve_through=n, certified_prefix=bound, last=thresholds[-1],
                endpoint_control_at_five=[D[5], tail[5]], intervals=samples)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    print(json.dumps(panel(10**6), indent=2))
