#!/usr/bin/env python3
"""Independent non-author reconstruction of the frozen primary m3 controls.

The sieve uses N mod p = A/F directly, rather than the primary's C=F*A.
No primary source is imported. All domains are explicit and exact.
"""
from functools import lru_cache
from math import factorial, isqrt

NMAX, DMAX = 10000, 200


@lru_cache(maxsize=None)
def is_prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def factorial_mod(n, modulus):
    value = 1
    for j in range(2, n + 1):
        value = value * j % modulus
    return value


def square_root(n):
    root = isqrt(n)
    return root * root == n, root


def rejection(n, d, F, A):
    """Return None for no rejection, otherwise a valid certificate kind."""
    p = n + d
    if not is_prime(p):
        return None
    if p == 2:
        if factorial_mod(n, 4) != 3:
            return "degenerate"
        return None
    if A[d] % p:
        # Wilson gives N=n!+1 = A[d]/F[d] (mod p).
        residue = A[d] * pow(F[d], -1, p) % p
        assert residue != 0
        chi = pow(residue, (p - 1) // 2, p)
        assert chi in (1, p - 1)
        if chi == p - 1:
            return "nonresidue"
        return None
    # A=0 (mod p) forces p|N; a square N would force p^2|N.
    if factorial_mod(n, p * p) != p * p - 1:
        return "degenerate"
    return None


def main():
    F = [1] * (DMAX + 1)
    A = [0] * (DMAX + 1)
    for d in range(1, DMAX + 1):
        F[d] = factorial(d - 1)
        A[d] = F[d] + (-1) ** d

    # Independently check the underlying Wilson congruence, without squares.
    identities = 0
    for n in range(1, 201):
        fn = factorial(n)
        for d in range(1, 31):
            p = n + d
            if is_prime(p):
                assert (factorial(d - 1) * fn - (-1) ** d) % p == 0
                identities += 1
    print("Wilson identities independently substituted: n=1..200,d=1..30; count", identities)

    # Known exact solutions must never receive a rejection, on a wider gap domain.
    for n, expected_x in ((4, 5), (5, 11), (7, 71)):
        ok, x = square_root(factorial(n) + 1)
        assert ok and x == expected_x
        tested = 0
        for d in range(1, 501):
            fd, ad = factorial(d - 1), factorial(d - 1) + (-1) ** d
            if is_prime(n + d):
                p = n + d
                if p == 2:
                    assert factorial_mod(n, 4) == 3
                elif ad % p:
                    residue = ad * pow(fd, -1, p) % p
                    assert pow(residue, (p - 1) // 2, p) == 1
                else:
                    assert factorial_mod(n, p * p) == p * p - 1
                tested += 1
        print("positive control", (n, expected_x), "prime gaps checked", tested)

    survivors = []
    witness = {}
    kinds = {}
    for n in range(1, NMAX + 1):
        found = None
        for d in range(1, DMAX + 1):
            kind = rejection(n, d, F, A)
            if kind is not None:
                found = (d, n + d, kind)
                break
        if found is None:
            survivors.append(n)
        else:
            witness[n] = found
            kinds[found[2]] = kinds.get(found[2], 0) + 1
    assert len(witness) == NMAX - len(survivors)
    for n in survivors:
        ok, x = square_root(factorial(n) + 1)
        assert ok
        print("independent survivor", n, "exact square root", x)
    assert survivors == [4, 5, 7]
    worst_d = max(item[0] for item in witness.values())
    worst_ns = [n for n, item in witness.items() if item[0] == worst_d]
    print("independent sieve domain: 1<=n<=10000, 1<=d<=200")
    print("rejected", len(witness), "survivors", survivors, "kinds", kinds)
    print("maximum least-witness d", worst_d, "at n", worst_ns)

    # Matched adverse controls: prime availability and Wilson necessity are not size.
    n = 5039
    factors = {1: 2, 2: 71, 3: 2, 4: 3, 5: 2}
    for d, z in factors.items():
        q = n + d
        assert 1 < z < q and q % z == 0
    ok, root = square_root(factorial(n) + 1)
    assert not ok
    print("D=5 composite-gap control n=5039: all five integers composite; N nonsquare")
    n, x = 4, 7
    assert (x * x - 1) % factorial(n) == 0 and x * x - 1 != factorial(n)
    assert (x - 1) % 3 == 0              # full odd Legendre block 3 divides a side
    print("n=4,x=7: CRT divisibility control but x^2-1=48 !=24; exact V2 not claimed")
    y = 13
    assert (y - 1) & -(y - 1) == 4       # v_2(y-1)=2=s-1
    assert (y + 1) & -(y + 1) == 2       # v_2(y+1)=1
    assert (y - 1) % 3 == 0 and (y * y - 1) % 24 == 0
    assert y * y - 1 != 24
    print("n=4,y=13: odd-block AND exact V2 local control, but product equality fails")

    print("PASS: independent exact sieve and controls completed")
    print("LIMIT: finite rejection certificates give no uniform d-budget or n>10000 claim")


if __name__ == "__main__":
    main()
