"""Certify a lower bound on any marked integer on the prime twist through X=646."""

from math import isqrt, prod
import json
from hard_cube_class import F, Q, REFERENCE_X, PLACES, evaluate, local_rows

LIMIT = 20000


def split_primes(limit):
    sieve = bytearray([1]) * (limit + 1)
    sieve[:2] = bytes(2)
    for j in range(2, isqrt(limit) + 1):
        if sieve[j]:
            for n in range(j * j, limit + 1, j):
                sieve[n] = 0
    return [p for p in range(3, limit + 1) if sieve[p] and p % 46 in (1, 45)]


def residue_menu(p):
    # The unique orientation fixed at 47 and 137 is the reference element.
    roots = [r for r in range(p) if evaluate(F, r) % p == 0]
    assert len(roots) == 11
    squares = {k * k % p for k in range(1, (p + 1) // 2)}
    allowed = list(range(p))
    for r in roots:
        denom = (REFERENCE_X - r) % p
        assert denom
        expected = denom in squares
        allowed = [
            x for x in allowed if x == r or (((x - r) % p in squares) == expected)
        ]
    assert REFERENCE_X % p in allowed
    return allowed


def decimal_exponent(n):
    power = n.bit_length() * 3 // 10
    while 10 ** (power + 1) <= n:
        power += 1
    while 10**power > n:
        power -= 1
    return power


def compute():
    assert evaluate(F, REFERENCE_X) == Q
    valid = set(range(11))
    for p in PLACES[:2]:
        menus = local_rows(p)
        valid &= {i for i in valid if menus[i]}
    assert valid == {0}
    split = split_primes(LIMIT)
    singletons = []
    for p in split:
        allowed = residue_menu(p)
        if len(allowed) == 1:
            singletons.append(p)
    modulus = 4 * prod(singletons)
    derivative = tuple(j * c for j, c in enumerate(F) if j)
    root = REFERENCE_X
    for precision in (2, 3):
        m = Q**precision
        root = (root - evaluate(F, root) * pow(evaluate(derivative, root), -1, m)) % m
        assert evaluate(F, root) % m == 0 and root % Q == REFERENCE_X
    assert (root - REFERENCE_X) % Q**2 != 0
    q_cubed = Q**3
    least = (
        REFERENCE_X
        + modulus * ((root - REFERENCE_X) * pow(modulus, -1, q_cubed) % q_cubed)
    ) % (modulus * q_cubed)
    assert 2 < least < modulus * q_cubed and least % 4 == 2
    assert least % q_cubed == root and all(
        (least - REFERENCE_X) % p == 0 for p in singletons
    )
    lower = (least + 2) // 4 * evaluate(F, least) ** 2
    period = modulus * q_cubed
    left = least + period * ((2 - least) * pow(period, -1, 23) % 23)
    assert left % 23 == 2 and left % period == least
    lower_left = (left + 2) // 4 * evaluate(F, left) ** 2
    return {
        "fixed_prime": Q,
        "split_bound": LIMIT,
        "split_primes_tested": len(split),
        "singleton_primes": singletons,
        "modulus_before_q": modulus,
        "q_cubed_hensel_root": root,
        "combined_modulus": modulus * q_cubed,
        "least_positive_X_in_progression": least,
        "least_S_in_progression": least // 2,
        "lower_bound_N_plus_1_power_of_ten": decimal_exponent(lower),
        "left_defect_least_X": left,
        "left_defect_N_plus_1_power_of_ten": decimal_exponent(lower_left),
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(compute(), indent=2))
