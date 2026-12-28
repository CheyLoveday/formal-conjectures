#!/usr/bin/env python3
"""Exact controls for the posterior BSG compatibility obstruction.

The universal claims are proved in posterior_bsg_obstruction.md.  This script
checks the affine algebra and exhausts a 46,656-walk genuine finite chain.
The finite chain is a control only, NOT an asymptotic Sat(h) realization.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from math import log2

# Scalar bottleneck, exact rational arithmetic.
h = Fraction(5, 3)
a = 2*h-2
R = a-a/h
b_old = 1+1/(h-1)-h
Delta = (h-1)*(2-h)/h
assert a == Fraction(4,3) and R == Fraction(8,15)
assert b_old == Fraction(5,6) and b_old-a/h == Fraction(1,30)
assert 3*h-2-R == Fraction(37,15)
assert 3*h-2-(R-Fraction(1,30)) == Fraction(5,2)
assert Delta == Fraction(2,15)
print("PASS exact h=5/3 cap, reverse-exponent, and margin arithmetic")

# Sign-safe shift control under P_l(a,d)=a+l*d.
s, u, r, c = map(Fraction, (0, 2, 1, 2))
shift = (Fraction(7), Fraction(9))
lam = c*(r-s)/(r-u)
alpha = (u-s)/(r-s)
beta = (r-u)/(r-s)
a0 = (Fraction(3), Fraction(5))
dA = (Fraction(11), Fraction(13))
D = (Fraction(17), Fraction(19))
def add(x,y): return (x[0]+y[0],x[1]+y[1])
def sub(x,y): return (x[0]-y[0],x[1]-y[1])
def mul(t,x): return (t*x[0],t*x[1])
def proj(t,g): return add(g[0],mul(t,g[1]))
A = (a0,dA)
U = proj(s,A)
X = proj(u,A)
Z = proj(r,A)
Y = add(X,mul(c,D))
W = add(U,mul(lam,D))
At = (add(a0,mul(r/(r-s),shift)), sub(dA,mul(1/(r-s),shift)))
# This intercept formula is equivalent to P_s(A_t)=U+shift and P_r(A_t)=Z.
assert proj(s,At) == add(U,shift) and proj(r,At) == Z
assert At[1] == sub(dA,mul(1/(r-s),shift))
Dt = sub(D,mul(1/lam,shift))
Yt = add(proj(u,At),mul(c,Dt))
Wt = add(proj(s,At),mul(lam,Dt))
assert Yt == Y and Wt == W
assert add(mul(alpha,Z),mul(beta,W)) == Y
assert mul(1/alpha,sub(Y,mul(beta,W))) == Z
print("PASS d(A_t)=d(A)-t/(r-s), Y/W invariance, and (W,Y)->Z")

# Genuine finite direction-unique chain (the standard 216-line control).
U_VALUES = list(range(6))
V_VALUES = [4**j for j in range(36)]
lines = [((uu % 3, 0), (-uu, vv)) for uu in U_VALUES for vv in V_VALUES]
line_set = set(lines)
assert len(lines) == 216 and len({g[1] for g in lines}) == 216
by_direction = {g[1]:g for g in lines}
by_UV = defaultdict(list)
for g in lines: by_UV[(proj(0,g),proj(1,g))].append(g)
assert all(len(v) == 1 for v in by_UV.values())

s,v,u,c = 0,1,2,2
r,t = 1,-2
lam_r = Fraction(c*(r-s),r-u)
lam_t = Fraction(c*(t-s),t-u)
alpha_r,beta_r = Fraction((u-s),(r-s)),Fraction((r-u),(r-s))
alpha_t,beta_t = Fraction((u-s),(t-s)),Fraction((t-u),(t-s))
states = []
for B in lines:
    for A in lines:
        if proj(s,A) != proj(s,B): continue
        for C in lines:
            if proj(v,C) != proj(v,B): continue
            U,V,D = proj(s,B),proj(v,C),C[1]
            X = proj(u,A)
            Y = add(X,mul(c,D))
            states.append({
                "A":A,"B":B,"C":C,"U":U,"V":V,"D":D,"X":X,"Y":Y,
                "Z":proj(r,A),"T":proj(t,A),
                "W":add(U,mul(lam_r,D)),"S":add(U,mul(lam_t,D)),
            })
assert len(states) == 46656
print("PASS 46,656 legal walks, uniform weights, and 216 unique directions")

# Recovery checks on every legal walk.
for row in states:
    A,B,C,U,V,D,X,Y = (row[k] for k in ("A","B","C","U","V","D","X","Y"))
    Z,T,W,S = (row[k] for k in ("Z","T","W","S"))
    assert by_direction[D] == C
    assert sub(Y,X) == mul(c,D)
    assert by_UV[(U,V)][0] == B
    assert add(mul(alpha_r,Z),mul(beta_r,W)) == Y
    assert add(mul(alpha_t,T),mul(beta_t,S)) == Y
    # Both formerly omitted inverse maps are explicit.
    assert mul(1/alpha_r,sub(Y,mul(beta_r,W))) == Z
    assert mul(1/alpha_t,sub(Y,mul(beta_t,S))) == T
    assert sub(W,U) == mul(lam_r,D)
    assert sub(S,U) == mul(lam_t,D)
print("PASS (A,Y), (U,W), all Z/W/Y maps, and (S,Y)->T on every walk")

# Pair-of-projections recover A on the whole graph, not just sampled rows.
for f,g in ((lambda A:proj(s,A),lambda A:proj(u,A)),
            (lambda A:proj(s,A),lambda A:proj(r,A)),
            (lambda A:proj(s,A),lambda A:proj(t,A)),
            (lambda A:proj(u,A),lambda A:proj(r,A)),
            (lambda A:proj(u,A),lambda A:proj(t,A)),
            (lambda A:proj(r,A),lambda A:proj(t,A))):
    seen = {}
    for A in lines:
        key = (f(A),g(A))
        assert key not in seen or seen[key] == A
        seen[key] = A
print("PASS every pair of distinct U/X/Z/T projections recovers A")

# Exact A independent D | U factorization in the genuine chain law.
DEN = len(states)
nU,nAU,nDU,nADU = Counter(),Counter(),Counter(),Counter()
for row in states:
    A,D,U = row["A"],row["D"],row["U"]
    nU[U] += 1; nAU[(A,U)] += 1; nDU[(D,U)] += 1; nADU[(A,D,U)] += 1
for (A,D,U),n in nADU.items():
    assert n*nU[U] == nAU[(A,U)]*nDU[(D,U)]
print("PASS exact integer-mass conditional independence A independent D | U")

# On every O=(first projection,Y) fiber, U,A,X,D are information-equivalent.
def O(row,which): return (row[which],row["Y"])
def H_key(key):
    counts = Counter(key(row) for row in states)
    return -sum((n/DEN)*log2(n/DEN) for n in counts.values())

offdiag_checked = defaultdict(int)
for which in ("Z","T"):
    groups = defaultdict(list)
    for i,row in enumerate(states): groups[O(row,which)].append(i)
    for o,inds in groups.items():
        for name in ("U","A","X","D"):
            values = {states[i][name] for i in inds}
            assert len(values) == len(inds), (which,o,name,len(values),len(inds))
        # Off-diagonal output pairs preserve U!=U' and D!=D' (r,t != u).
        if len(inds) > 1:
            i,j = inds[0],inds[1]
            assert states[i]["U"] != states[j]["U"]
            assert states[i]["A"] != states[j]["A"]
            assert states[i]["D"] != states[j]["D"]
            offdiag_checked[which] += 1
        # Further conditioning on U leaves exactly one legal walk.
        assert len({(states[i]["U"],o) for i in inds}) == len(inds)
    HO = H_key(lambda row,q=which:O(row,q))
    HAO = H_key(lambda row,q=which:(row["A"],O(row,q)))
    HDO = H_key(lambda row,q=which:(row["D"],O(row,q)))
    HUO = H_key(lambda row,q=which:(row["U"],O(row,q)))
    HADO = H_key(lambda row,q=which:(row["A"],row["D"],O(row,q)))
    w = HAO-HO
    mi = HAO+HDO-HADO-HO
    assert abs(w-(HDO-HO)) < 1e-10
    assert abs(w-(HUO-HO)) < 1e-10
    assert abs(mi-w) < 1e-10
    print(f"PASS {which}: every output fiber has I(A;D|O)=H(A|O)=H(U|O)={w:.9f} bits")

assert offdiag_checked["Z"] and offdiag_checked["T"]
print("PASS legal off-diagonal posterior pairs exist at both bases; U and D differ")
print("PASS conditioning on (O,U) collapses each posterior to one legal walk")
print("SCOPE: exact universal algebra plus one finite genuine chain; no Sat(h), growing heights, outer-cap sequence, global moving-q supremum, or counterexample is claimed")
