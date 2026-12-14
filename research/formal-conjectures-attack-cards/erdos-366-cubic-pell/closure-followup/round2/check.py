"""Exact q=47 first-arrival controls in the coefficient-six family."""

from math import isqrt
import json


def connector(s, p, modulus):
    prior, current = 0, 1
    for _ in range(p // 2):
        prior, current = current, (2 * s * current - prior) % modulus
    return (current - prior) % modulus


def chebyshev(s, p, modulus):
    previous, current = 1, s % modulus
    for _ in range(p - 1):
        previous, current = current, (2 * s * current - previous) % modulus
    return current


def main():
    rows = []
    for h, exponent, quotient in [(44232, 1, 20), (6543204, 2, 4), (566233116, 3, 5)]:
        upper = 6*h**3
        trace = 2*upper-1
        assert h % 6 == 0 and (upper-1) % 23**2 != 0 and (upper-1) % 23 == 0
        q = 47
        assert all(q % d for d in range(2, isqrt(q) + 1))
        assert q % 46 == 1 and q % 9 not in (1, 8) and upper % q not in (0, 1)
        assert connector(trace, 23, q**(exponent+1)) == q**exponent * quotient
        modulus = q**(2*exponent+1)
        endpoint = (chebyshev(trace, 23, modulus)+1)*pow(2,-1,modulus) % modulus
        assert endpoint == upper * q**(2*exponent) * quotient**2 % modulus
        rows.append(dict(h=h, H=upper, q=q, connector_depth=exponent, quotient_mod_q=quotient))
    return rows


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(main(), indent=2))
