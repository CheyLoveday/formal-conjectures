"""Check the finite cases in the proof of Euler's idoneal-number classification.

Run with Python 3.9 or later. The domains are the small_range and high_omega
theorems of LW56e2/Idoneal-Completeness at 1d34517d. See README.md.
"""

from bisect import bisect_left, bisect_right
from functools import cache
from math import isqrt, prod


EULER = (
    1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13, 15, 16, 18, 21, 22, 24, 25,
    28, 30, 33, 37, 40, 42, 45, 48, 57, 58, 60, 70, 72, 78, 85, 88, 93,
    102, 105, 112, 120, 130, 133, 165, 168, 177, 190, 210, 232, 240, 253,
    273, 280, 312, 330, 345, 357, 385, 408, 462, 520, 760, 840, 1320,
    1365, 1848,
)
SMALL_STOP = 4_000_000
# (number of distinct prime factors, exclusive upper bound), for squarefree n.
HIGH_RANGES = (
    (5, 13_000_000), (6, 50_000_000), (7, 210_000_000),
    (8, 900_000_000), (9, 3_900_000_000), (10, 17_000_000_000),
)


@cache
def largest_root(modulus):
    """For each residue r, the largest 0 < a < modulus/2 with r = -a² mod modulus."""
    roots = [0] * modulus
    for a in range(1, (modulus + 1) // 2):
        roots[(-a * a) % modulus] = a
    return roots


def triple(n):
    """Find a strict positive triple, or exhaust all possible u = a + b."""
    for u in range(3, isqrt(4 * n // 3) + 1):
        a = largest_root(u)[n % u]
        if a:
            v = (n + a * a) // u
            if u < v:
                return a, u - a, v - a
    return None


def checked_triple(n):
    witness = triple(n)
    if witness is None:
        return False
    a, b, c = witness
    if not (0 < a < b < c and a * b + b * c + a * c == n):
        raise ArithmeticError(f"Invalid triple for {n}: {witness}")
    return True


def primes_through(limit):
    sieve = bytearray(b"\x01") * (limit + 1)
    sieve[:2] = b"\x00\x00"
    for p in range(2, isqrt(limit) + 1):
        if sieve[p]:
            for multiple in range(p * p, limit + 1, p):
                sieve[multiple] = 0
    return [p for p in range(2, limit + 1) if sieve[p]]


def squarefree_products(primes, count, lower, stop):
    """Enumerate products in [lower, stop) of count strictly increasing primes."""
    def extend(partial, start, remaining):
        if remaining == 1:
            first = bisect_left(primes, (lower + partial - 1) // partial, lo=start)
            end = bisect_right(primes, (stop - 1) // partial, lo=first)
            for index in range(first, end):
                yield partial * primes[index]
            return

        for index in range(start, len(primes) - remaining + 1):
            p = primes[index]
            if partial * p**remaining >= stop:
                break
            yield from extend(partial * p, index + 1, remaining - 1)

    yield from extend(1, 0, count)


def main():
    exceptional = tuple(n for n in range(1, SMALL_STOP) if not checked_triple(n))
    if exceptional != EULER:
        raise ArithmeticError(f"Computed exceptions differ from Euler's list: {exceptional}")
    print(f"1 <= n < {SMALL_STOP}: {len(exceptional)} exceptions, "
          f"{SMALL_STOP - 1 - len(exceptional)} verified triples", flush=True)

    # The other k-1 distinct primes have product at least the (k-1)st primorial.
    first_primes = primes_through(31)
    largest_prime = max(
        (stop - 1) // prod(first_primes[:k - 1]) for k, stop in HIGH_RANGES
    )
    primes = primes_through(largest_prime)
    for k, stop in HIGH_RANGES:
        count = 0
        for n in squarefree_products(primes, k, SMALL_STOP, stop):
            if not checked_triple(n):
                raise ArithmeticError(f"No triple for {n} with {k} distinct prime factors")
            count += 1
        print(f"{SMALL_STOP} <= n < {stop}, squarefree, omega = {k}: "
              f"{count} verified triples", flush=True)


if __name__ == "__main__":
    main()
