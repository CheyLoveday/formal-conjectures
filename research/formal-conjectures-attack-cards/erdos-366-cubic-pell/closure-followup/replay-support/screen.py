import json
import sys
from math import isqrt, prod


def trace(s, p, n):
    a, b = 1, s % n
    for bit in bin(p)[2:]:
        middle = (2 * a * b - s) % n
        if bit == "1":
            a, b = middle, (2 * b * b - 1) % n
        else:
            a, b = (2 * a * a - 1) % n, middle
    return a


def small_primes(bound):
    prime = bytearray([1]) * (bound + 1)
    prime[:2] = bytes(2)
    for p in range(2, isqrt(bound) + 1):
        if prime[p]:
            prime[p * p :: p] = bytes((bound - p * p) // p + 1)
    return prime


def testprime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def main(path, bound):
    prime = small_primes(bound)
    rows = [json.loads(line) for line in open(path)]
    eligible = sorted(row for row in rows if isinstance(row[0], int))
    tested = 0
    higher = []
    for H, p, ps, es, rs, fs in eligible:
        if p > (bound + 1) // 2:
            continue
        targets = [
            ell for ell in rs if ell % 3 == 1 and pow(p, (ell - 1) // 3, ell) != 1
        ]
        if H % 9 == 0 and p % 9 not in (1, 8):
            targets.append(9)
        if not targets:
            continue
        tested += 1
        S = 2 * H - 1
        single = []
        doubled = []
        for multiple in range(2 * p, bound + 2, 2 * p):
            for q in (multiple - 1, multiple + 1):
                if q > bound or not prime[q] or H % q == 0 or trace(S, p, q) != q - 1:
                    continue
                assert trace(S, p, q * q) == q * q - 1
                if trace(S, p, q**3) != q**3 - 1:
                    single.append(q)
                    continue
                assert trace(S, p, q**4) == q**4 - 1
                labs = [
                    ell
                    for ell in targets
                    if (
                        q % 9 not in (1, 8)
                        if ell == 9
                        else pow(q, (ell - 1) // 3, ell) != 1
                    )
                ]
                if labs:
                    e = 2
                    while trace(S, p, q ** (2 * e + 1)) == q ** (2 * e + 1) - 1:
                        e += 1
                    doubled.append([q, e, labs])
        if doubled:
            assert H == prod(q**e for q, e in zip(rs, fs)) and H - 1 == prod(
                q**e for q, e in zip(ps, es)
            )
            assert list(q for q, e in zip(ps, es) if e == 1) == [p] and min(fs) >= 3
            assert all(testprime(x) for x in ps + rs + single + [r[0] for r in doubled])
            higher.append(
                dict(
                    H=H,
                    p=p,
                    left=list(zip(ps, es)),
                    right=list(zip(rs, fs)),
                    singleton=single,
                    repeated=doubled,
                )
            )
    print(
        json.dumps(
            dict(bound=bound, eligible=len(eligible), selected=tested, examples=higher),
            indent=2,
        )
    )


if __name__ == "__main__":
    main(sys.argv[1], int(sys.argv[2]))
