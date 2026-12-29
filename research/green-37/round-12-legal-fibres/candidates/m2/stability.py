#!/usr/bin/env python3
"""Weighted quantitative near-kernel/pencil stability diagnostics.

Exact rational kernel/projection computation for small rational chains,
plus high precision numerical spectral diagnostics (clearly labelled).
"""
from fractions import Fraction
from math import sqrt, pi
import numpy as np


def exact_nullspace(M):
    """M: list of rows of Fractions (m x n). Return columns of a basis of ker M."""
    m = len(M)
    n = len(M[0]) if m else 0
    A = [[Fraction(x) for x in row] for row in M]
    pivots = []
    row = 0
    for col in range(n):
        p = None
        for i in range(row, m):
            if A[i][col] != 0:
                p = i
                break
        if p is None:
            continue
        A[row], A[p] = A[p], A[row]
        pv = A[row][col]
        A[row] = [x / pv for x in A[row]]
        for i in range(m):
            if i != row and A[i][col] != 0:
                f = A[i][col]
                A[i] = [a - f * b for a, b in zip(A[i], A[row])]
        pivots.append(col)
        row += 1
        if row == m:
            break
    free = [c for c in range(n) if c not in pivots]
    basis = []
    for fc in free:
        v = [Fraction(0)] * n
        v[fc] = Fraction(1)
        for r, pc in enumerate(pivots):
            v[pc] = -A[r][fc]
        basis.append(v)
    return basis


def exact_inverse(M):
    n = len(M)
    A = [[Fraction(M[i][j]) for j in range(n)] +
         [Fraction(1 if i == j else 0) for j in range(n)] for i in range(n)]
    for col in range(n):
        p = next(i for i in range(col, n) if A[i][col] != 0)
        A[col], A[p] = A[p], A[col]
        pv = A[col][col]
        A[col] = [x / pv for x in A[col]]
        for i in range(n):
            if i != col and A[i][col] != 0:
                f = A[i][col]
                A[i] = [a - f * b for a, b in zip(A[i], A[col])]
    return [row[n:] for row in A]


def pencil_matrices(ch):
    cols = sorted(ch.fib_s.keys())
    rows = sorted(ch.fibre_r.keys())
    ci = {u: i for i, u in enumerate(cols)}
    ri = {z: i for i, z in enumerate(rows)}
    nU, nZ, N = len(cols), len(rows), ch.N
    piU = [Fraction(len(ch.fib_s[u]), N) for u in cols]
    piZ = [Fraction(len(ch.fibre_r[z]), N) for z in rows]
    n_z = [len(ch.fibre_r[z]) for z in rows]
    P = [[Fraction(0)] * nU for _ in range(nZ)]
    for z in rows:
        nz = len(ch.fibre_r[z])
        for A in ch.fibre_r[z]:
            u = ch.P(ch.s, A)
            P[ri[z]][ci[u]] = Fraction(1, nz)
    return cols, rows, piU, piZ, P


def exact_kernel_and_projector(ch):
    cols, rows, piU, piZ, P = pencil_matrices(ch)
    nU = len(cols)
    basis = exact_nullspace(P)
    k = len(basis)
    if k == 0:
        return dict(cols=cols, rows=rows, piU=piU, piZ=piZ, P=P,
                    kernel_basis=[], proj=None)
    # Gram G_ab = sum_u piU[u] B[a][u] B[b][u]
    G = [[sum(piU[u] * basis[a][u] * basis[b][u] for u in range(nU))
          for b in range(k)] for a in range(k)]
    Ginv = exact_inverse(G)
    # Build projector matrix Pi[i][j] = sum_{a,b} B[a][i] Ginv[a][b] sum_l? 
    # Pi v = B G^{-1} B^T W v. Matrix entries:
    # Pi_{i,j} = sum_{a,b} B[a][i] Ginv[a][b] B[b][j] * piU[j]
    proj = [[Fraction(0)] * nU for _ in range(nU)]
    for i in range(nU):
        for j in range(nU):
            val = Fraction(0)
            for a in range(k):
                if basis[a][i] == 0:
                    continue
                for b in range(k):
                    if basis[b][j] == 0:
                        continue
                    val += basis[a][i] * Ginv[a][b] * basis[b][j] * piU[j]
            proj[i][j] = val
    return dict(cols=cols, rows=rows, piU=piU, piZ=piZ, P=P,
                kernel_basis=basis, proj=proj)


def exact_Qr(ch):
    """Return exact Q_r = sum_w p_W(w)^2 ||(I-Pi_ker)(r_w-1)||_{L2(pi_U)}^2."""
    data = exact_kernel_and_projector(ch)
    cols = data['cols']; piU = data['piU']; proj = data['proj']
    nU = len(cols)
    pU, pW, pUW, r = ch.exact_likelihood_ratios()
    Q = Fraction(0)
    for w, pw in pW.items():
        v = [r[w][u] - 1 for u in cols]
        if proj is None:
            g = v
        else:
            # (I-Pi)v = v - Pi v
            piv = [sum(proj[i][j] * v[j] for j in range(nU)) for i in range(nU)]
            g = [v[i] - piv[i] for i in range(nU)]
        norm2 = sum(piU[i] * g[i] * g[i] for i in range(nU))
        Q += pw * pw * norm2
    return Q, len(data['kernel_basis']), data


def numeric_spectrum(ch):
    """Smallest nonzero singular value of T in weighted L2 coordinates."""
    cols, rows, piU, piZ, P = pencil_matrices(ch)
    nU, nZ = len(cols), len(rows)
    piU_f = np.array([float(x) for x in piU])
    piZ_f = np.array([float(x) for x in piZ])
    P_f = np.array([[float(x) for x in row] for row in P])
    A = (np.sqrt(piZ_f)[:, None] * P_f *
         (1.0 / np.sqrt(piU_f)[None, :]))
    U, S, Vt = np.linalg.svd(A, full_matrices=True)
    rank = int(sum(s > 1e-11 for s in S))
    sig_plus = float(S[rank - 1]) if rank else None
    return sig_plus, rank, Vt, S, A


def numeric_Qr(ch):
    data = exact_kernel_and_projector(ch)
    cols = data['cols']; piU = np.array([float(x) for x in data['piU']])
    pU, pW, pUW, r = ch.exact_likelihood_ratios()
    sig, rank, Vt, S, A = numeric_spectrum(ch)
    # row space of A in tilde coordinates = Vt[:rank]
    Q = 0.0
    for w, pw in pW.items():
        v = np.array([float(r[w][u] - 1) for u in cols])
        ft = np.sqrt(piU) * v
        proj = np.zeros_like(ft)
        for k in range(rank):
            proj += np.dot(Vt[k], ft) * Vt[k]
        Q += float(pw) ** 2 * float(np.sum(proj * proj))
    return Q, sig, rank


def Qr_log_float(ch):
    """Float diagnostic Q_r^{log} = sum_w p_w^2 log(1/p_w) ||(I-Pi)(r_w-1)||^2."""
    import math
    data = exact_kernel_and_projector(ch)
    cols = data['cols']; piU = data['piU']; proj = data['proj']
    nU = len(cols)
    pU, pW, pUW, r = ch.exact_likelihood_ratios()
    Q = 0.0
    for w, pw in pW.items():
        v = [r[w][u] - 1 for u in cols]
        if proj is None:
            g = v
        else:
            piv = [sum(proj[i][j] * v[j] for j in range(nU)) for i in range(nU)]
            g = [v[i] - piv[i] for i in range(nU)]
        norm2 = float(sum(piU[i] * g[i] * g[i] for i in range(nU)))
        Q += float(pw) ** 2 * math.log(1.0 / float(pw)) * norm2
    return Q
