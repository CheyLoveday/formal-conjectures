"""Check the matched h=2418 factorizations and local repairs modulo p^4."""

import json
from math import isqrt, prod


F = (1, -6, -15, 35, 35, -56, -28, 36, 9, -10, -1, 1)
H0_PARAMETER = 2418
LOWER_PRIMES = (7, 526858831)
Q = 6860905604043701586582921012766621990052936788386850546660772225196173354898674844314243854662760643513507367574912708390049641


def evaluate(poly, x):
    value = 0
    for c in reversed(poly):
        value = value * x + c
    return value


def depth(value, p):
    assert value
    exponent = 0
    while value % p == 0:
        value //= p
        exponent += 1
    return exponent


def lift(r, p, function, derivative):
    inv = pow(derivative, -1, p)
    for n in (2, 3, 4):
        base = p ** (n - 1)
        value = function(r) % (p * base)
        assert value % base == 0
        r = (r - (value // base) * inv * base) % (p * base)
    assert function(r) % p**4 == 0
    return r


def x(h):
    return 24 * h**3 - 2


def lower_half(h):
    return 6 * h**3 - 1


def checker():
    k = H0_PARAMETER
    b = prod(LOWER_PRIMES)
    assert 6 * k**3 == 2**4 * 3**4 * 13**3 * 31**3
    assert lower_half(k) == 23 * b == 84824271791
    assert depth(lower_half(k), 23) == depth(evaluate(F, -x(k)), 23) == 1
    assert evaluate(F, x(k)) == Q and lower_half(k) % Q and (lower_half(k) + 1) % Q
    assert all(all(p % i for i in range(2, isqrt(p) + 1)) for p in LOWER_PRIMES)
    fixes = []
    for p in LOWER_PRIMES:
        root = lift(k, p, lower_half, 18 * k * k)
        h = (root + p**2 * (k - root)) % p**4
        assert depth(lower_half(h), p) == 3
        assert evaluate(F, x(h)) % p == 1
        assert evaluate(F, -x(h)) % p == (-23) % p
        relative_unit = ((lower_half(h) // p**3) * pow(lower_half(k) // p, -1, p)) % p
        assert relative_unit == 1
        fixes.append(
            {
                "p": p,
                "h_mod_p4": h,
                "lower_depth": 3,
                "L_over_L0_unit_after_p_squared": relative_unit,
            }
        )
    f_jets = tuple(j * F[j] for j in range(1, len(F)))
    root = lift(k, Q, lambda h: evaluate(F, x(h)), evaluate(f_jets, x(k)) * 72 * k * k)
    h = (root + Q**2 * (k - root)) % Q**4
    assert depth(evaluate(F, x(h)), Q) == 3
    assert (h * h + h * root + root * root) * pow(
        k * k + k * root + root * root, -1, Q
    ) % Q == 1
    assert lower_half(h) % Q == lower_half(k) % Q
    return {
        "h0": k,
        "b0": b,
        "X0": x(k),
        "L0": lower_half(k),
        "H_depth_13": 3,
        "lower_repairs": fixes,
        "private_prime": Q,
        "h_mod_q4": str(h),
        "final_upper_depth_at_q": 6,
        "left_defect_depth_23": 1,
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(checker(), indent=2))
