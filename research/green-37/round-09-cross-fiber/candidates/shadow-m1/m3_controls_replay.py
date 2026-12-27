#!/usr/bin/env python3
"""Exact integer controls for the full-recovery two-page DFZ/Ingleton certificate.

All displayed entropies are RANK/6.  No probability law or graph is built.
Run from any directory after compiling ingleton_elimination.cpp to
ingleton_elimination.so in this file's directory (run_controls.sh does both).
"""
from pathlib import Path
from fractions import Fraction
from itertools import combinations, permutations
import ctypes
import os
import time
import numpy as np

ROOT = Path(__file__).resolve().parent
os.chdir(ROOT)
START = time.monotonic()

A,U,V,D,X,Z,Y,W = range(8)
N = 8
NAMES = "AUVDXZYW"
AFUNS = (A,U,X,Z)
def bit(i): return 1 << i
def has(s,i): return bool(s & bit(i))
def label(s): return "".join(NAMES[i] for i in range(N) if has(s,i)) or "0"

def closure(s):
    """Round-08 recovery closure on one page."""
    s = int(s)
    while True:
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
        if old == s: return s

CLOSED = {
    "0":0, "U":6, "V":6, "UV":10, "VD":10, "X":6, "VX":12,
    "Z":6, "VZ":10, "VDZ":14, "AUXZ":10, "AUVXZ":14,
    "Y":10, "UY":15, "VY":12, "UVY":15, "VDXY":16,
    "W":9, "VW":11, "UVDW":14, "XW":14, "VXW":16,
    "ZYW":15, "VZYW":15, "AUVDXZYW":18,
}
MASK = {0:0}
for i in range(N): MASK[NAMES[i]] = bit(i)
BASE_RANK = {}
for text,rank in CLOSED.items():
    mask = 0
    if text != "0":
        for ch in text: mask |= MASK[ch]
    assert closure(mask) == mask, text
    BASE_RANK[mask] = rank
assert set(BASE_RANK) == {closure(s) for s in range(256)}

def make_page(xw):
    rank = dict(BASE_RANK)
    rank[bit(X)|bit(W)] = xw
    def H(s): return rank[closure(s)]
    return rank,H

def MI(H,a,b,c=0): return H(a|c)+H(b|c)-H(a|b|c)-H(c)
def parts(H,a,b,c,f):
    iabc = MI(H,a,b,c)
    return (iabc+MI(H,a,b,f)+MI(H,c,f)-MI(H,a,b),
            iabc,MI(H,a,c,b),MI(H,b,c,a),MI(H,c,f,a))

# C3c Table 3 weights in J, I(A;B|C), I(A;C|B), I(B;C|A), I(C;F|A).
DFZ = {
    5:(2,1,3,2,0), 7:(2,3,2,1,0), 8:(2,2,3,1,0),
    33:(3,2,4,2,4), 35:(6,9,10,2,11), 56:(3,6,2,2,0),
    60:(3,2,6,2,0), 77:(4,10,9,1,0), 107:(4,9,9,1,7),
    109:(3,5,5,1,0),
}
# Original DFZ coefficients (a,b,c,d,e,f,g,h,i), independently read from
# Dougherty--Freiling--Zeger, arXiv:1104.3602, Section VIII.
ORIGINAL = {
    5:(2,3,3,2,2,0,0,2,0), 7:(2,5,2,1,2,0,0,2,0),
    8:(2,4,3,1,2,0,0,2,0), 33:(3,5,4,2,3,0,0,3,4),
    35:(6,15,10,2,6,0,0,6,11), 56:(3,9,2,2,3,0,0,3,0),
    60:(3,5,6,2,3,0,0,3,0), 77:(4,14,9,1,4,0,0,4,0),
    107:(4,13,9,1,4,0,0,4,7), 109:(3,8,5,1,3,0,0,3,0),
}
for key,(j,p,q,r,i) in DFZ.items():
    # jJ+pP+qQ+rR+iS >= 0 expands to these original coefficients.
    expanded = (j,j+p,q,r,j,0,0,j,i)
    assert expanded == ORIGINAL[key], (key,expanded,ORIGINAL[key])
print("PASS exact J/CMI decomposition coefficients against all 10 original DFZ rows (DFZ-8 uses original/Lean coefficient 1)")

RANK,H = make_page(14)

def base_checks(H):
    mono = cmi = 0
    for i in range(N):
        for c in range(256):
            if not has(c,i):
                assert H(c|bit(i)) >= H(c)
                mono += 1
    for i,j in combinations(range(N),2):
        for c in range(256):
            if c & (bit(i)|bit(j)): continue
            assert MI(H,bit(i),bit(j),c) >= 0
            cmi += 1
    markov = 0
    for mask in range(1,1<<len(AFUNS)):
        s = sum(bit(AFUNS[k]) for k in range(len(AFUNS)) if mask>>k&1)
        assert MI(H,s,bit(D),bit(U)) == 0
        assert MI(H,s,bit(D),bit(V)) == 0
        markov += 2
    values = {
        bit(A):10, bit(D):10, bit(U):6, bit(V):6, bit(X):6,
        bit(U)|bit(V):10, bit(X)|bit(V):12, bit(Y):10,
        bit(A)|bit(U):10, bit(D)|bit(V):10, bit(A)|bit(D):18,
    }
    for s,val in values.items(): assert H(s) == val
    assert H(bit(Z)) <= 6 and H(bit(W)) <= 9
    assert H(bit(Z)|bit(V)) <= 12
    assert H(bit(Z)|bit(Y)) == 15 and H(bit(Z)|bit(W)) == 15
    assert MI(H,bit(Z),bit(W)) == 0
    assert H(bit(Z)|bit(Y))-H(bit(Y)) == 5
    assert H(bit(A)|bit(Y))-H(bit(Z)|bit(Y)) == 3
    return mono,cmi,markov

assert base_checks(H) == (1024,1792,30)
print("PASS corrected full-recovery page: 1024 monotonicity + 1792 Shannon CMI + 30 Markov identities")

# The new primary-source constraint really excludes the old assignment.
w77 = DFZ[77]
def dfz_value(H,key,inds):
    weights = DFZ[key]
    vv = parts(H,*[bit(i) for i in inds])
    return sum(a*b for a,b in zip(weights,vv))
value77 = dfz_value(H,77,(W,U,X,Y))
assert value77 == 5
print(f"PASS primary-source diagnostic: DFZ-77(W,U,X,Y)={value77}/6 on the corrected old-cap page")

# Exact scalar target and non-improvement budget.
h = Fraction(5,3)
target_joint = h + (2*h-2)/h
assert target_joint == Fraction(37,15)
assert Fraction(15,6) == Fraction(5,2)
assert Fraction(15,6)-target_joint == Fraction(1,30)
assert Fraction(3,6) == Fraction(1,2)
assert Fraction(8,15)-Fraction(3,6) == Fraction(1,30)
assert Fraction(5,6)-Fraction(4,5) == Fraction(1,30)
required_K = 1+Fraction(3,2)-h-Fraction(4,5)
assert required_K == Fraction(1,30)
print("PASS h=5/3 residuals: joint 5/2 vs 37/15; b 5/6 vs 4/5; w 1/2 vs 8/15; K 0 vs 1/30 (all deficit 1/30)")

# Complete grouped page Ingleton check.  Every coordinate is assigned to at
# most one of A,B,C,F; all four groups are nonempty.  Closure makes this cover
# arbitrary vector-group arguments.
def grouped_ingleton(H):
    total = 0
    minimum = 10**9
    for code in range(5**N):
        groups = [0,0,0,0]
        q = code
        for i in range(N):
            digit = q%5
            q //= 5
            if digit: groups[digit-1] |= bit(i)
        if not all(groups): continue
        j = parts(H,*groups)[0]
        assert j >= 0, (groups,j)
        minimum = min(minimum,j)
        total += 1
    assert total == 166824
    return total,minimum
count,jmin = grouped_ingleton(H)
print(f"PASS corrected old-cap page: all {count} ordered disjoint vector-group Ingleton quadruples (minimum {jmin})")

# Two pages share U.  Coordinates are 1A,1U,...,1W and 2A,2V,...,2W.
names = ["1"+c for c in NAMES] + ["2"+c for c in NAMES if c != "U"]
coords = {name:1<<i for i,name in enumerate(names)}
NQ = len(names)
U8 = bit(U)

def pages(g):
    p1 = p2 = 0
    for i,name in enumerate(names):
        if g>>i&1:
            c = bit(NAMES.index(name[1]))
            if name[0] == "1": p1 |= c
            else: p2 |= c
    return p1,p2

def qclose(g):
    """Idempotent fixed point of within-page recoveries and shared-U transfer."""
    p1,p2 = pages(g)
    while True:
        old = (p1,p2)
        if (p1&U8) or (p2&U8): p1 |= U8; p2 |= U8
        p1 = closure(p1)
        p2 = closure(p2)
        if (p1&U8) or (p2&U8): p1 |= U8; p2 |= U8
        if (p1,p2) == old: break
    out = 0
    for i,name in enumerate(names):
        c = bit(NAMES.index(name[1]))
        p = p1 if name[0] == "1" else p2
        if p&c: out |= 1<<i
    return out

def qraw(g):
    p1,p2 = pages(qclose(g))
    independent = H(p1)+H(p2)
    glued = H(p1|U8)+H(p2|U8)-H(U8)
    return min(independent,glued)

QCL = [qclose(g) for g in range(1<<NQ)]
QH = [qraw(g) for g in range(1<<NQ)]
assert all(QCL[QCL[g]] == QCL[g] for g in range(1<<NQ))
assert all(QH[g] == QH[QCL[g]] for g in range(1<<NQ))
def Q(g): return QH[g]
def QI(a,b,c=0): return Q(a|c)+Q(b|c)-Q(a|b|c)-Q(c)

# Page restriction is exactly the corrected old-cap page.
def global1(s):
    out = 0
    for i,c in enumerate(NAMES):
        if s>>i&1: out |= coords["1"+c]
    return out
def global2(s):
    out = 0
    for i,c in enumerate(NAMES):
        if s>>i&1 and c != "U": out |= coords["2"+c]
    return out
G1 = [global1(s) for s in range(256)]
G2 = [global2(s) for s in range(256)]
for s in range(256):
    assert Q(G1[s]) == H(s)
    assert Q(G2[s]|coords["1U"]) == H(s|U8)

mono = cmi = 0
for i in range(NQ):
    for c in range(1<<NQ):
        if c>>i&1: continue
        assert Q(c|1<<i) >= Q(c)
        mono += 1
for i,j in combinations(range(NQ),2):
    for c in range(1<<NQ):
        if c&((1<<i)|(1<<j)): continue
        assert QI(1<<i,1<<j,c) >= 0
        cmi += 1
assert (mono,cmi) == (245760,860160)
print(f"PASS two-page Shannon polymatroid: {mono} monotonicity + {cmi} elemental CMI checks")

# Full conditional-copy interface: every pair of page functions is CI given U.
ci_total = 0
for s in range(256):
    for t in range(256):
        assert QI(G1[s]|coords["1U"],G2[t]|coords["1U"],coords["1U"]) == 0
        ci_total += 1
assert ci_total == 65536
P1 = G1[255]
P2 = G2[255]
FULL = (1<<NQ)-1
assert Q(FULL) == 30 and Q(P1) == Q(P2) == 18 and Q(coords["1U"]) == 6
O1 = coords["1Z"]|coords["1W"]
O2 = coords["2Z"]|coords["2W"]
assert Q(O1) == Q(O2) == 15
assert QI(coords["1Z"],coords["1W"]) == QI(coords["2Z"],coords["2W"]) == 0
cross_residual = Q(O1|O2|coords["1U"])-Q(O1|coords["1U"])
assert cross_residual == 12
print(f"PASS all {ci_total} page-function CI pairs given U; each page keeps old cap and K=0")
print(f"PASS cross-fiber nondegeneracy: H(O2|O1,U)={cross_residual}/6=2, versus same-base w=3/6=1/2")

# Independent singleton cross-page DFZ and Matus checks (the stronger lattice
# certificate below implies them, so these are diagnostic redundancy).
def matus_at(v,s):
    j,p,q,r,_ = v
    return s*j+s*(s+1)*(p+q)//2+r

def matus_violation(v):
    j,p,q,r,_ = v
    k = p+q
    if k == 0:
        if j >= 0: return None
        threshold = Fraction(-r,j)
        s = max(1,threshold.numerator//threshold.denominator+1)
        assert matus_at(v,s) < 0
        return s
    # Convex quadratic: the integer minimum is at floor/ceil of the exact
    # real vertex, clipped to s>=1.
    vertex = Fraction(k-2*j,2*k)
    floor = vertex.numerator//vertex.denominator
    for s in {1,max(1,floor),max(1,floor+1)}:
        if matus_at(v,s) < 0: return s
    return None

singleton_total = 0
for inds in permutations(range(NQ),4):
    vv = parts(Q,*[1<<i for i in inds])
    for weights in DFZ.values():
        assert sum(a*b for a,b in zip(weights,vv)) >= 0
    assert matus_violation(vv) is None
    singleton_total += 1
assert singleton_total == 32760
print(f"PASS diagnostic redundancy: all {singleton_total} singleton ordered quadruples satisfy all 10 DFZ rows and Matus(s>=1)")

# Closed-state lattice.  Fixed-point closure makes intersections closed, so
# meet is literal intersection and join is closure of union.
states = sorted(set(QCL))
index = {g:i for i,g in enumerate(states)}
n = len(states)
assert n == 353
join = np.empty((n,n),dtype=np.int32)
meet = np.empty((n,n),dtype=np.int32)
hrank = np.array([Q(g) for g in states],dtype=np.int64)
for i,a in enumerate(states):
    for j,b in enumerate(states):
        join[i,j] = index[qclose(a|b)]
        assert qclose(a&b) == (a&b)
        meet[i,j] = index[a&b]
assert np.array_equal(join[0],np.arange(n))
assert np.array_equal(join,join.T) and np.array_equal(meet,meet.T)
assert np.all(hrank[join] >= hrank[:,None])
assert np.all(hrank[:,None]+hrank[None,:] >= hrank[join]+hrank[meet])
print(f"PASS {n} closed states: all {n*n} joins/meets, monotonicity and submodularity matrix checks")

# Conservative exact-integer Ingleton elimination.  It does not enumerate the
# n^4 rows: zero candidates proves every ordered closed quadruple is safe by
# the four elimination lemmas documented in the C++ source.
arrays = [np.ascontiguousarray(t,dtype=d) for t,d in
          [(join,np.int32),(meet,np.int32),(hrank,np.int64)]]
lib = ctypes.CDLL(str(ROOT/"ingleton_elimination.so"))
row = (ctypes.c_int*4)()
candidates = lib.check(n,*(ctypes.c_void_p(a.ctypes.data) for a in arrays),1,row)
assert candidates == 0, tuple(row)
print(f"PASS exact elimination: zero candidates, certifying Ingleton>=0 on all {n**4} ordered closed quadruples")
print("CONSEQUENCE: every encoded vector-group instance of all 10 DFZ rows and Matus(s>=1) is nonnegative by the verified decompositions")
print("ALL CORE EXACT CONTROLS PASS")
print(f"elapsed_seconds={time.monotonic()-START:.3f}")
print("SCOPE: entropy assignment only; no graph/probability law, moving heights, global q-supremum, mixed cross-page scalars, legal support, or genuine sampled-walk posterior")
