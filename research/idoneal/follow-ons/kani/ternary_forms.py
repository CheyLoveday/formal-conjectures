"""Classify ternary idoneal-valued forms, including imprimitive coefficients."""

from functools import cache
from itertools import combinations_with_replacement, product
from math import gcd, isqrt

from binary_forms import EULER


def discriminant_abs(form):
    a, b, c, r, s, t = form
    return 4*a*b*c + r*s*t - a*r*r - b*s*s - c*t*t


def value(form, v):
    a, b, c, r, s, t = form
    x, y, z = v
    return a*x*x + b*y*y + c*z*z + r*y*z + s*x*z + t*x*y


@cache
def cross_terms(a, b):
    return tuple(t for t in range(a + 1) if a+b+t in EULER and a+b-t in EULER)


def candidates():
    for a, b, c in combinations_with_replacement(sorted(EULER), 3):
        if a*b >= 3:
            # The pair values are at most 3c <= abc < |disc|.
            ts, ss, rs = cross_terms(a, b), cross_terms(a, c), cross_terms(b, c)
        else:
            ts = ss = range(a + 1)
            rs = range(b + 1)
        for s, t, abs_r in product(ss, ts, rs):
            for r in ((-abs_r, abs_r) if abs_r else (0,)):
                form = a, b, c, r, s, t
                if discriminant_abs(form) > a*b*c:
                    yield form


def coordinates(limit):
    yield 0
    for i in range(1, limit + 1):
        yield i
        yield -i


def vectors(form, limit):
    """All integer vectors potentially having Q(v) <= limit, by the cofactors."""
    a, b, c, r, s, t = form
    d = discriminant_abs(form)
    cofactors = 4*b*c-r*r, 4*a*c-s*s, 4*a*b-t*t
    return product(*(coordinates(isqrt(limit*k//d)) for k in cofactors))


def obstruction(form):
    d = discriminant_abs(form)
    for v in vectors(form, d):
        if gcd(*v) == 1:
            n = value(form, v)
            if n <= d and n not in EULER:
                return v, n
    return None


def determinant(u, v, w):
    a, b, c = u
    d, e, f = v
    g, h, i = w
    return a*(e*i-f*h) + b*(f*g-d*i) + c*(d*h-e*g)


def double_pair(form, u, v):
    return value(form, tuple(i+j for i, j in zip(u, v))) - value(form, u) - value(form, v)


def isometric(source, target):
    if discriminant_abs(source) != discriminant_abs(target):
        return False
    a, b, c, r, s, t = target
    shells = {k: [v for v in vectors(source, k) if value(source, v) == k]
              for k in {a, b, c}}
    for u, v in product(shells[a], shells[b]):
        if double_pair(source, u, v) == t:
            for w in shells[c]:
                if (abs(determinant(u, v, w)) == 1
                        and double_pair(source, u, w) == s
                        and double_pair(source, v, w) == r):
                    return True
    return False


def classify():
    count = 0
    survivors = []
    for form in candidates():
        count += 1
        if obstruction(form) is None:
            survivors.append(form)
    representatives = []
    for form in sorted(survivors):
        if not any(isometric(rep, form) for rep in representatives):
            representatives.append(form)
    return count, survivors, representatives


if __name__ == "__main__":
    count, survivors, representatives = classify()
    print(f"{count} candidates, {len(survivors)} survivors, "
          f"{len(representatives)} GL(3,Z) classes")
    print("a b c r s t")
    for form in representatives:
        print(*form)
