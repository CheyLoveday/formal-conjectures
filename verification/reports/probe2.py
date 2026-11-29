"""Verify the p = 2 Euler factor between Mathlib's jacobiSym coefficient series and the
Dirichlet L-function of the discriminant character; and test periodicity of n -> J(d|n)."""
import mpmath as mp
from numerics2 import kronecker, Lval_D, squarefree, fund_disc


def spf_sieve(N):
    spf = list(range(N + 1))
    i = 2
    while i * i <= N:
        if spf[i] == i:
            for j in range(i * i, N + 1, i):
                if spf[j] == j:
                    spf[j] = i
        i += 1
    return spf


def mathlib_jacobi_table(d, N, spf):
    """chi(n) = jacobiSym d n as Mathlib defines it: completely multiplicative with
    chi(p) = legendre(d mod p) for odd p and chi(2) = 1 if d odd else 0."""
    chi = [0] * (N + 1)
    chi[1] = 1
    for n in range(2, N + 1):
        p = spf[n]
        m = n // p
        if p == 2:
            v = 1 if d % 2 == 1 else 0
        else:
            r = d % p
            v = 0 if r == 0 else (1 if pow(r, (p - 1) // 2, p) == 1 else -1)
        chi[n] = chi[m] * v
    return chi


def report(d, N=200000):
    spf = spf_sieve(N)
    chi = mathlib_jacobi_table(d, N, spf)
    D = fund_disc(d)
    s2 = 2
    # sum_n chi(n) n^-2
    lhs = mp.fsum([mp.mpf(chi[n]) / mp.mpf(n) ** 2 for n in range(1, N + 1)])
    L2 = Lval_D(D, s2, 25)
    j2 = 1 if d % 2 == 1 else 0
    cD2 = kronecker(D, 2)
    pred = L2 * (1 - mp.mpf(cD2) / 4) / (1 - mp.mpf(j2) / 4)
    # periodicity test mod 4|d|
    per = 4 * abs(d)
    wit = [(n, chi[n], chi[n + per]) for n in range(1, min(N - per, 20000))
           if chi[n] != chi[n + per]]
    print(f"d={d:4d} D={D:5d} j2={j2} chiD(2)={cD2:+d} | sum chi(n)n^-2={mp.nstr(lhs,13)} "
          f"pred={mp.nstr(pred,13)} | periodic mod {per}? {'YES' if not wit else 'NO, witness ' + str(wit[:2])}")


if __name__ == "__main__":
    for d in (-3, 5, 7, 11, 13, 15, 23, -4, 6, -7, 21, 33):
        if not squarefree(d) or d in (1, -1):
            continue
        report(d)
