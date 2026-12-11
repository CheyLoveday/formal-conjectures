"""Find an explicit two-coefficient instance of the local/global obstruction."""
from functools import cache
from math import gcd, isqrt, prod
import json


@cache
def factor(n):
    factors = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            factors[p] = factors.get(p, 0) + 1
            n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        factors[n] = 1
    return factors


def lower(h):
    return (h - 1)*(4*h - 1)**2


def nonsingular_root(p, a, b):
    # Use index-one valuations only in the later global check. Here both
    # equations must hold on the SAME last-tripling coordinate h.
    A, B = a**4, b**4
    left = {A*pow(u, 3, p) % p:u for u in range(p)}
    right = {B*pow(v, 3, p) % p:v for v in range(p)}
    for h in range(p):
        f = lower(h) % p
        u = left.get(f)
        v = right.get((f + 1) % p)
        if u is None or v is None:
            continue
        derivative = 3*(4*h-1)*(4*h-3)
        first, second = 3*A*u*u, 3*B*v*v
        minors = [first*second, derivative*first, derivative*second]
        if any(x % p for x in minors):
            return [h, u, v]
    return None


def labelled_example():
    m = 6
    M = m**3
    small = [p for p in range(2,101) if factor(p) == {p:1} and p != 3]
    for a in range(1009, 10000, 9):
        if factor(a) != {a:1}:
            continue
        b = M**2 * a + 1
        factors_b = factor(b)
        if min(factors_b) <= 100 or max(factors_b.values()) != 1:
            continue
        panel = {p:nonsingular_root(p,a,b) for p in small}
        if not all(panel.values()):
            continue
        # At 3 the common H=6 requires a unit cube on the left and 27
        # times a unit cube on the right. Unit cubes are exactly ±1 mod 9.
        f = lower(6)
        assert (f+1) % 27 == 0
        residues = [f * pow(a**4,-1,9) % 9,
                    (f+1)//27 * pow(b**4,-1,9) % 9]
        assert all(x in (1,8) for x in residues)
        assert b % a == 1
        opposite = -pow(M**2, -1, b) % b
        assert a % b == opposite and pow(-pow(m, -2, b),3,b) == opposite
        raw_n = M**2 * a
        assert b-a*(m**2)**3 == 1 and b > 1 and gcd(a,b)==1
        D = a*b
        X, Y = 2*raw_n+1, 2*M
        assert X*X-D*Y*Y == 1
        assert all(isqrt(D*y*y+1)**2 != D*y*y+1 for y in range(1,Y))
        return {'a':a,'b':b,'m':m,'factors_a':factor(a),'factors_b':factors_b,
                'baseline_prime_maximum':13,
                'common_tripling_mod_p_H_U_V':panel,'H_at_3':6,
                'unit_cube_residues_mod_9':residues,
                'positive_raw_solution_u_v':[m**2,1],
                'raw_start':raw_n,'raw_end':b,'fundamental_X_Y_D':[X,Y,D],
                'failed_guard':'b does not divide v=1',
                'global_uniqueness':'Bennett Theorem 1.1, n=3'}
    raise RuntimeError('No example in the selected search domain')


if __name__ == '__main__':
    print(json.dumps(labelled_example(), indent=2))
