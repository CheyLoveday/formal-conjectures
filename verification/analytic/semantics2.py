"""CORRECTED exact semantics of Mathlib's `jacobiSym d .` as a coefficient.

Mathlib: legendreSym p a = quadraticChar (ZMod p) a, so
  * legendreSym 2 a = 1 for odd a and 0 for even a  (the *trivial* character on
    (Z/2)^*, NOT the Kronecker symbol (a|2)),
  * legendreSym p a = (a|p) for odd p.
and jacobiSym a b = prod over prime factors of b WITH multiplicity of
legendreSym p a, so

  f(n) := jacobiSym d n  is completely multiplicative with
      f(2) = 1 if d odd, 0 if d even,
      f(p) = (d|p)  for odd p    (= chi_{D_d}(p)),

while the primitive quadratic character chi_{D_d} has
  * chi_{D_d}(p) = (d|p) for odd p,
  * chi_{D_d}(2) = (d|2) if d = 1 mod 4 (D = d odd),
                 = 0     if d = 2,3 mod 4 (D = 4d).

Hence, at the level of Dirichlet series,

  sum_n jacobiSym(d,n) n^{-s}  =  L(s, chi_{D_d}) * (1 - g2*2^{-s})/(1 - j2*2^{-s}),
  j2 := jacobiSym(d,2)  in  {0,1},   g2 := chi_{D_d}(2)  in  {+1,-1,0},
  g2 := chi_{D_d}(2)  in  {+1, -1, 0},

so the multiplier is 1 (d = 1 mod 8, or d even), (1+2^{-s})/(1-2^{-s})
(d = 5 mod 8), or 1/(1-2^{-s}) (d = 3 mod 4).  It is ALWAYS POSITIVE.
"""
import numpy as np, mpmath as mp
import dirl

mp.mp.dps = 30


def J_mathlib(d, n):
    """Mathlib's jacobiSym d n."""
    if n == 0:
        return 1                      # jacobiSym.zero_right
    m, e2 = n, 0
    while m % 2 == 0:
        m //= 2
        e2 += 1
    if d % 2 == 0 and e2 > 0:
        return 0
    return dirl.kronecker(d, m)       # odd modulus: Jacobi symbol


def g2_of(d):
    D = dirl.fundamental_discriminant(d)
    return dirl.kronecker(D, 2) if abs(D) % 2 == 1 else 0


def main():
    print("value of jacobiSym d 2")
    for d in (3, 5, 7, 11, 13, 15, 21, -3, -5, -7, 6, -6, 2, 10):
        print("   d=%4d  J(d|2)=%+d  chi_{D_d}(2)=%+d   equal=%s"
              % (d, J_mathlib(d, 2), g2_of(d), J_mathlib(d, 2) == g2_of(d)))

    print("\nagreement of n |-> J(d|n) with chi_{D_d}")
    for d in (3, 5, 7, 11, 13, 15, 17, 21, 33, 41, -3, -5, -7, 46, 6, 2, 10, -10):
        if not dirl.is_squarefree(d):
            continue
        D = dirl.fundamental_discriminant(d)
        q = abs(D)
        chi = [0] + [dirl.kronecker(D, a) for a in range(1, q)]
        bad = [n for n in range(1, 8 * q) if J_mathlib(d, n) != chi[n % q]]
        periodic = all(J_mathlib(d, n) == J_mathlib(d, n + q) for n in range(1, 6 * q))
        print("   d=%4d D=%5d d mod 8 = %d  periodic mod |D|: %-5s  agreement: %s"
              % (d, D, d % 8, periodic,
                 "EQUAL" if not bad else "%d/%d mismatch, all even: %s"
                 % (len(bad), 8 * q, all(n % 2 == 0 for n in bad))))

    global checks
    checks = []
    print("\nEuler-factor identity  sum_n J(d|n) n^-s = L(s,chi_D)*(1-g2 2^-s)/(1-j2 2^-s),  j2=J(d|2)")
    for s in (1.75, 2.5):
        for d in (3, 5, 7, 11, 13, 15, 19, 23, 31, 39, 41, 46, 2, 6, 10, 14, 22, 26, 34, 38, 58, -6, -10, -14):
            if not dirl.is_squarefree(d):
                continue
            D = dirl.fundamental_discriminant(d)
            g2 = g2_of(d)
            j2 = J_mathlib(d, 2)          # the raw Jacobi local factor, 0 for even d
            L = float(dirl.L_value(s, D))
            pred = L * (1 - g2 * 2.0 ** (-s)) / (1 - j2 * 2.0 ** (-s))
            n = np.arange(1, 600001)
            vals = np.array([J_mathlib(d, int(m)) for m in n], dtype=np.longdouble)
            part = float(np.sum(vals * n.astype(np.longdouble) ** (-np.longdouble(s))))
            print("   s=%.2f d=%3d g2=%+d j2=%+d  L=%12.9f  pred=%12.9f  partial=%12.9f  err=%.1e"
                  % (s, d, g2, j2, L, pred, part, abs(part - pred)))
            checks.append((s, d, abs(part - pred)))

    worst = max(c[2] for c in checks)
    print("\nSELF-TEST: %d cases, worst |partial - pred| = %.2e -> %s"
          % (len(checks), worst, "PASS" if worst < 1e-6 else "FAIL"))
    assert worst < 1e-6, "Euler-factor identity failed"
    # explicit regression for the bug the first version had (even d):
    for d in (46, 6, 10, 2, -6, -10):
        D = dirl.fundamental_discriminant(d)
        L = float(dirl.L_value(1.75, D))
        j2 = J_mathlib(d, 2)
        assert j2 == 0
        assert abs(L * (1 - g2_of(d) * 2.0 ** -1.75) / (1 - j2 * 2.0 ** -1.75) - L) < 1e-12
    print("   even-d regression (denominator 1 - J(d|2)2^-s = 1): PASS")

    print("\nmultiplier (1-g2 2^-s)/(1-J(d|2)2^-s)")
    for s in (31 / 32, 1.0):
        print("   s=%-8s  d=1 mod 8 -> %.9f ;  d=5 mod 8 -> %.9f ;  d=3 mod 4 -> %.9f ;  d even -> %.9f"
              % (s, (1 - 1 * 2.0 ** (-s)) / (1 - 1 * 2.0 ** (-s)),
                 (1 + 2.0 ** (-s)) / (1 - 1 * 2.0 ** (-s)),
                 (1 - 0 * 2.0 ** (-s)) / (1 - 1 * 2.0 ** (-s)),
                 (1 - 0 * 2.0 ** (-s)) / (1 - 0 * 2.0 ** (-s))))


main()
