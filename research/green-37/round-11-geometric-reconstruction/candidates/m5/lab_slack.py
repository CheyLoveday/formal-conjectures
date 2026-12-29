#!/usr/bin/env python3
"""Exact-entropy lab on the 216-line rational direction-unique graph (round-08 m4).
All distributions use exact Fraction masses; logs are numerical diagnostics.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from math import log2

N = 6
Uset = list(range(N))
Vset = [4**i for i in range(N*N)]
lines = [((u % 3, 0), (-u, v)) for u in Uset for v in Vset]
assert len(lines) == 216
assert len({d for _, d in lines}) == len(lines)
Nlines = len(lines)

def add(x, y): return tuple(a+b for a,b in zip(x,y))
def mul(t, x): return tuple(t*a for a in x)
def projq(t, g):
    a,d = g
    return tuple(Fraction(a[i]) + t*Fraction(d[i]) for i in range(len(a)))

p_s = lambda g: projq(Fraction(0), g)
p_v = lambda g: projq(Fraction(1), g)

deg_s = Counter(p_s(g) for g in lines)
deg_v = Counter(p_v(g) for g in lines)

s = Fraction(0); v = Fraction(1); u = Fraction(2); c = Fraction(2)
fs = defaultdict(list); fv = defaultdict(list)
for g in lines:
    fs[p_s(g)].append(g); fv[p_v(g)].append(g)

walks = []
for B in lines:
    U = p_s(B); V = p_v(B)
    wB = Fraction(1, Nlines)
    for A in fs[U]:
        for C in fv[V]:
            mass = wB * Fraction(1, len(fs[U])) * Fraction(1, len(fv[V]))
            walks.append((A,B,C,U,V,mass))
assert len(walks)==46656
assert sum(w[5] for w in walks)==1
print("walks", len(walks), "exact total mass 1")

def dist(vals):
    out = defaultdict(Fraction)
    for w,val in zip(walks, vals):
        out[val]+=w[5]
    return out

def H_vals(vals):
    d = dist(vals)
    return -sum(float(p)*log2(float(p)) for p in d.values() if p)

def H_joint(vals_list):
    return H_vals(list(zip(*vals_list)))

A_vals = [w[0] for w in walks]; B_vals=[w[1] for w in walks]; C_vals=[w[2] for w in walks]
U_vals=[w[3] for w in walks]; V_vals=[w[4] for w in walks]
D_vals=[w[2][1] for w in walks]
X_vals=[projq(u,w[0]) for w in walks]
Y_vals=[add(x, mul(c,d)) for x,d in zip(X_vals,D_vals)]

print("\nbasic entropies (unnormalized bits; /log2N):")
logN = log2(Nlines)
for name, vals in [("A",A_vals),("B",B_vals),("C",C_vals),("U",U_vals),("V",V_vals),("D",D_vals),("X",X_vals),("Y",Y_vals)]:
    hh=H_vals(vals); print(f"  H({name})={hh:.6f}  /logN={hh/logN:.6f}")
print(f"  H(X,D)={H_joint([X_vals,D_vals]):.6f} /logN={H_joint([X_vals,D_vals])/logN:.6f}")
print(f"  H(U,D)={H_joint([U_vals,D_vals]):.6f} /logN={H_joint([U_vals,D_vals])/logN:.6f}")
print(f"  H(U,X)={H_joint([U_vals,X_vals]):.6f} /logN={H_joint([U_vals,X_vals])/logN:.6f}")
print(f"  H(A,B,C)={H_vals(list(zip(A_vals,B_vals,C_vals))):.6f} /logN={H_vals(list(zip(A_vals,B_vals,C_vals)))/logN:.6f}")

q_un = H_joint([X_vals,V_vals])
iXY = H_vals(X_vals)+H_vals(Y_vals)-H_joint([X_vals,Y_vals])
print(f"\n  q=H(X,V)={q_un:.6f}; I(X;Y)={iXY:.6f}")
rhs = logN + q_un - H_vals(X_vals) - H_vals(V_vals) + iXY
print(f"  H(Y)={H_vals(Y_vals):.6f} rhs={rhs:.6f} diff={H_vals(Y_vals)-rhs:.2e}")

print("\nslope scan:")
slopes = [Fraction(-2), Fraction(-1), Fraction(-1,2), Fraction(1,2), Fraction(3,2), Fraction(2), Fraction(5,2), Fraction(3), Fraction(4)]
for r in slopes:
    if r in (s,u): continue
    lam = c*(r-s)/(r-u)
    theta = (r-s)/(u-s)
    Z_vals=[projq(r,A) for A in A_vals]
    W_vals=[add(uv, mul(lam, dv)) for uv,dv in zip(U_vals,D_vals)]
    assert all(Z_vals[i] == add(mul(1-theta,U_vals[i]), mul(theta,X_vals[i])) for i in range(len(walks)))
    alpha=(u-s)/(r-s); beta=(r-u)/(r-s)
    assert all(Y_vals[i] == add(mul(alpha,Z_vals[i]), mul(beta,W_vals[i])) for i in range(len(walks)))
    x=H_vals(Z_vals); z=H_vals(W_vals); Hzw=H_joint([Z_vals,W_vals]); K=x+z-Hzw
    Huz=H_joint([U_vals,Z_vals]); Huzw=H_vals(list(zip(U_vals,Z_vals,W_vals)))
    J=Huz+Hzw-H_vals(Z_vals)-Huzw
    w=Huzw-Hzw
    print(f"r={r} lam={lam} theta={theta}: x_r={x/logN:.6f} z_r={z/logN:.6f} H(Z,W)={Hzw/logN:.6f} K={K/logN:.6f} J={J/logN:.6f} w={w/logN:.6f}")
    print(f"    x_r+z_r={(x+z)/logN:.6f}  Hzw={Hzw/logN:.6f}  Hzw==x+z-K:{abs(Hzw-(x+z-K))<1e-9}")
    print(f"    check J+K-(z+2logN-2H(Y))/logN = {(J+K-(z+2*logN-2*H_vals(Y_vals)))/logN:.2e}")
