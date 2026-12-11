"""Small independent controls for the local tests in Erdős 366."""
from functools import cache
from itertools import product
from math import gcd
import json


@cache
def cubes(modulus):
    return {pow(x, 3, modulus) for x in range(modulus)}


def affine(A, B, modulus):
    first = {A*x % modulus for x in cubes(modulus)}
    second = {(B*y-1) % modulus for y in cubes(modulus)}
    return bool(first & second)


def chebyshev(k, x):
    a, b = 1, x
    for _ in range(k):
        a, b = b, 2*x*b-a
    return a


def depth(n, p):
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def main():
    controls = [
        (2**4, 89**4, 7),
        (2**4, 11**4, 9),
    ]
    for A, B, failing in controls:
        assert gcd(A, B) == 1
        for modulus in [7, 9]:
            assert affine(A, B, modulus) == (modulus != failing)
    assert affine(1, 1, 2)
    assert not {(x, y) for x, y in [(1, 1)] if (y**3-x**3-1) % 2 == 0}

    # Every coprime residue pair at the bad primes has exactly the stated
    # higher-prime-power feasibility. Check the 49*49 and 27*27 panels.
    tested = {}
    for p, low, high in [(7, 7, 49), (3, 9, 27)]:
        count = 0
        for A, B in product(range(high), repeat=2):
            if A % p == 0 and B % p == 0:
                continue
            assert affine(A, B, low) == affine(A, B, high)
            count += 1
        tested[str(high)] = count
    # At p^2 | k, a nonzero half-trace divisible by p has depth >=3.
    trace_checks = 0
    for x, p in product(range(3, 81, 2), (3, 5, 7, 11, 13)):
        predecessor = chebyshev(p, x)
        terminal = chebyshev(p, predecessor)
        for sign in (-1, 1):
            original_half = (x+sign)//2
            predecessor_half = (predecessor+sign)//2
            terminal_half = (terminal+sign)//2
            if predecessor_half % p == 0:
                assert original_half % p == 0
                assert depth(predecessor_half, p) >= 3
                if p >= 5:
                    assert depth(terminal_half, p) == depth(predecessor_half, p)+2
                trace_checks += 1
    return {
        "seven_only_mod_7_9": list(controls[0][:2]),
        "nine_only_mod_7_9": list(controls[1][:2]),
        "all_residue_lifts": tested,
        "square_index_half_traces_at_exceptional_prime": trace_checks,
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
