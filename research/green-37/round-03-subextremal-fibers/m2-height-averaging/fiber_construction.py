#!/usr/bin/env python3
"""Exact rank controls for the two-slope graph/distribution in note.md.

Run: python3 fiber_construction.py
All arithmetic is over GF(5). The ambient direction space is GF(5)^10.
This is a finite control for the explicitly restricted two-slope model, not
for Davis's all-heights extremal-sequence hypothesis or his three-line chain.
"""
from fractions import Fraction
import sympy as sp

P = 5
N = 10  # direction dimension; normalization log_M = 6 log_5
DIM_SCALE = 6


def mod_matrix(entries):
    return sp.Matrix(entries).applyfunc(lambda x: sp.Integer(x) % P)


def normalize(matrix):
    return matrix.applyfunc(lambda x: x % P)


def rref_gf(matrix):
    """Reduced row echelon form and pivot columns over GF(P)."""
    a = [[int(matrix[i, j]) % P for j in range(matrix.cols)]
         for i in range(matrix.rows)]
    pivots = []
    row = 0
    for col in range(matrix.cols):
        pivot = next((i for i in range(row, a.__len__()) if a[i][col] % P), None)
        if pivot is None:
            continue
        a[row], a[pivot] = a[pivot], a[row]
        a[row] = [(x * pow(a[row][col], -1, P)) % P for x in a[row]]
        for i in range(len(a)):
            if i != row and a[i][col] % P:
                factor = a[i][col] % P
                a[i] = [(x - factor * y) % P for x, y in zip(a[i], a[row])]
        pivots.append(col)
        row += 1
        if row == len(a):
            break
    return a, pivots


def rank(matrix):
    return len(rref_gf(matrix)[1])


def kernel_basis(matrix):
    a, pivots = rref_gf(matrix)
    free = [j for j in range(matrix.cols) if j not in pivots]
    basis = []
    for f in free:
        vec = [0] * matrix.cols
        vec[f] = 1
        for i, pivot in enumerate(pivots):
            vec[pivot] = (-a[i][f]) % P
        basis.append(vec)
    if not basis:
        return sp.zeros(matrix.cols, 0)
    return mod_matrix(sp.Matrix.hstack(*[sp.Matrix(v) for v in basis]).tolist())


# L0 has eigenvalue 0 on U (dim 4), -1 on V (dim 4), and 1 on R (dim 2).
L0_entries = []
for i in range(N):
    row = []
    for j in range(N):
        if i != j:
            row.append(0)
        elif i < 4:
            row.append(0)
        elif i < 8:
            row.append(-1)
        else:
            row.append(1)
    L0_entries.append(row)
L0 = mod_matrix(L0_entries)
IDENTITY = sp.eye(N)
L1 = normalize(L0 + IDENTITY)

# f(d)=(u_0+v_0,u_1), placed in output coordinates v_0,v_1.
f_entries = [[0] * N for _ in range(N)]
f_entries[4][0] = 1
f_entries[4][4] = 1
f_entries[5][1] = 1
f = mod_matrix(f_entries)
Kf = kernel_basis(f)

# Nsupport = output U (4), output v_2,v_3 (2), output R (2).
ncols = [0, 1, 2, 3, 6, 7, 8, 9]
Nsupport = sp.eye(N)[:, ncols]

# X=P_0(A), Y=f(A)+n, and D_C=Y-X. On X=x, f is the sum of a
# fixed shift and a uniform variable on F0=span(e_4,e_5); N is uniform on
# Nsupport. F0 direct-sum Nsupport is the whole space, hence Y|X=x is uniform.
F0 = sp.eye(N)[:, [4, 5]]
cover = sp.Matrix.hstack(F0, Nsupport)

# C is the line (L0(D_C),D_C), so A and C are lines in the same graph G.
# Entropy ranks below are multiplied by log(q); normalized ranks divide by 6.
KU = sp.eye(N)[:, list(range(4))]
KV = sp.eye(N)[:, list(range(4, 8))]


def conditional_rank(projection, conditioner):
    # rank P on ker(conditioner), the conditional entropy for a uniform linear law.
    return rank(projection * kernel_basis(conditioner))


assert rank(L0) == 6
assert rank(L1) == 6
assert rank(f) == 2
assert rank(Kf) == 8
assert rank(f * Kf) == 0
assert rank(cover) == 10
assert rank(KU) == 4 and rank(KV) == 4
assert rank(sp.Matrix.vstack(L0, L1)) == 10  # two projections recover A
assert rank(f * KU) == 2
assert rank(f * KV) == 1
assert rank(L0 * KU) == 0
assert rank(L1 * KV) == 0

# Source (6): X and D_C have joint rank 16 and D_C+lambda X has rank 10.
# Given X=x, Y is uniform on the whole 10-space and independent of x.
# Thus D_C=Y-X is also uniform on the whole 10-space independently of X.
rank_X = rank(L0)
rank_Y = rank(cover)
rank_joint_X_Y = rank(sp.Matrix.vstack(L0, f)) + rank(Nsupport)
assert (rank_X, rank_Y, rank_joint_X_Y) == (6, 10, 16)

# Conditional fiber values at u=0 and r=1.
rank_A_given_Y = rank(Kf)
rank_X_given_Y = conditional_rank(L0, f)
rank_P1_given_Y = conditional_rank(L1, f)
assert (rank_A_given_Y, rank_X_given_Y, rank_P1_given_Y) == (8, 6, 5)

# The other finite-field slopes demonstrate precisely what is NOT retained.
other_global = {t: rank(normalize(L0 + t * IDENTITY)) for t in range(P)}
other_conditional = {t: conditional_rank(normalize(L0 + t * IDENTITY), f)
                     for t in range(P)}
assert other_global[0] == other_global[1] == 6
assert other_global[2] == other_global[3] == 10
assert other_global[4] == 8

h = Fraction(5, 3)
a = 2 * h - 2
b = 1 + 1 / (h - 1) - h
target = a / h
assert (a, b, target) == (Fraction(4, 3), Fraction(5, 6), Fraction(4, 5))
assert b - target == Fraction(1, 30)
assert h**3 - 4*h + 2 == Fraction(-1, 27)

print("PASS: all exact GF(5) rank and rational-exponent checks")
print(f"h={h}, a={a}, b={b}, a/h={target}, b-a/h={b-target}")
print("normalized entropy ranks (rank/6):")
print("  |G|=q^10, hence H(A)=10/6")
print(f"  H(Y)={rank_Y}/6, H(A|Y)={rank_A_given_Y}/6")
print(f"  H(P_0(A)|Y)={rank_X_given_Y}/6")
print(f"  H(P_1(A)|Y)={rank_P1_given_Y}/6")
print(f"  H(X,D_C)={rank_joint_X_Y}/6")
print("global ranks by slope t:", other_global)
print("conditional ranks by slope t:", other_conditional)
print("Only slopes 0 and 1 have global projection cap rank 6 (=M).")
print("No three-line chain, growing-height cap, or source theorem counterexample is claimed.")
