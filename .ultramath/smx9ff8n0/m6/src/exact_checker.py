#!/usr/bin/env python3
"""Exact integer checks for a positive two-summand r=4 Erdos 939 witness."""
import math
import sys
from sympy import factorint, isprime

PASS = (1, 16, 81, 2**4 * 3**5)
FAIL = (2, 4, 8, 2**4 * 3**3)


def factor(n):
    if not isinstance(n, int) or isinstance(n, bool) or n <= 0:
        raise ValueError("factor expects a positive integer")
    f = factorint(n)
    assert all(isprime(p) for p in f)
    assert math.prod(p**e for p, e in f.items()) == n
    return f


def full4(n):
    return n == 1 or all(e >= 4 for e in factor(n).values())


def check_witness(a, b, verbose=True):
    if any(not isinstance(n, int) or isinstance(n, bool) or n <= 0 for n in (a, b)):
        raise ValueError("both summands must be positive integers")
    if a == b:
        raise ValueError("summands are not distinct")
    if math.gcd(a, b) != 1:
        raise ValueError("summands are not coprime")
    c = a + b
    fs = [factor(n) for n in (a, b, c)]
    for n, f in zip((a, b, c), fs):
        if any(e < 4 for e in f.values()):
            raise ValueError(f"{n} is not 4-full: {f}")
    # Pairwise coprimality follows from gcd(a,b)=1 and c=a+b.
    assert math.gcd(a, c) == math.gcd(b, c) == 1
    rad = math.prod(p for f in fs for p in f)
    abc = a * b * c
    assert rad**4 <= abc
    assert 4 * abc < c**3       # equivalent to (a-b)^2 > 0
    assert rad < c
    quality = math.log(c) / math.log(rad)  # display only, never an acceptance test
    if verbose:
        print(f"a={a}={fs[0]}")
        print(f"b={b}={fs[1]}")
        print(f"c={c}={fs[2]}")
        print(f"a+b=c: {a + b == c}; distinct: {a != b}; gcd(a,b)={math.gcd(a,b)}")
        print(f"rad(abc)={rad}")
        print(f"quality={quality:.17g}; exact rad^4<=abc and 4abc<c^3 checks passed")
    return {"a": a, "b": b, "c": c, "factors": fs, "rad": rad, "quality": quality}


def selftest():
    for n in PASS:
        assert full4(n), n
    for n in FAIL:
        assert not full4(n), n
    assert full4(16) and full4(81) and not full4(97)
    try:
        check_witness(16, 81, verbose=False)
    except ValueError as e:
        assert "97 is not 4-full" in str(e)
    else:
        raise AssertionError("adverse triple (16,81,97) accepted")
    # A non-coprime adverse control whose individual legs are both 4-full.
    try:
        check_witness(16, 32, verbose=False)
    except ValueError as e:
        assert "not coprime" in str(e)
    else:
        raise AssertionError("non-coprime adverse control accepted")
    check_residual(verbose=False)
    print("PASS: positive/adverse predicate controls, (16,81,97), gcd control, residual factorization")


def check_residual(verbose=True):
    x, y = 2 * 23 * 37, 11 * 47
    a, b = x**4, 3**6 * y**4
    S = 5 * 313 * 4969
    c = S**2
    assert (a, b, c) == (8391473414416, 52082245540809, 60473718955225)
    assert a + b == c and a != b and math.gcd(a, b) == 1
    fa, fb, fc = map(factor, (a, b, c))
    assert fa == {2: 4, 23: 4, 37: 4}
    assert fb == {3: 6, 11: 4, 47: 4}
    assert fc == {5: 2, 313: 2, 4969: 2}
    assert all(e >= 4 for e in fa.values()) and all(e >= 4 for e in fb.values())
    assert any(e < 4 for e in fc.values())
    if verbose:
        print(f"residual a={a}={fa}, b={b}={fb}, c={c}={fc}")
        print("two legs pass; sum fails with exponent 2 at 5, 313, 4969")


if __name__ == "__main__":
    if len(sys.argv) == 1 or sys.argv[1:] == ["selftest"]:
        selftest()
    elif len(sys.argv) == 3:
        check_witness(int(sys.argv[1]), int(sys.argv[2]))
    else:
        raise SystemExit(f"usage: {sys.argv[0]} [selftest] | a b")
