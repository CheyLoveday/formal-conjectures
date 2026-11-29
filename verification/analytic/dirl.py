"""Quadratic Dirichlet L-values at real s, with independent validation.

For squarefree nonzero d, chi_d = (D_d / .) with D_d the fundamental
discriminant of Q(sqrt d), i.e. D_d = d if d = 1 mod 4, else 4d; |D_d| is the
conductor (checked through the Gauss sum in validate.py).

    L(s, chi) = q^{-s} * sum_{a=1}^{q-1} chi(a) * zeta(s, a/q).

Because sum_a chi(a) = 0, the simple pole of every Hurwitz zeta at s = 1
cancels, so it is numerically stable and mathematically correct to use the
*regularised* values

    zeta~(s,a) = zeta(s,a) - 1/(s-1),

which are entire in s.  Euler-Maclaurin with a shift:

    zeta~(s,a) = sum_{m<M} (a+m)^-s
                 + ((a+M)^{1-s} - 1)/(s-1)          [ -> -log(a+M) at s=1 ]
                 + (a+M)^-s / 2
                 + sum_{k=1..K} B_{2k}/(2k)! (s)_{2k-1} (a+M)^{-s-2k+1}

with (s)_j the rising factorial.  Accuracy is checked against mpmath.
"""
import numpy as np
from fractions import Fraction

# ---------------------------------------------------------------- characters


def kronecker(a, n):
    """Kronecker symbol (a|n) for n > 0 and integer a."""
    if n <= 0:
        raise ValueError("modulus must be positive")
    if n == 1:
        return 1
    res = 1
    if n % 2 == 0:
        e = 0
        while n % 2 == 0:
            n //= 2
            e += 1
        if a % 2 == 0:
            return 0
        res *= (1 if a % 8 in (1, 7) else -1) ** e
    if n == 1:
        return res
    a %= n
    jac = 1
    while a != 0:
        while a % 2 == 0:
            a //= 2
            if n % 8 in (3, 5):
                jac = -jac
        a, n = n, a
        if a % 4 == 3 and n % 4 == 3:
            jac = -jac
        a %= n
    if n == 1:
        return res * jac
    return 0


def is_squarefree(d):
    d = abs(d)
    if d <= 1:
        return True
    p = 2
    while p * p <= d:
        if d % (p * p) == 0:
            return False
        p += 1
    return True


def squarefree_part(d):
    """Largest squarefree divisor-ish factor: d = s * k^2 with s squarefree."""
    d = abs(int(d))
    s, k = 1, 1
    p = 2
    while p * p <= d:
        e = 0
        while d % p == 0:
            d //= p
            e += 1
        if e:
            if e % 2:
                s *= p
                e -= 1
            k *= p ** (e // 2)
        p += 1
    if d > 1:
        s *= d
    return s, k


def fundamental_discriminant(d):
    """Fundamental discriminant of Q(sqrt d); d squarefree and nonzero."""
    if d % 4 == 1:
        return d
    return 4 * d


def primes_upto(n):
    if n < 2:
        return np.zeros(0, dtype=np.int64)
    sieve = np.ones(n + 1, dtype=bool)
    sieve[:2] = False
    for i in range(2, int(n ** 0.5) + 1):
        if sieve[i]:
            sieve[i * i :: i] = False
    return np.nonzero(sieve)[0]


def char_table(q, D, dt=np.float64):
    """chi_D on residues 0..q-1, built by complete multiplicativity."""
    chi = np.ones(q, dtype=dt)
    chi[0] = 0
    for p0 in primes_upto(q - 1):
        p = int(p0)
        v = dt(kronecker(D, p))
        pe = p
        while pe < q:
            chi[pe::pe] *= v
            pe *= p
    return chi


def char_table_naive(q, D, dt=np.int64):
    out = [0] * q
    for a in range(1, q):
        out[a] = kronecker(D, a)
    return np.array(out, dtype=dt)


def gauss_sum_sq(q, chi):
    a = np.arange(q)
    tau = np.sum(np.asarray(chi, dtype=float) * np.exp(2j * np.pi * a / q))
    return abs(tau) ** 2


# ---------------------------------------------------------------- Hurwitz zeta

_BERN = {}


def _fact(n):
    r = 1
    for i in range(1, n + 1):
        r *= i
    return r


def bernoulli(n):
    if n in _BERN:
        return _BERN[n]
    A = [Fraction(0)] * (n + 2)
    for m in range(n + 1):
        A[m] = Fraction(1, m + 1)
        for j in range(m, 0, -1):
            A[j - 1] = j * (A[j - 1] - A[j])
    _BERN[n] = A[0]
    return A[0]


def _rising(s, J, dt):
    out = [dt(1.0)]
    for j in range(1, J + 1):
        out.append(out[-1] * (s + dt(j - 1)))
    return out


def hurwitz_reg(s, a, M=16, K=8, dt=np.longdouble):
    """zeta(s,a) - 1/(s-1), regular at s = 1.  a: array in (0,1)."""
    a = np.asarray(a).astype(dt)
    s = dt(s)
    tot = np.zeros_like(a)
    for m in range(M):
        tot += (a + dt(m)) ** (-s)
    b = a + dt(M)
    lb = np.log(b)
    if float(s) == 1.0:
        tot += -lb
    else:
        tot += np.expm1((dt(1.0) - s) * lb) / (s - dt(1.0))
    tot += dt(0.5) * b ** (-s)
    ris = _rising(s, 2 * K, dt)
    for k in range(1, K + 1):
        j = 2 * k - 1
        coef = dt(bernoulli(2 * k)) / dt(_fact(2 * k))
        tot += coef * ris[j] * b ** (-s - dt(j))
    return tot


def L_value(s, D, q=None, dt=np.longdouble, M=16, K=8, chi=None):
    """Return L(s, chi_D) (regularised Hurwitz representation)."""
    if q is None:
        q = abs(D)
    if chi is None:
        chi = char_table(q, D)
    a = np.arange(1, q, dtype=dt) / dt(q)
    z = hurwitz_reg(s, a, M=M, K=K, dt=dt)
    tot = np.sum(np.asarray(chi[1:], dtype=dt) * z)
    return tot * dt(q) ** (-dt(s))


def L_value_blocked(s, D, q=None, chi=None, block=4_000_000, M=16, K=8,
                    dt=np.float64):
    """L(s,chi_D) without ever materialising more than `block` residues.

    chi_D is stored as int8 (values in {-1,0,1}) so that even q = 4*10^8 fits.
    """
    if q is None:
        q = abs(D)
    if chi is None:
        chi = char_table(q, D, dt=np.int8)
    tot = dt(0.0)
    for lo in range(1, q, block):
        hi = min(lo + block, q)
        a = np.arange(lo, hi, dtype=dt) / dt(q)
        z = hurwitz_reg(s, a, M=M, K=K, dt=dt)
        tot += np.sum(chi[lo:hi].astype(dt) * z)
    return float(tot * dt(q) ** (-dt(s)))
