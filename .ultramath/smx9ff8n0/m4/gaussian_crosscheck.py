#!/usr/bin/env python3
"""Independent direct-(u,v) cross-check of the Gaussian family filters."""
import argparse
import math
from sympy import factorint


def four(n):
    return n > 0 and all(e >= 4 for e in factorint(n).values())


def oddpart(n):
    return n // (n & -n)


def direct(bound):
    preliminary = set()
    all6 = set()
    for u in range(2, bound + 1):
        for v in range(1, u):
            if (u - v) % 2 != 1 or math.gcd(u, v) != 1:
                continue
            # Independent factor-based tests, not set membership.
            if not (four(oddpart(u)) and four(oddpart(v))):
                continue
            if not (four(u + v) and four(u - v)):
                continue
            preliminary.add((u, v))
            r = abs(u**4 - 6*u*u*v*v + v**4)
            if four(r):
                all6.add((u, v))
    return preliminary, all6


def via_sd(bound):
    preliminary = set()
    all6 = set()
    # For 1<=v<u<=bound, s=u+v<=2*bound-1.
    for s in range(3, 2*bound, 2):
        if not four(s):
            continue
        for d in range(1, s, 2):
            u, v = (s+d)//2, (s-d)//2
            if u > bound or math.gcd(s, d) != 1:
                continue
            if not four(d):
                continue
            if not (four(oddpart(u)) and four(oddpart(v))):
                continue
            preliminary.add((u, v))
            r = abs(u**4 - 6*u*u*v*v + v**4)
            if four(r):
                all6.add((u, v))
    return preliminary, all6


def main():
    p = argparse.ArgumentParser()
    p.add_argument("bound", type=int, nargs="?", default=1000)
    args = p.parse_args()
    # Identity and coprime-factor controls on every relevant small pair.
    for u in range(2, 201):
        for v in range(1, u):
            if (u-v) % 2 != 1 or math.gcd(u, v) != 1:
                continue
            R = u**4 - 6*u*u*v*v + v**4
            I = 4*u*v*(u*u-v*v)
            assert R*R + I*I == (u*u+v*v)**4
            f1 = abs(u*u-2*u*v-v*v)
            f2 = abs(u*u+2*u*v-v*v)
            assert abs(R) == f1*f2
            assert math.gcd(f1, f2) == 1
            assert four(abs(R)) == (four(f1) and four(f2))
            O, E = abs(R), abs(I)
            X, Y = max(O, E), min(O, E)
            a, b, c = (X-Y)**4, 8*X*Y*(X*X+Y*Y), (X+Y)**4
            assert a+b == c and math.gcd(a, b) == 1
    print("ALGEBRA_AND_COPRIMALITY_CONTROLS_PASS u<=200")
    dp, da = direct(args.bound)
    sp, sa = via_sd(args.bound)
    assert dp == sp, (dp ^ sp)
    assert da == sa, (da ^ sa)
    print(f"DIRECT_SD_CROSSCHECK_PASS max_u={args.bound} preliminary={len(dp)} all6={len(da)}")
    print(f"preliminary_pairs={sorted(dp)}")
    print(f"all6_pairs={sorted(da)}")


if __name__ == "__main__":
    main()
