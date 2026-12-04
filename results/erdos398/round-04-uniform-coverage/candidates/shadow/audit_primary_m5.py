#!/usr/bin/env python3
"""Independent exact checks for the frozen primary m5 Pell/kernel note.

No primary code and no floating point are used. These finite checks test the
algebraic decomposition used in the asymptotic proof, not the PNT itself.
"""
from math import factorial, isqrt


def primes(n):
    return [p for p in range(2, n + 1) if all(p % d for d in range(2, isqrt(p) + 1))]


def vp_factorial(n, p):
    ans = 0
    while n:
        n //= p
        ans += n
    return ans


def kernel(n):
    D = 1
    for p in primes(n):
        if vp_factorial(n, p) % 2:
            D *= p
    q, r = divmod(factorial(n), D)
    assert r == 0
    y = isqrt(q)
    assert D * y * y == factorial(n)
    return D, y


def fundamental_by_least_v(D):
    """First norm-one Pell solution ordered by its positive second component."""
    for v in range(1, 1000):
        z = D * v * v + 1
        u = isqrt(z)
        if u * u == z:
            return u, v
    raise AssertionError(D)


def mul(x1, y1, x2, y2, D):
    return x1 * x2 + D * y1 * y2, x1 * y2 + y1 * x2


def check_kernel_identities():
    for n in range(4, 51):
        kernel(n)
    print("PASS kernels D*y^2=n!: all 4<=n<=50 (47 values)")
    certificates = 0
    for n in range(4, 101):
        D, _ = kernel(n)
        ps = [p for p in primes(n) if p != 2]  # 2 is handled below too
        ps = primes(n)
        for K in range(1, 100, 2):
            if not n > (K + 1) ** 2:
                continue
            interval_product = 1
            for k in range(1, K + 1, 2):
                for p in ps:
                    if p * (k + 1) > n and p * k <= n:
                        # p>n/(K+1)>sqrt(n), so all higher powers are absent.
                        assert vp_factorial(n, p) == k and p * p > n
                        interval_product *= p
            high_product = 1
            remainder = 1
            for p in ps:
                if vp_factorial(n, p) % 2:
                    if p * (K + 1) > n:
                        high_product *= p
                    else:
                        remainder *= p
            assert interval_product == high_product
            assert D == high_product * remainder
            certificates += 1
    print("PASS exact fixed-K prime-interval/remainder decompositions:", certificates,
          "pairs; domain 4<=n<=100, odd K with n>(K+1)^2")
    print("SCOPE: this checks partition algebra only; PNT limits are mathematical inputs")


def check_known_pell():
    expected = {
        4: (5, 6, 2, 5, 2, 1),
        5: (11, 30, 2, 11, 2, 1),
        7: (71, 35, 12, 6, 1, 2),
    }
    for n, (x, D, y, u, v, j) in expected.items():
        assert factorial(n) + 1 == x * x
        assert kernel(n) == (D, y)
        assert fundamental_by_least_v(D) == (u, v)
        assert u * u - D * v * v == 1
        cx, cy = 1, 0
        for _ in range(j):
            cx, cy = mul(cx, cy, u, v, D)
        assert (cx, cy) == (x, y)
        assert j <= n // 2 + 1
        a, b = (x - 1) // 2, (x + 1) // 2
        assert b - a == 1 and a * b == factorial(n) // 4
        print("Pell positive control", {"n": n, "D": D, "y": y,
              "fundamental": (u, v), "j": j, "a,b": (a, b)})


def check_bad_reduction():
    D, u, v = 5, 9, 4
    U = [0, 1]
    for _ in range(2, 6):
        U.append(2 * u * U[-1] - U[-2])
    assert U[1:] == [1, 18, 323, 5796, 104005]
    assert all(U[i] % 5 for i in range(1, 5)) and U[5] % 5 == 0
    assert (4 * D * v * v) % 5 == 0
    assert (5 - 1) % 5 and (5 + 1) % 5
    y5 = v * U[5]
    value = D * y5 * y5
    assert value == 865363202000 and value % 125 == 0 and value % (5 ** 4) != 0
    print("PASS discriminant adverse model U_5=104005: congruence/even-valuation upgrades blocked")


def main():
    check_kernel_identities()
    check_known_pell()
    check_bad_reduction()
    print("ALL INDEPENDENT m5 EXACT CONTROLS PASSED")
    print("NOT COMPUTED: PNT, general Pell existence, Carmichael theorem, or any asymptotic")


if __name__ == "__main__":
    main()
