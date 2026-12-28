#!/usr/bin/env python3
"""Exact linear probability realization of the corrected old-cap assignment.

The latent variable L is uniform on F_2^18.  Every displayed random variable
is the linear image of L under the listed row space.  A rank-r linear image
has exactly 2^r occurring outputs, each with multiplicity 2^(18-r); its
Shannon entropy is therefore exactly r bits.  No numerical entropy estimate
is used.

The reference ranks are the corrected round-09 m3 table, in units of one bit;
its campaign normalization is six bits per unit.  This certificate does NOT
construct a direction-unique geometric graph, moving heights, a global
moving-q supremum, or legal middle-line support.
"""
from collections import Counter
from pathlib import Path
import json

N = 18

def rank(rows):
    """Rank over F_2 by exact integer pivoting."""
    pivots = {}
    for x in rows:
        while x:
            p = x.bit_length()-1
            if p in pivots:
                x ^= pivots[p]
            else:
                pivots[p] = x
                break
    return len(pivots)

def coordinates(indices):
    return [1 << i for i in indices]

# A = Q+P+R+S+T (ten dimensions), D = Q+K+E (ten dimensions).
Q = coordinates(range(0,2))
P = coordinates(range(2,4))
R = coordinates(range(4,6))
S = coordinates(range(6,8))
T = coordinates(range(8,10))
K = coordinates(range(10,14))
E = coordinates(range(14,18))
G = [S[i]^T[i] for i in range(2)]

A = Q+P+R+S+T
U = Q+P+S
Z = Q+R+T
X = P+R+G
D = Q+K+E
V = Q+K
# Y = K + graph(phi), where phi maps Q+E isomorphically to X.
# The first two graph vectors give the required one-dimensional U/Y and Z/Y
# intersections; the remaining four complete the six-dimensional image X.
Y = K + [Q[0]^P[0], Q[1]^R[0], E[0]^P[1],
         E[1]^R[1], E[2]^G[0], E[3]^G[1]]
# A fixed nine-dimensional subspace of (U+D) intersect (Z+Y).
W = [234693, 92237, 73794, 11270, 129100,
     88142, 217290, 2053, 22537]
VARIABLES = [A,U,V,D,X,Z,Y,W]
NAMES = "AUVDXZYW"
AFUNS = (0,1,4,5)  # A,U,X,Z

def bit(i): return 1 << i
def has(s,i): return bool(s & bit(i))

def closure(s):
    """Corrected one-page recovery closure, including (W,Y)->Z.

    A second slope's (S,Y)->T map is outside this one-page model.
    """
    while True:
        old = s
        if has(s,0): s |= bit(1)|bit(4)|bit(5)       # A -> U,X,Z
        if has(s,3): s |= bit(2)                     # D -> V
        if sum(has(s,i) for i in (1,4,5)) >= 2: s |= bit(0)
        if has(s,4) and has(s,3): s |= bit(6)        # X,D -> Y
        if has(s,6) and has(s,3): s |= bit(4)        # Y,D -> X
        if has(s,1) and has(s,3): s |= bit(7)        # U,D -> W
        if has(s,7) and has(s,3): s |= bit(1)        # W,D -> U
        if has(s,1) and has(s,7): s |= bit(3)        # U,W -> D
        if has(s,4) and has(s,6): s |= bit(3)        # X,Y -> D
        if has(s,7) and has(s,6): s |= bit(5)        # W,Y -> Z
        if has(s,5) and has(s,7): s |= bit(6)        # Z,W -> Y
        if has(s,5) and has(s,6): s |= bit(7)        # Z,Y -> W
        if has(s,0) and has(s,6): s |= bit(3)        # A,Y -> D
        if old == s: return s

CLOSED = {
    "0":0, "U":6, "V":6, "UV":10, "VD":10, "X":6, "VX":12,
    "Z":6, "VZ":10, "VDZ":14, "AUXZ":10, "AUVXZ":14,
    "Y":10, "UY":15, "VY":12, "UVY":15, "VDXY":16,
    "W":9, "VW":11, "UVDW":14, "XW":14, "VXW":16,
    "ZYW":15, "VZYW":15, "AUVDXZYW":18,
}
MASK = {c:bit(i) for i,c in enumerate(NAMES)}
REFERENCE = {}
for text,value in CLOSED.items():
    mask = 0 if text == "0" else sum(MASK[c] for c in text)
    assert closure(mask) == mask, text
    REFERENCE[mask] = value
assert set(REFERENCE) == {closure(s) for s in range(256)}

def reference_entropy(s):
    return REFERENCE[closure(s)]

def linear_entropy(s):
    rows = []
    for i,F in enumerate(VARIABLES):
        if has(s,i): rows += F
    return rank(rows)

# The central check: every one of the 256 subset entropies, not merely the
# closed table entries, agrees with the corrected old-cap assignment.
mismatches = []
for s in range(256):
    got,want = linear_entropy(s),reference_entropy(s)
    if got != want: mismatches.append((s,got,want))
assert not mismatches, mismatches

# Explicit recovery/data-processing checks.  Rank equality implies an exact
# linear recovery map on every one of the 2^18 latent assignments.
def recovers(given,recovered):
    return linear_entropy(given|recovered) == linear_entropy(given)
U8,X8,Z8,Y8,W8,D8,A8,V8 = map(bit,(1,4,5,6,7,3,0,2))
for z in (U8,X8,Z8):
    for t in (U8,X8,Z8):
        if z < t: assert recovers(z|t,A8)
assert recovers(D8,V8)
assert recovers(U8|V8,U8|V8)  # B=(U,V) is the displayed join.
for a,b,c in ((X8,D8,Y8),(U8,D8,W8),(Z8,W8,Y8)):
    assert recovers(a|b,c) and recovers(a|c,b) and recovers(b|c,a)
assert recovers(A8|Y8,D8)
assert recovers(U8|Z8,A8) and recovers(U8|W8,D8)
assert recovers(A8|D8,A8|U8|V8|D8|X8|Z8|Y8|W8)

# Exact scalar and old-cap values.
assert linear_entropy(A8) == linear_entropy(D8) == linear_entropy(Y8) == 10
assert linear_entropy(U8) == linear_entropy(V8) == linear_entropy(X8) == linear_entropy(Z8) == 6
assert linear_entropy(A8|D8) == 18
assert linear_entropy(U8|D8) == 14
assert linear_entropy(X8|D8) == linear_entropy(X8|Y8) == 16
assert linear_entropy(X8|V8) == 12
assert linear_entropy(Z8|Y8) == linear_entropy(Z8|W8) == 15
assert linear_entropy(W8) == 9
assert linear_entropy(Z8)+linear_entropy(W8)-linear_entropy(Z8|W8) == 0
assert linear_entropy(A8|D8)-linear_entropy(Z8|W8) == 3

# The abstract chain product law.  Put B=(U,V), C=D.  Then B has ten bits,
# A and C have four residual bits given B, and they are conditionally
# independent given B.  Uniform linear images make both residual laws uniform.
B8 = U8|V8
assert linear_entropy(B8) == 10
assert linear_entropy(A8|B8) == 14
assert linear_entropy(D8|B8) == 14
assert linear_entropy(A8|D8|B8) == 18
assert linear_entropy(A8|B8)+linear_entropy(D8|B8)-linear_entropy(A8|D8|B8)-linear_entropy(B8) == 0
assert linear_entropy(A8|B8)-linear_entropy(B8) == 4
assert linear_entropy(D8|B8)-linear_entropy(B8) == 4

# Exhaust the latent space once to check the U-fiber count and the linear-image
# multiplicity theorem on the joint variable (A,D), which is bijective.
u_counts = Counter()
ad_seen = set()
for latent in range(1<<N):
    u_value = tuple((latent & row).bit_count()%2 for row in U)
    u_counts[u_value] += 1
    ad_value = tuple((latent & row).bit_count()%2 for row in A+D)
    ad_seen.add(ad_value)
assert len(u_counts) == 64 and set(u_counts.values()) == {1<<12}
assert len(ad_seen) == 1<<18

# Conditional-product two-page sampler: choose u uniformly among the 64 U
# values, then independently and uniformly choose two of the 2^12 latent
# vectors in its fiber.  Each joint atom has probability 2^-30 and each page
# has the original 2^-18 marginal.  Hence every pair of page functions is
# conditionally independent given U, while all per-page recoveries persist.
assert rank(U) == 6 and rank(A+D) == 18 and rank(U+A+D)-rank(U) == 12
assert rank(Z+W) == 15 and rank(A+D)-rank(Z+W) == 3
assert rank(U+Z+W)-rank(U) == 12

result = {
    "latent_space": "F_2^18 with uniform probability 2^-18",
    "subset_entropy_checks": 256,
    "subset_entropy_mismatches": len(mismatches),
    "U_values": len(u_counts),
    "latent_vectors_per_U_fiber": sorted(set(u_counts.values())),
    "joint_AD_outputs": len(ad_seen),
    "joint_entropy_bits": 15,
    "K_bits": 0,
    "reverse_entropy_bits": 3,
    "conditional_product_joint_entropy_bits": 30,
    "conditional_product_cross_page_CI": "exact by independent residual sampling given U",
    "scope_warning": "abstract linear chain law only; no geometric graph, moving heights, global q-maximality, or legal middle-line support",
}
Path("linear_old_cap_realization.json").write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
print("PASS all 256 subset entropies equal the corrected old-cap assignment")
print("PASS all displayed recoveries, including (W,Y)->Z")
print("PASS exact B-conditioned independent uniform four-bit A/C residual fibers")
print("PASS exhaustive 2^18 latent control: 64 U-fibers of size 2^12; (A,D) bijective")
print("PASS exact conditional-product two-page sampler counts")
print(json.dumps(result,indent=2))
print("SCOPE: not a geometric/full-premise counterexample")
