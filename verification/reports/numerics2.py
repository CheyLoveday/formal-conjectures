"""Sign probe for quadratic Dirichlet L-functions at s = 31/32.

The object computed here is the Dirichlet character chi_D attached to a squarefree
core d, where D is the fundamental discriminant of Q(sqrt d):
  d odd squarefree:  D = d if d = 1 mod 4, D = -d if d = 3 mod 4
  d = 2m, m odd squarefree:  D = 4d if ..., else 8*(d/2) etc.  (see fund_disc)
chi_D(n) = Kronecker(D, n) is periodic mod |D| and vanishes off units, so
  L(s, chi_D) = |D|^{-s} sum_{a=1}^{|D|} chi_D(a) zeta(s, a/|D|)
is exact for every s in the strip (0 < s < 1 included).
"""
import mpmath as mp


def factorize(n):
    n = abs(n); f = {}; p = 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1; n //= p
        p += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f


def squarefree(d):
    return all(e == 1 for e in factorize(d).values())


def fund_disc(d):
    """Fundamental discriminant of Q(sqrt d), d != 0,1 nonzero integer."""
    f = factorize(d)
    if any(e > 1 for e in f.values()):
        return None
    # write d = D0 * n^2 with D0 squarefree: for squarefree d, D0 = d
    if d % 4 == 1:
        return d
    if d % 4 == 2 or d % 4 == 3:
        m = d if d > 0 else d
        # standard: D = d if d = 1 mod 4, else D = 4d
        return 4 * d
    return None


def kronecker(a, n):
    """Kronecker symbol (a|n), n >= 1, a any integer."""
    if n == 0:
        return 1 if abs(a) == 1 else 0
    out = 1
    if n < 0:
        n = -n
        out *= -1 if a < 0 else 1
    f = factorize(n)
    for p, e in f.items():
        if p == 2:
            if a % 2 == 0:
                return 0
            r = a % 8
            v = 1 if r in (1, 7) else -1
        else:
            if a % p == 0:
                return 0
            v = 1 if pow(a % p, (p - 1) // 2, p) == 1 else -1
        out *= v ** e
    return out


def Lval_D(D, s, dps=40):
    mp.mp.dps = dps
    q = abs(D)
    tot = mp.mpf(0)
    for a in range(1, q + 1):
        c = kronecker(D, a)
        if c:
            tot += c * mp.zeta(mp.mpf(s), mp.mpf(a) / q)
    return tot * mp.power(q, -s)


def Lseries_D(D, s, N=200000, dps=40):
    mp.mp.dps = dps
    return mp.nsum(lambda n: kronecker(D, int(n)) / mp.power(int(n), s), [1, N])


if __name__ == "__main__":
    # sanity: known values; chi_{-3}(2) value and Catalan/beta checks
    print("L(2,chi_-3) =", mp.nstr(Lval_D(-3, 2, 25), 18), " (expected 0.781302412896486296867)")
    print("L(2,chi_5)  =", mp.nstr(Lval_D(5, 2, 25), 18), " (expected 0.7062114032597409... = L(2,chi5))")
    print("L(1,chi_-3) =", mp.nstr(Lval_D(-3, 1, 25), 18), " (expected 0.604599788078072616 = pi/(3sqrt3))")
    print("beta(1)=L(1,chi_-4) =", mp.nstr(Lval_D(-4, 1, 25), 18), " (expected 0.785398163397448 = pi/4)")
    print("beta(31/32) =", mp.nstr(Lval_D(-4, mp.mpf(31)/32), 18))

    s = mp.mpf(31) / 32
    vals = []
    nonpos = []
    for d in list(range(-400, 0)) + list(range(2, 401)):
        if not squarefree(d):
            continue
        D = fund_disc(d)
        if D is None or D in (0, 1, -1):
            continue
        v = Lval_D(D, s, dps=30)
        vals.append((float(v), d, D))
        if v <= 0:
            nonpos.append((d, D, mp.nstr(v, 10)))
    vals.sort()
    print(f"\nquadratic characters from squarefree cores 1<|d|<=400: {len(vals)} computed")
    print("smallest L_D(31/32):")
    for v, d, D in vals[:10]:
        print(f"   core d={d:6d}  disc D={D:7d}   L={v:+.6e}")
    print("largest  L_D(31/32):")
    for v, d, D in vals[-3:]:
        print(f"   core d={d:6d}  disc D={D:7d}   L={v:+.6e}")
    print("nonpositive:", nonpos if nonpos else "NONE")
