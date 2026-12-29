#!/usr/bin/env python3
"""Exact rational check of the round-07 m3 outer-only common-shift family.

s=0, v=1, u=2, r=3, c=1, lambda=3, alpha=10, gamma=20, T={1,2}.
Every prescribed shift t in T:
  * preserves P_r(A_t)=P_r(A_0), P_u(A_t)+c d(C_t)=Y, P_s(B_t)+lambda d(C_t)=W;
  * has outer lines A_t, C_t in G;
  * has unique reconstructed middle line B_t outside G;
  * hence A_t is not in the legal first-line support S_y.
All arithmetic is exact Fraction.
"""
from fractions import Fraction as F
from collections import Counter

s, v, u, r, c = F(0), F(1), F(2), F(3), F(1)
alpha, gamma = F(10), F(20)
T = [F(1), F(2)]
T0 = [F(0)] + T

def P(t, g):
    a, d = g
    return a + t * d

def d_of(g):
    return g[1]

def line(a, d):
    return (a, d)

# lines as (a,d)
B0 = line(F(0), F(0))
A = {t: line(t, alpha - t / 3) for t in T0}
C0 = line(-gamma, gamma)
C = {F(0): C0}
for t in T:
    C[t] = line(F(0), gamma - t / 3)

G = [B0] + [A[t] for t in T0] + [C[t] for t in T0]
assert len(G) == 1 + len(T0) + len(T0) == 7
# direction uniqueness
dirs = [d_of(g) for g in G]
assert len(set(dirs)) == len(G), dirs

# original legal chain
lam = c * (r - s) / (r - u)
assert lam == 3
Z0 = P(r, A[0])
X0 = P(u, A[0])
Y0 = X0 + c * d_of(C0)
U0 = P(s, B0)
W0 = U0 + lam * d_of(C0)
assert P(s, A[0]) == P(s, B0) == 0
assert P(v, B0) == P(v, C0) == 0
assert Z0 == 30 and Y0 == 40 and W0 == 60

# shifts
rows = []
for t in T:
    # A_t, C_t are in G by construction; verify the interpolation identities
    assert P(s, A[t]) == t
    assert P(r, A[t]) == P(r, A[0])
    assert d_of(A[t]) == d_of(A[0]) - t / (r - s)
    D_t = d_of(C[t])
    assert D_t == d_of(C0) - t / lam
    Y_t = P(u, A[t]) + c * D_t
    assert Y_t == Y0
    # reconstruct B_t from (P_s=P_s(A_t)=t, P_v=P_v(C_t))
    # ambient line with P_0=t and P_1=P_1(C_t):
    V_t = P(v, C[t])
    B_t = line(t, V_t - t)  # P_0=t, P_1=t+d=V_t
    assert P(s, B_t) == P(s, A[t]) == t
    assert P(v, B_t) == V_t == P(v, C[t])
    W_t = P(s, B_t) + lam * D_t
    assert W_t == W0
    # B_t not in G
    assert B_t not in G, (t, B_t)
    # closed form from the note: B_t=(t, gamma-4t/3)
    assert B_t == line(t, gamma - 4 * t / 3)
    rows.append(dict(t=str(t), A_t=str(A[t]), B_t=str(B_t), C_t=str(C[t]),
                     Z=str(P(r, A[t])), Y=str(Y_t), W=str(W_t),
                     B_in_G=(B_t in G)))

# legal first-line support S_Y for Y=Y0: a in G such that some legal walk
# (a,B,C) has P_u(a)+c d(C)=Y0.
# Unique completion: D=(Y0-P_u(a))/c must be a direction in d(G), then
# C is the unique line with that direction, V=P_v(C), and B is uniquely
# determined by (P_s(a),V); legal iff B in G.
def unique_completion(a_line):
    D = (Y0 - P(u, a_line)) / c
    matches = [g for g in G if d_of(g) == D]
    if not matches:
        return None
    Cc = matches[0]
    Vc = P(v, Cc)
    Ua = P(s, a_line)
    Bc = line(Ua, Vc - Ua)  # P_0=Ua, P_1=Vc
    return (Bc, Cc) if Bc in G else None

S_Y = [g for g in G if unique_completion(g) is not None]
for t in T:
    assert A[t] not in S_Y
    assert unique_completion(A[t]) is None
assert A[0] in S_Y
for t in T:
    assert A[t] not in S_Y

print("round-07 common-shift family exact checks:")
for row in rows:
    print("  ", row)
print("G size", len(G), "directions unique; original chain legal;")
print("prescribed shifts preserve Z,Y,W and outer A,C; all reconstructed")
print("middle lines lie outside G, so A_t not in legal support S_Y.")
print("Legal support size:", len(S_Y), "contains A_0, excludes A_t for t in T")
print("ROUND07 SHIFT CHECK PASS")
