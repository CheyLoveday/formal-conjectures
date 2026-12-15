"""Exact controls, no assumed abc constant and no floating point tests."""
from math import factorial, gcd, prod
import json


def factors(a):
    assert a > 0
    f = {}
    d = 2
    while d * d <= a:
        while a % d == 0:
            f[d] = f.get(d, 0) + 1
            a //= d
        d += 1
    if a > 1:
        f[a] = 1
    return f


def rad(a):
    return prod(factors(a))


def full(a, r):
    return all(e >= r for e in factors(a).values())


def test(a, b, y):
    g = gcd(a, b)
    assert y > 0 and y % g == 0
    assert rad(a * b // g**2) == rad(a // g) * rad(b // g)
    assert gcd(a // g * (b // g), y // g) == 1
    assert rad(y) % rad(y // g) == 0 and g * rad(b // g) <= b
    f = factors(y)
    for r in (2, 3, 4, 5):
        part = prod(p**e for p, e in f.items() if e >= r)
        assert part ** (r - 1) <= (y // rad(y)) ** r
        assert full(y, r) == all(y % (p**r) == 0 for p in f)
        assert not full(y, r) or rad(y)**r <= y


def main():
    rows = {}
    for name, seq, bound in (("factorial", factorial, 13), ("power", lambda n: 2**n, 28)):
        for sign in (1, -1):
            exceptions = []
            for n in range(2, bound + 1):
                z = seq(n)
                y = z + sign
                test(z, 1, y)
                if full(y, 2):
                    exceptions.append([n, y])
            rows[name + ("+" if sign == 1 else "-")] = exceptions
    assert rows["factorial+"] == [[4, 25], [5, 121], [7, 5041]]
    assert [3, 9] in rows["power+"]
    count = 0
    for n in range(2, 11):
        for a, bases in ((factorial(n), range(2, 11)), (2**n, range(3, 11, 2))):
            for b in bases:
                for j in range(7):
                    for y in [a + b**j, abs(a - b**j)]:
                        if y:
                            test(a, b**j, y)
                            count += 1
    for n in range(3, 20):
        assert full(2**n - 2**(n-1), 2)
    distances = []
    for r in (2, 3, 4):
        values = [x for x in range(1, 4097) if full(x, r)]
        for z in (8, 16, 32, 64, 120, 720, 1024):
            below = max(x for x in values if x < z)
            above = min(x for x in values if x > z)
            assert max(i**r for i in range(1, 40) if i**r < z) <= below
            assert min(i**r for i in range(1, 40) if i**r > z) >= above
            distances.append([r, z, z - below, above - z])
    return dict(unit_exceptions_from_2=rows, bounds=[13, 28],
                two_input_checks=count, strict_distances=distances)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    print(json.dumps(main(), indent=2))
