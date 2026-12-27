#!/usr/bin/env python3
"""Round-08 legacy suite with the missing (W,Y)->Z recovery restored.
Derived read-only from candidates/m2/certificate.py; canonical bytes unchanged.
"""
"""Exact adverse polytope certificate for the saturated three-line chain.

Six times every entropy is an integer rank in RANK.  No probability law is
constructed here.  The script proves feasibility of the displayed polyhedral
relaxation, not a graph or sampled-walk counterexample.
"""
from itertools import combinations, permutations
from math import perm
from time import monotonic

A,U,V,D,X,Z,Y,W = range(8)
N = 8
NAMES = "AUVDXZYW"
AFUNS = (A,U,X,Z)

def bit(i): return 1 << i
def has(s,i): return bool(s & bit(i))
def label(s): return "".join(NAMES[i] for i in range(N) if has(s,i)) or "0"

def closure(s):
    s = int(s)
    changed = True
    while changed:
        old = s
        if has(s,A): s |= bit(U)|bit(X)|bit(Z)
        if has(s,D): s |= bit(V)
        if sum(has(s,i) for i in (U,X,Z)) >= 2: s |= bit(A)
        if has(s,X) and has(s,D): s |= bit(Y)
        if has(s,Y) and has(s,D): s |= bit(X)
        if has(s,U) and has(s,D): s |= bit(W)
        if has(s,W) and has(s,D): s |= bit(U)
        if has(s,U) and has(s,W): s |= bit(D)
        if has(s,X) and has(s,Y): s |= bit(D)
        if has(s,W) and has(s,Y): s |= bit(Z)
        if has(s,Z) and has(s,W): s |= bit(Y)
        if has(s,Z) and has(s,Y): s |= bit(W)
        if has(s,A) and has(s,Y): s |= bit(D)
        changed = old != s
    return s

# Ranks on all nonempty closed subsets; values are 6*H at h=5/3.
CLOSED = {
    "0":0, "U":6, "V":6, "UV":10, "VD":10, "X":6, "VX":12,
    "Z":6, "VZ":10, "VDZ":14, "AUXZ":10, "AUVXZ":14,
    "Y":10, "UY":15, "VY":12, "UVY":15, "VDXY":16,
    "W":9, "VW":11, "UVDW":14, "XW":14, "VXW":16,
    "ZYW":15, "VZYW":15, "AUVDXZYW":18,
}
MASK = {0:0}
for i in range(N): MASK[NAMES[i]] = bit(i)
RANK = {}
for text,rank in CLOSED.items():
    mask = 0
    if text != "0":
        for ch in text: mask |= MASK[ch]
    assert closure(mask) == mask, text
    RANK[mask] = rank
assert set(RANK) == {closure(s) for s in range(256)}

def H(s): return RANK[closure(s)]
def MI(a,b,c=0): return H(a|c)+H(b|c)-H(a|b|c)-H(c)
def ZY(u,v,z,x):
    return (2*MI(u,v)-MI(z,x)-MI(z,u|v)
            -3*MI(u,v,z)-MI(u,v,x))
def MMRV(u,v,z,xs):
    xm = 0
    value = len(xs)*(MI(u,v)-MI(u,v,z))-MI(u|v,z)
    for x in xs:
        value -= MI(u,v,x)+H(x)
        xm |= x
    return value+H(xm)

def require(ok,message):
    if not ok: raise AssertionError(message)

def check_base():
    require(H(0)==0,"H(empty)")
    mono = cmi = 0
    for i in range(N):
        for c in range(256):
            if not has(c,i):
                require(H(c|bit(i)) >= H(c),f"monotonicity {i} {c}")
                mono += 1
    for i,j in combinations(range(N),2):
        for c in range(256):
            if c & (bit(i)|bit(j)): continue
            require(MI(bit(i),bit(j),c) >= 0,f"Shannon {i} {j} {c}")
            cmi += 1
    markov = 0
    for mask in range(1,1<<len(AFUNS)):
        s = sum(bit(AFUNS[k]) for k in range(len(AFUNS)) if mask>>k&1)
        require(MI(s,bit(D),bit(U)) == 0,f"A/D given U: {label(s)}")
        require(MI(s,bit(D),bit(V)) == 0,f"A/D given V: {label(s)}")
        markov += 2
    values = {
        bit(A):10, bit(D):10, bit(U):6, bit(V):6, bit(X):6,
        bit(U)|bit(V):10, bit(X)|bit(V):12, bit(Y):10,
        bit(A)|bit(U):10, bit(D)|bit(V):10, bit(A)|bit(D):18,
    }
    for s,val in values.items(): require(H(s)==val,f"scalar {label(s)}")
    require(H(bit(Z)) <= 6,"outer Z cap")
    require(H(bit(W)) <= 9,"first-cut W cap")
    require(H(bit(Z)|bit(V)) <= 12,"q-maximality pair cap")
    # Exact old-cap boundary and its residuals.
    require(H(bit(Z)|bit(Y)) == 15,"joint cap boundary")
    require(H(bit(Z)|bit(W)) == 15,"Z,W recovery boundary")
    require(MI(bit(Z),bit(W)) == 0,"zero K_r")
    require(H(bit(Z)|bit(Y))-H(bit(Y)) == 5,"b_r=5/6")
    # a_y=H(A,Y)-H(Y)=18/6-10/6=8/6; w=a_y-b_r=3/6.
    require(H(bit(A)|bit(Y))-H(bit(Y)) == 8,"a_y=4/3")
    require((H(bit(A)|bit(Y))-H(bit(Y))) -
            (H(bit(Z)|bit(Y))-H(bit(Y))) == 3,"w_r=1/2")
    print(f"PASS base: {mono} monotonicity, {cmi} Shannon CMI, "
          f"{markov} exact Markov identities, all scalar/recovery identities")
    return mono+cmi+markov


def INGLETON(x,y,z,u):
    return (-H(x|y)+H(x|z)+H(x|u)+H(y|z)+H(y|u)+H(z|u)
            -H(z)-H(u)-H(x|z|u)-H(y|z|u))

def check_conditional_ingleton():
    # If I(X;Y|C)=H(C|X,Y)=0, then for every B:
    # I(C;B) <= I(C;B|X)+I(C;B|Y)+I(X;Y).
    def residual(C,B,X,Y):
        return MI(C,B)-MI(C,B,X)-MI(C,B,Y)-MI(X,Y)
    count = 0
    v,d,u = bit(V),bit(D),bit(U)
    for mask in range(1,1<<len(AFUNS)):
        S = sum(bit(AFUNS[k]) for k in range(len(AFUNS)) if mask>>k&1)
        require(MI(S,d,v)==0 and H(v|S|d)==H(S|d),"V Ingleton premise")
        for B in range(256):
            require(residual(v,B,S,d)<=0,f"conditional Ingleton V {S} {B}")
            count += 1
        if H(u|S|v)==H(S|v):
            require(MI(S,v,u)==0,"U Ingleton premise")
            for B in range(256):
                require(residual(u,B,S,v)<=0,f"conditional Ingleton U {S} {B}")
                count += 1
    require(count==7168,"conditional Ingleton count")
    # Studeny 1cI: I(X;Y)=I(X;Y|Z)=0 implies INGLETON(X,Y|Z,T)>=0.
    # Two genuine-chain choices are (X,D|V) and (X,V|U).
    x = bit(X)
    for y,z in ((d,v),(v,u)):
        require(MI(x,y)==0 and MI(x,y,z)==0,"type-I Ingleton premise")
        for T in range(256):
            if (x|y|z)&T: continue
            require(INGLETON(x,y,z,T)>=0,f"type-I Ingleton {x} {y} {z} {T}")
            count += 1
    require(count==7168+64,"all conditional Ingleton count")
    print(f"PASS {count} conditional-Ingleton instances (7168 direct + 64 type-I)")

def check_grouped_zy():
    count = 0
    for code in range(5**N):
        groups = [0,0,0,0]
        q = code
        for i in range(N):
            digit = q%5; q //= 5
            if digit: groups[digit-1] |= bit(i)
        if not all(groups): continue
        require(ZY(*groups) <= 0,f"grouped ZY {groups}")
        count += 1
    require(count==166824,"grouped ZY count")
    print(f"PASS all {count} ordered disjoint vector-group Zhang-Yeung inequalities")

def check_grouped_mmrv(max_order=6):
    counts = []
    for order in range(2,max_order+1):
        base = order+4
        count = 0
        for code in range(base**N):
            groups = [0]*(base-1)
            q = code
            for i in range(N):
                digit = q%base; q //= base
                if digit: groups[digit-1] |= bit(i)
            if not all(groups): continue
            require(MMRV(groups[0],groups[1],groups[2],groups[3:]) <= 0,
                    f"grouped MMRV n={order} {groups}")
            count += 1
        counts.append(count)
    require(sum(counts)==871920,"grouped MMRV total count")
    print("PASS grouped MMRV counts "+str(counts)+f" (total {sum(counts)})")

def product_coords(k):
    return [tuple(bit(i) if j==copy else 0 for j in range(k))
            for copy in range(k) for i in range(N)]

def pent(a): return [(a[j],1) for j in range(len(a)) if a[j]]
def por(a,b): return tuple(a[j]|b[j] for j in range(len(a)))
def PH(a): return sum(H(s) for s in a)
def PMI(a,b,c):
    return PH(por(a,c))+PH(por(b,c))-PH(por(por(a,b),c))-PH(c)
def PZY(u,v,z,x):
    zero = (0,)*len(u)
    return (2*PMI(u,v,zero)-PMI(z,x,zero)-PMI(z,por(u,v),zero)
            -3*PMI(u,v,z)-PMI(u,v,x))
def PMMRV(u,v,z,xs):
    zero = (0,)*len(u)
    xm = zero
    value = len(xs)*(PMI(u,v,zero)-PMI(u,v,z))-PMI(por(u,v),z,zero)
    for x in xs:
        value -= PMI(u,v,x)+PH(x)
        xm = por(xm,x)
    return value+PH(xm)

def check_product_zy(k):
    coords = product_coords(k)
    zero = (0,)*k
    count = 0
    for iu,iv,iz,ix in permutations(range(k*N),4):
        value = PZY(coords[iu],coords[iv],coords[iz],coords[ix])
        require(value <= 0,f"{k}-copy ZY {(iu,iv,iz,ix)}")
        count += 1
    require(count==perm(k*N,4),"product ZY count")
    print(f"PASS {k}-copy singleton-coordinate Zhang-Yeung: {count}")

def check_two_product_mmrv(max_order=3):
    k = 2; coords = product_coords(k); zero = (0,)*k
    counts = []
    for order in range(2,max_order+1):
        count = 0
        for iu,iv in combinations(range(k*N),2):
            for iz in range(k*N):
                if iz in (iu,iv): continue
                rest = [i for i in range(k*N) if i not in (iu,iv,iz)]
                for ixs in combinations(rest,order):
                    value = PMMRV(coords[iu],coords[iv],coords[iz],
                                  [coords[i] for i in ixs])
                    require(value <= 0,f"two-copy MMRV {order} {(iu,iv,iz,ixs)}")
                    count += 1
        counts.append(count)
    require(sum(counts)==611520,"two-copy MMRV count")
    print("PASS two-copy singleton-coordinate MMRV counts "+str(counts)+
          f" (total {sum(counts)})")

def main():
    start = monotonic()
    print("Exact integer certificate: displayed entropies are RANK/6; no law is asserted.")
    check_base()
    check_conditional_ingleton()
    check_grouped_zy()
    check_grouped_mmrv()
    for k in (2,3,4): check_product_zy(k)
    check_two_product_mmrv()
    print("Residual: K=0 but required K=1/30; b=5/6 but target b=4/5; "
          "w=1/2 but target w=8/15.")
    print("ALL EXACT POLYTOPE CONTROLS PASS")
    print(f"elapsed_seconds={monotonic()-start:.3f}")
    print("SCOPE: exact adverse entropy assignment only; no genuine sampled-walk "
          "law, growing-height sequence, legal-support reservoir, or counterexample.")

if __name__ == "__main__": main()
