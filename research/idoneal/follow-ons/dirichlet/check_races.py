"""Compare the ordinary and inverse-square-root-weighted prime races modulo four."""

from math import isqrt


def check(limit=1_000_000):
    primes = bytearray([1]) * (limit + 1)
    primes[:2] = b"\0\0"
    for p in range(2, isqrt(limit) + 1):
        if primes[p]:
            for m in range(p * p, limit + 1, p):
                primes[m] = 0

    # floor(S/sqrt(p)) = isqrt(floor(S*S/p)).
    scale = 2**50
    lower = upper = difference = opposite = 0
    first_opposite = None
    samples = {}
    for n in range(3, limit + 1):
        if primes[n]:
            a = isqrt(scale * scale // n)
            if n % 4 == 3:
                difference += 1
                lower += a
                upper += a + 1
            else:
                difference -= 1
                lower -= a + 1
                upper -= a
        if lower <= 0:
            raise ArithmeticError(f"Uncertified weighted lead at {n}")
        if difference < 0:
            opposite += 1
            if first_opposite is None:
                first_opposite = n
        if n in (5, 26860, 26861, 26862, 26863):
            samples[n] = (difference, lower, upper)
    return first_opposite, opposite, samples


if __name__ == "__main__":
    first, count, samples = check()
    if first != 26861 or [row[0] for row in samples.values()] != [0, 0, -1, -1, 0]:
        raise ArithmeticError(f"Unexpected ordinary prime counts: {samples}")
    print(f"First opposite strict leads: {first}; opposite inputs through 1000000: {count}")
    for n, (difference, lower, upper) in samples.items():
        print(f"{n}: ordinary D={difference}, weighted D in [{lower}, {upper}] / 2^50")
