#!/usr/bin/env python3
"""Independent exact controls for Erdos 398 R4 shadow precheck.

Standard library only. A LOCAL candidate is deliberately weaker than an
EXACT Brocard solution: the latter requires y^2-1=n!, not merely divisibility.
"""
from math import factorial, gcd, isqrt, prod


def v2(x):
    assert x > 0
    return (x & -x).bit_length() - 1


def factor_trial(x):
    assert x > 0
    out = {}
    d = 2
    while d * d <= x:
        while x % d == 0:
            out[d] = out.get(d, 0) + 1
            x //= d
        d = 3 if d == 2 else d + 2
    if x > 1:
        out[x] = out.get(x, 0) + 1
    return out


def primes_through(n):
    ans = []
    for p in range(2, n + 1):
        if all(p % q for q in range(2, isqrt(p) + 1)):
            ans.append(p)
    return ans


def vp_factorial(n, p):
    e, q = 0, p
    while q <= n:
        e += n // q
        q *= p
    return e


def blocks(n):
    return {p: p ** vp_factorial(n, p) for p in primes_through(n)}


def exact_solution(n, y):
    return isinstance(n, int) and isinstance(y, int) and n >= 0 and y > 0 and y * y - 1 == factorial(n)


def local_candidate(n, y):
    """All odd full-block signs, exact V2 split, and N | y^2-1."""
    if n < 4 or y <= 1 or y % 2 == 0:
        return False
    N = factorial(n)
    s = v2(N)
    if {v2(y - 1), v2(y + 1)} != {1, s - 1}:
        return False
    for p, q in blocks(n).items():
        if p != 2 and (y - 1) % q and (y + 1) % q:
            return False
    return (y * y - 1) % N == 0


def crt(residues):
    """Return least nonnegative simultaneous residue and combined modulus."""
    x, m = 0, 1
    for modulus, residue in residues:
        t = ((residue - x) * pow(m, -1, modulus)) % modulus
        x += m * t
        m *= modulus
    return x, m


def check_local_family():
    print("[A] General explicit local family y=N/2+1, checked for 4<=n<=30")
    for n in range(4, 31):
        N = factorial(n)
        y = N // 2 + 1
        assert local_candidate(n, y)
        assert not exact_solution(n, y)
        assert (y * y - 1) // N == N // 4 + 1
        assert all((y - 1) % q == 0 for p, q in blocks(n).items() if p & 1)
    print("PASS: 27/27 local candidates; 0/27 exact solutions")
    n = 4
    N = factorial(n)
    y = N // 2 + 1
    print("n=4 witness:", (n, y), "cofactors=", (y - 1, y + 1),
          "quotient(y^2-1)/24=", (y * y - 1) // N)
    print("n=6,x=5: exact=", exact_solution(6, 5), "local=", local_candidate(6, 5),
          "(this weaker control even fails V2)")
    for n in (4, 5, 7):
        y = {4: 5, 5: 11, 7: 71}[n]
        assert exact_solution(n, y) and local_candidate(n, y)
    print("known exact/local positive controls (4,5),(5,11),(7,71): PASS")


def check_crt_complex_candidate():
    print("\n[B] Exact CRT complexity control at n=12")
    n = 12
    N = factorial(n)
    s = v2(N)
    minus = {3, 7}                 # blocks divide y-1
    plus = {5, 11}                 # blocks divide y+1
    residues = [(2 ** s, 1 + 2 ** (s - 1))]
    for p, q in blocks(n).items():
        if p == 2:
            continue
        residues.append((q, 1 if p in minus or p not in plus else -1 % q))
    y0, modulus = crt(residues)
    assert modulus == N
    y = y0 + N                  # force product failure while preserving all residues
    assert N < y <= 2 * N
    assert local_candidate(n, y) and not exact_solution(n, y)
    print("N=", N, "s=", s, "y0=", y0, "y=y0+N=", y)
    for d in (y - 1, y + 1):
        f = factor_trial(d)
        assert max(f.values()) >= 2 and len(f) >= 2
        print("cofactor", d, "factorization", f, "K", max(f.values()), "omega", len(f))
    for p in minus:
        assert (y - 1) % blocks(n)[p] == 0
    for p in plus:
        assert (y + 1) % blocks(n)[p] == 0
    print("(y^2-1)/N=", (y * y - 1) // N, "exact_product=", exact_solution(n, y))
    print("PASS: local hypotheses hold, exact product fails, both K,omega >=2")


def check_near_sqrt_subset():
    print("\n[C] Exact closest all-subsets presentation at n=50")
    n = 50
    N = factorial(n)
    s = v2(N)
    odd_blocks = [q for p, q in blocks(n).items() if p & 1]
    count = 1 << len(odd_blocks)
    products = [1]
    for q in odd_blocks:
        products += [d * q for d in products]
    assert len(products) == count
    O = prod(odd_blocks)
    best = None
    seen = set()
    for S in products:
        T = O // S
        # A,B are the two x-sign cofactors in the relaxed all-subsets model.
        A, B = 2 * S, 2 ** (s - 1) * T
        key = (min(A, B), max(A, B))
        if key in seen:
            continue
        seen.add(key)
        lo, hi = key
        if best is None or hi * best[0] < best[1] * lo:
            best = (lo, hi, S, T)
    lo, hi, S, T = best
    assert lo * hi == N and gcd(S, T) == 1
    assert lo * lo <= N <= hi * hi
    assert 1000 * hi < 1001 * lo
    assert hi - lo > 2
    flo, fhi = factor_trial(lo), factor_trial(hi)
    assert max(flo.values()) >= 2 and max(fhi.values()) >= 2
    assert len(flo) >= 2 and len(fhi) >= 2
    scaled_gap = 10 ** 9 * (hi - lo) // lo
    print("odd block count=", len(odd_blocks), "subset products=", count,
          "unordered pairs checked=", len(seen))
    print("N=", N, "s=", s)
    print("lo=", lo, "\nhi=", hi)
    print("lo factorization=", flo, "K,omega=", (max(flo.values()), len(flo)))
    print("hi factorization=", fhi, "K,omega=", (max(fhi.values()), len(fhi)))
    print("hi-lo=", hi - lo, "floor(1e9*(hi-lo)/lo)=", scaled_gap)
    print("lo<=sqrt(N)<=hi and hi/lo<1001/1000: exact PASS")
    print("ratio comparison uses hi/lo minimized by exact cross multiplication")
    print("PASS: exact complementary all-subsets cofactors near sqrt(N), not consecutive")
    print("SCOPE: one n=50 relaxed allocation, not a Brocard solution or asymptotic claim")


def main():
    check_local_family()
    check_crt_complex_candidate()
    check_near_sqrt_subset()
    print("\nAll asserted exact controls passed. No floating point used.")


if __name__ == "__main__":
    main()
