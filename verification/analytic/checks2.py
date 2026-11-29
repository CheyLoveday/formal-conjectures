"""Validation at real quadratic fields, and the diagnostic on H(d).

For D < 0 the class-number formula is checked directly against reduced-form
counts (definite forms: counting is elementary and correct).
For D > 0 the count of reduced indefinite forms gives h * (period length), not
h, so instead the fundamental unit eps_D is computed by solving
x^2 - D y^2 = +-4 in integers, and the quantity   L(1,chi_D)*sqrt(D)/(2 log eps_D)
is tested for being a positive rational integer -- a check that uses only
integer arithmetic on the unit side.
"""
import numpy as np, mpmath as mp, dirl

mp.mp.dps = 40


def reduced_count_neg(D):
    assert D < 0
    cnt = 0
    a = 1
    while a * a <= -D / 3.0 + 1:
        for b in range(-a, a + 1):
            num = b * b - D
            if num % (4 * a):
                continue
            c = num // (4 * a)
            if c < a:
                continue
            if abs(b) > a or (abs(b) == a and b < 0) or (a == c and b < 0):
                continue
            if np.gcd(np.gcd(a, abs(b)), abs(c)) != 1:
                continue
            cnt += 1
        a += 1
    return cnt


def fund_unit(D):
    """Smallest eps = (x+y sqrt D)/2 > 1 with x^2 - D y^2 = +-4.
    At the first y admitting a solution take the smaller of the candidates."""
    y = 1
    while y < 2 * 10 ** 7:
        cand = []
        for sgn in (1, -1):
            v = D * y * y + 4 * sgn
            if v > 0:
                x = int(round(mp.sqrt(v)))
                if x * x - D * y * y == 4 * sgn and x > 0:
                    cand.append((mp.mpf(x) + mp.mpf(y) * mp.sqrt(D)) / 2)
        if cand:
            return min(cand)
        y += 1
    return None


def main():
    print("V1  D<0: L(1) vs 2*pi*h/(w*sqrt|D|), h counted from reduced forms")
    worst = 0.0
    n = 0
    for d in range(-400, 0):
        if not dirl.is_squarefree(d):
            continue
        D = dirl.fundamental_discriminant(d)
        h = reduced_count_neg(D)
        w = 6 if D == -3 else (4 if D == -4 else 2)
        ref = 2 * mp.pi * h / (w * mp.sqrt(-D))
        L = mp.mpf(dirl.L_value_blocked(1.0, D, block=1000000))
        worst = max(worst, float(abs(L - ref)))
        n += 1
    print("     checked %d imaginary quadratic fields, worst |diff| = %.3e" % (n, worst))

    print("\nV2  D>0: L(1)*sqrt(D)/(2 log eps_D) must be a positive integer")
    bad = 0
    for d in range(2, 300):
        if not dirl.is_squarefree(d):
            continue
        D = dirl.fundamental_discriminant(d)
        eps = fund_unit(D)
        if eps is None:
            print("     d=%d no unit found" % d)
            continue
        L = mp.mpf(dirl.L_value_blocked(1.0, D, block=1000000))
        ratio = L * mp.sqrt(D) / (2 * mp.log(eps))
        r = int(mp.nint(ratio))
        err = float(abs(ratio - r))
        ok = err < 1e-6 and r >= 1
        if not ok:
            bad += 1
            print("     MISMATCH d=%d D=%d ratio=%s" % (d, D, mp.nstr(ratio, 15)))
    print("     %d real quadratic fields checked, %d mismatches" % (
        sum(1 for d in range(2, 300) if dirl.is_squarefree(d)), bad))

    print("\nV3  high-precision spot check of L(31/32) (mpmath Hurwitz, 40 dps)")
    s = mp.mpf(31) / 32
    for d in (5, -163, 46, 94):
        D = dirl.fundamental_discriminant(d)
        q = abs(D)
        chi = dirl.char_table(q, D, dt=np.int64)
        ref = mp.mpf(0)
        for a in range(1, q):
            if chi[a]:
                ref += int(chi[a]) * mp.zeta(s, mp.mpf(a) / q)
        ref *= mp.power(q, -s)
        fast = mp.mpf(dirl.L_value_blocked(s, D, block=1000000))
        print("     d=%5d  fast=%s  ref=%s  diff=%.2e"
              % (d, mp.nstr(fast, 18), mp.nstr(ref, 18), float(abs(fast - ref))))

    print("\nD   diagnostic:  L_d(1)*sqrt|d|  <=  (18/5)*h ?  with h the class number")
    for d in (-163, -23, -7, -3, 5, 13, 17, 21, 24, 33, 41, 60, 105):
        if not dirl.is_squarefree(d):
            continue
        D = dirl.fundamental_discriminant(d)
        L = mp.mpf(dirl.L_value_blocked(1.0, D, block=1000000))
        lhs = L * mp.sqrt(abs(D))
        if D < 0:
            h = reduced_count_neg(D)
            w = 6 if D == -3 else (4 if D == -4 else 2)
            note = "w=%d" % w
        else:
            eps = fund_unit(D)
            h = int(mp.nint(L * mp.sqrt(D) / (2 * mp.log(eps))))
            note = "eps=%s" % mp.nstr(eps, 9)
        rhs = mp.mpf(18) / 5 * h
        print("   d=%5d D=%5d h=%2d  L*sqrt=%10.5f  (18/5)h=%8.3f  holds=%-5s  %s"
              % (d, D, h, float(lhs), float(rhs), lhs <= rhs, note))


main()
