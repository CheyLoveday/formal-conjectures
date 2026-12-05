"""Finite part of Erdős 985, up to the McGown–Treviño–Trudgian threshold."""

from math import isqrt


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def check(limit=2791):
    primes = [n for n in range(2, limit + 1) if prime(n)]
    witnesses = {}
    for p in primes[1:]:
        for q in primes:
            if q >= p:
                raise ArithmeticError(f"No prime primitive root below {p}")
            value = q % p
            order = 1
            while value != 1 and order < p:
                value = value * q % p
                order += 1
            if order == p - 1:
                # Verify the witness by a separate order criterion.
                if pow(q, p - 1, p) != 1 or any(
                    pow(q, (p - 1) // r, p) == 1 for r in primes
                    if r < p and (p - 1) % r == 0
                ):
                    raise ArithmeticError(f"Order disagreement at p={p}, q={q}")
                witnesses[p] = q
                break
    return witnesses


if __name__ == "__main__":
    roots = check()
    largest = max(roots.values())
    print(f"Checked {len(roots)} odd primes. Last witness: p=2791, q={roots[2791]}.")
    print(f"Largest least prime primitive root: {largest} at "
          f"{[p for p, q in roots.items() if q == largest]}.")
