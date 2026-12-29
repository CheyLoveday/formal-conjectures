#!/usr/bin/env python3
"""Independent exact audit of the m2-locus rational-lift exclusion (m3/d4 f6).

Locus over any field K with 2 invertible:
  P_0=(0,0,l,m,n), d=(a,b,-l/2+am+bn,-m,-n),
  P_t=(t a, t b, (1-t/2) l + t(a m + b n), (1-t) m, (1-t) n).

Exact facts checked symbolically/exactly:
  * direction map d(l,m,n,a,b) is injective: l = 2(a m + b n - d_3);
  * t not in {0,1,2}: P_t is injective on the whole parameter space, with
    inverse a=y1/t, b=y2/t, m=y4/(1-t), n=y5/(1-t),
    l=(y3 - t(am+bn))/(1-t/2).
Consequence over Q: for any subset S of the locus and every rational
t not in {0,1,2}, |P_t(S)|=|S|.  Since any height bound T_i -> infinity has
an integer t_i in {3,...,T_i} outside any bounded exceptional F_i, a
sequence of subsets S_i with |S_i|=M_i^{h-o(1)}, h>1, cannot satisfy the
outer caps |P_t(S_i)|<=M_i^{1+o(1)}.  This excludes rational-lift adverse
sequences inside the m2 locus.  It is not a cap proof outside the locus.
"""
from fractions import Fraction
from itertools import product
import sympy as sp

def direction(l, m, n, a, b, p=None):
    h = Fraction(1, 2) if p is None else sp.Rational(1, 2)
    vals = (a, b, -l * h + a * m + b * n, -m, -n)
    if p is None:
        return vals
    return tuple(v % p for v in vals)

def P_t(t, l, m, n, a, b, p=None):
    if p is None:
        return (t * a, t * b,
                (1 - t / 2) * l + t * (a * m + b * n),
                (1 - t) * m, (1 - t) * n)
    h2 = (p + 1) // 2
    return ((t * a) % p, (t * b) % p,
            (l * (1 - t * h2) + t * (a * m + b * n)) % p,
            (m * (1 - t)) % p, (n * (1 - t)) % p)

def inverse_P_t(t, y, p=None):
    y1, y2, y3, y4, y5 = y
    if p is None:
        a = y1 / t; b = y2 / t
        m = y4 / (1 - t); n = y5 / (1 - t)
        l = (y3 - t * (a * m + b * n)) / (1 - t / 2)
        return (l, m, n, a, b)
    t = t % p
    invt = pow(t, p - 2, p)
    inv1t = pow((1 - t) % p, p - 2, p)
    a = (y1 * invt) % p; b = (y2 * invt) % p
    m = (y4 * inv1t) % p; n = (y5 * inv1t) % p
    denom = (1 - t * ((p + 1) // 2)) % p
    l = ((y3 - t * (a * m + b * n)) % p) * pow(denom, p - 2, p) % p
    return (l, m, n, a, b)

def main():
    # 1. symbolic inverse identities (sympy) for generic rationals
    t, l, m, n, a, b = sp.symbols('t l m n a b')
    y = list(P_t(t, l, m, n, a, b))
    inv = inverse_P_t(t, y)
    for expr, var in zip(inv, (l, m, n, a, b)):
        diff = sp.simplify(expr - var)
        assert diff == 0, (var, diff)
    print("symbolic inverse of P_t for t not in {0,1,2}: PASS")
    # direction injectivity
    d = direction(l, m, n, a, b)
    l_rec = sp.simplify(2 * (a * m + b * n - d[2]))
    assert sp.simplify(l_rec - l) == 0
    print("direction injectivity l=2(am+bn-d3): PASS")

    # 2. exact rational random points and sample subset box
    pts = [(Fraction(l), Fraction(m), Fraction(n), Fraction(a), Fraction(b))
           for l in (-1, 0, 2) for m in (0, 1) for n in (-2, 3)
           for a in (1, -1) for b in (0, 2)]
    assert len(pts) == 48
    for tv in [Fraction(3), Fraction(-1), Fraction(1, 2), Fraction(5, 3)]:
        imgs = set(P_t(tv, *pt) for pt in pts)
        assert len(imgs) == len(pts), (tv, len(imgs))
        for pt in pts:
            yy = P_t(tv, *pt)
            assert inverse_P_t(tv, yy) == pt
    print("exact rational subset injectivity on 48 points at t=3,-1,1/2,5/3: PASS")

    # 3. finite-field explicit check for p=3,5,7 at non-exceptional slopes
    for p in [3, 5, 7]:
        slopes = [t for t in range(p) if t not in (0, 1, 2)]
        if not slopes:
            print(f"p={p}: no non-exceptional slope in F_p")
            continue
        allpts = list(product(range(p), repeat=5))
        for tv in slopes:
            imgs = set(P_t(tv, *pt, p=p) for pt in allpts)
            assert len(imgs) == p**5
            # sparse subset too
            sub = allpts[:min(len(allpts), 200)]
            assert len(set(P_t(tv, *pt, p=p) for pt in sub)) == len(sub)
        print(f"p={p}: slopes {slopes} injective on all {p**5} points: PASS")
    print("Height consequence: for any subset S of the Q-locus, |P_t(S)|=|S|")
    print("for every t not in {0,1,2}; choosing an integer t_i in [3,T_i]\\F_i")
    print("contradicts |S_i|=M_i^{h-o(1)}, h>1 with |P_t(S_i)|<=M_i^{1+o(1)}.")
    print("M2-LOCUS RATIONAL-LIFT EXCLUSION AUDIT PASS")

if __name__ == "__main__":
    main()
