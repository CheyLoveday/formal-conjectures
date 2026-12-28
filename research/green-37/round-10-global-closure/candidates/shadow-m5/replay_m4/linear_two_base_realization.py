#!/usr/bin/env python3
"""Entropic two-base old-cap law with all displayed recoveries and q-caps.

Run after linear_old_cap_realization.py in the same directory.  The base import
replays the exhaustive one-page checks.  This file adds a second base T,S and
B-projection E to the SAME uniform F_2^18 probability law.  It does not merely
assign entropies: every coordinate is a linear image of the sampled latent
walk, so all Shannon and non-Shannon information inequalities hold exactly.

Scope: abstract linear chain law, not an algebraic direction-unique graph,
not moving heights, not the global moving-q supremum, and not geometric legal
middle-line support.  It is therefore not a full-premise counterexample.
"""
from fractions import Fraction
from itertools import combinations
from pathlib import Path
import json
import linear_old_cap_realization as base

rank = base.rank
A,U,V,D,X,Z,Y,W = (base.A,base.U,base.V,base.D,
                   base.X,base.Z,base.Y,base.W)
# Fixed vectors found by exact rank search, then checked below without regard
# to that search.  T is six-dimensional in A; S is nine-dimensional in
# (U+D) intersect (T+Y); E is four-dimensional in B=U+V.
T = [23, 857, 59, 908, 994, 647]
S = [81990, 190595, 188419, 218115, 126984, 227524,
     196747, 128136, 222273]
E = [7176, 1221, 4173, 15555]

# Order agrees with the checked round-09 two-base artifact.
VARIABLES = [A,U,V,D,X,Z,T,Y,W,S,E]
NAMES = ["A","U","V","D","X","Z","T","Y","W","S","E"]
IDX = {name:i for i,name in enumerate(NAMES)}
def bit(i): return 1 << i
def mask(text):
    out = 0
    for name in text.split():
        out |= bit(IDX[name])
    return out

def H(text):
    if isinstance(text,int):
        rows = []
        for i,F in enumerate(VARIABLES):
            if text>>i&1: rows += F
        return rank(rows)
    rows = []
    for name in text.split(): rows += VARIABLES[IDX[name]]
    return rank(rows)

def mi(a,b,c=""):
    return H((a+" "+c).strip())+H((b+" "+c).strip())-H((a+" "+b+" "+c).strip())-H(c)

# Every deterministic map in the full-recovery two-base closure.
def recovers(given,recovered):
    assert H(given+" "+recovered) == H(given),(given,recovered)

for name in ("U","X","Z","T"):
    recovers("A",name)
for a,b in combinations(("U","X","Z","T"),2): recovers(a+" "+b,"A")
recovers("D","V")
for a,b in combinations(("U","V","E"),2): recovers(a+" "+b,"U V E")
for triple in (("X","D","Y"),("Z","W","Y"),("T","S","Y")):
    for a,b in combinations(triple,2): recovers(a+" "+b," ".join(triple))
for a,b in combinations(("U","D","W","S"),2): recovers(a+" "+b,"U D W S")
recovers("A Y","D")
# Named mandatory maps, stated separately for audit visibility.
recovers("W Y","Z")
recovers("S Y","T")

# Saturated scalar values, in bits; divide by six for campaign normalization.
expected = {
    "A":10,"D":10,"Y":10,"U V":10,
    "U":6,"V":6,"X":6,"Z":6,"T":6,
    "A D":18,"U D":14,"X D":16,"X V":12,
    "Z Y":15,"T Y":15,"Z W":15,"T S":15,
    "Z Y T":18,"W":9,"S":9,
}
for text,value in expected.items(): assert H(text)==value,(text,H(text),value)
assert H("Z") <= 6 and H("T") <= 6 and H("E") <= 6
assert H("Z V") <= 12 and H("T V") <= 12
assert H("X E") <= 12 and H("Z E") <= 12 and H("T E") <= 12
assert H("E W") <= 12 and H("E S") <= 12
# The exact values show these are genuinely displayed-cap realizations, not
# assertions inferred from the old entropy table.
cap_values = {text:H(text) for text in
              ("Z V","T V","X E","Z E","T E","E W","E S")}

# All exact A-measurable Markov families, now including the second projection T.
afuns = ("A","U","X","Z","T")
markov_rows = 0
for k in range(1,1<<len(afuns)):
    g = " ".join(afuns[i] for i in range(len(afuns)) if k>>i&1)
    assert mi(g,"D","U") == 0,(g,"U",mi(g,"D","U"))
    assert mi(g,"D","V") == 0,(g,"V",mi(g,"D","V"))
    markov_rows += 2

# Abstract chain product law and direction recovery.
assert H("U V") == 10
assert H("A U V") == 14 and H("D U V") == 14 and H("A D U V") == 18
assert mi("A","D","U V") == 0
assert H("A U V")-H("U V") == 4
assert H("D U V")-H("U V") == 4
# C is identified with D by definition; D recovers V, and (U,V) recovers B.
# No incorrect D->U recovery is assumed.

# Both old-cap profiles and their exact residuals.
assert mi("Z","W") == mi("T","S") == 0
for z,w in (("Z","W"),("T","S")):
    assert H(z+" Y")-H("Y") == 5
    assert H("A D")-H(z+" "+w) == 3
h = Fraction(5,3)
target = h+(2*h-2)/h
assert target == Fraction(37,15)
assert Fraction(15,6)-target == Fraction(1,30)
assert Fraction(3,6)-Fraction(8,15) == -Fraction(1,30)
assert Fraction(1,30) == 1+Fraction(3,2)-target

# Genuine posterior for the abstract sampled chain.  (A,D) is bijective to
# the 2^18 latent walks.  Each O=(Z,W) or O'=(T,S) output has rank 15, hence
# exactly 2^3 equally likely walks.  Adding U recovers the walk, so these
# eight walks have distinct U values and the U-posterior is uniform.
for z,w in (("Z","W"),("T","S")):
    assert H("A D") == 18 and H(z+" "+w) == 15
    assert H("U "+z+" "+w) == 18
posterior_walks = 1 << (18-15)
assert posterior_walks == 8
# Per output o: p_o=2^-15, p_o^2=2^-30, delta_o=2^-33.
# Thus delta_o/p_o^2=1/8 and Gamma_o/p_o^2=7/8 exactly.
# The sufficient target scale at h=5/3 is 2^-(6R)=2^(-16/5).
cross_U_numerator = 7
cross_U_denominator = 8
required_cross_U = f"1-2^(-{Fraction(16,5)})"
expected_log_legal_walks_bits = 3
required_expected_log_bits = 6*Fraction(8,15)
assert required_expected_log_bits == Fraction(16,5)
assert Fraction(expected_log_legal_walks_bits)-required_expected_log_bits == -Fraction(1,5)
assert (Fraction(expected_log_legal_walks_bits)-required_expected_log_bits)/6 == -Fraction(1,30)

# Exhaustive posterior replay on every latent walk, independent of the rank
# argument above.  Integer outputs are used only as exact hash keys.
def output_value(rows,latent):
    value = 0
    for i,row in enumerate(rows):
        value |= ((latent & row).bit_count() & 1) << i
    return value

u_values = [output_value(U,l) for l in range(1<<18)]
d_values = [output_value(D,l) for l in range(1<<18)]
posterior_replay = {}
for label,zrows,wrows in (("Z_W",Z,W),("T_S",T,S)):
    fibers = {}
    for latent in range(1<<18):
        o = output_value(zrows,latent) | (output_value(wrows,latent)<<6)
        fibers.setdefault(o,[]).append((latent,u_values[latent],d_values[latent]))
    assert len(fibers) == 1<<15
    assert {len(v) for v in fibers.values()} == {8}
    same_U = cross_U = off_diagonal = 0
    for walks in fibers.values():
        assert len({u for _,u,_ in walks}) == 8
        for i in range(8):
            for j in range(i+1,8):
                li,ui,di = walks[i]
                lj,uj,dj = walks[j]
                assert li != lj and ui != uj and di != dj
                off_diagonal += 1
                # Ordered-pair contributions below include both orientations.
                cross_U += 2
        same_U += 8  # eight ordered full-walk diagonal pairs
    assert off_diagonal == (1<<15)*28
    assert same_U+cross_U == (1<<15)*64
    assert cross_U*8 == 7*(same_U+cross_U)
    posterior_replay[label] = {
        "outputs":len(fibers),"walks_per_output":8,
        "off_diagonal_unordered_pairs":off_diagonal,
        "same_U_ordered_pairs":same_U,"cross_U_ordered_pairs":cross_U,
        "all_off_diagonal_pairs_have_U_ne_and_D_ne":True,
    }

result = {
    "probability_law": "uniform on F_2^18; every variable is an exact linear image",
    "subset_entropy_scope": "all 2^11 subset entropies are entropic linear-image entropies",
    "scalar_and_cap_values_bits": {**{k:H(k) for k in expected},**cap_values,"E":H("E")},
    "markov_rows": markov_rows,
    "joint_caps": {"Z_W":15,"T_S":15,"target_times_6":float(6*target)},
    "K_bits": {"Z_W":0,"T_S":0,"required_times_6":float(6*Fraction(1,30))},
    "posterior": {
        "walks_per_output": posterior_walks,
        "distribution": "uniform, with distinct U values",
        "same_U_collision_fraction": "1/8",
        "cross_U_fraction": "7/8",
        "sufficient_target_cross_U_fraction": required_cross_U,
        "expected_log_legal_walks_bits": expected_log_legal_walks_bits,
        "required_expected_log_bits": str(required_expected_log_bits),
        "normalized_deficit": "1/30",
    },
    "exhaustive_posterior_replay": posterior_replay,
    "scope_warning": "abstract chain only; no geometric graph, growing heights, global q-maximality, or geometric legal support",
}
Path("linear_two_base_realization.json").write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
print("PASS two-base exact linear probability law: all scalar and recovery maps")
print("PASS (W,Y)->Z and (S,Y)->T; all U,D,W,S and U,V,E pair recoveries")
print("PASS all seven displayed moving-q pair caps and outer/first-cut caps")
print(f"PASS {markov_rows} exact A-measurable Markov rows")
print("PASS K=0, H(O)=15 bits, reverse entropy=3 bits on both distinct bases")
print("PASS exact abstract genuine posterior: 8 uniform walks/output; cross-U=7/8")
print("PASS exhaustive both-base posterior replay: every off-diagonal pair has U!=U' and D!=D'")
print(json.dumps(result,indent=2))
print("SCOPE: not a geometric/full-premise counterexample")
