#!/usr/bin/env python3
"""Search the checked round-09 shared-U old-cap polymatroid for untested
vector-group Zhang--Yeung/MMRV violations. Exact integer arithmetic for
reported hits; NumPy is used only to prioritize candidates.

This is a falsification/search control, not a full-premise graph construction.
"""
from pathlib import Path
import argparse
import json
import numpy as np

A,U,V,D,X,Z,Y,W = range(8)
NAMES = "AUVDXZYW"
AFUNS = (A,U,X,Z)
def bit(i): return 1 << i
def has(s,i): return bool(s & bit(i))

def closure(s):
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
for i in range(8): MASK[NAMES[i]] = bit(i)
BASE_RANK = {}
for text,rank in CLOSED.items():
    mask = 0
    if text != "0":
        for ch in text: mask |= MASK[ch]
    BASE_RANK[mask] = rank
assert set(BASE_RANK) == {closure(s) for s in range(256)}
def H(s): return BASE_RANK[closure(s)]

names = ["1"+c for c in NAMES] + ["2"+c for c in NAMES if c != "U"]
NQ = len(names)
U8 = bit(U)
charbit = {c:bit(i) for i,c in enumerate(NAMES)}
coord = {name:1<<i for i,name in enumerate(names)}

def pages(g):
    p1 = p2 = 0
    for i,name in enumerate(names):
        if g>>i&1:
            c = charbit[name[1]]
            if name[0] == "1": p1 |= c
            else: p2 |= c
    return p1,p2

def qclose(g):
    p1,p2 = pages(g)
    while True:
        old = (p1,p2)
        if (p1&U8) or (p2&U8): p1 |= U8; p2 |= U8
        p1,p2 = closure(p1),closure(p2)
        if (p1&U8) or (p2&U8): p1 |= U8; p2 |= U8
        if (p1,p2) == old: break
    out = 0
    for i,name in enumerate(names):
        c = charbit[name[1]]
        p = p1 if name[0] == "1" else p2
        if p&c: out |= 1<<i
    return out

def qraw(g):
    p1,p2 = pages(qclose(g))
    return min(H(p1)+H(p2), H(p1|U8)+H(p2|U8)-H(U8))

QCL = [qclose(g) for g in range(1<<NQ)]
QH = [qraw(g) for g in range(1<<NQ)]
STATES = sorted(set(QCL))
INDEX = {g:i for i,g in enumerate(STATES)}
NS = len(STATES)
assert NS == 353
RANK = np.array([QH[g] for g in STATES],dtype=np.int16)
JOIN = np.empty((NS,NS),dtype=np.int16)
for i,a in enumerate(STATES):
    for j,b in enumerate(STATES): JOIN[i,j] = INDEX[QCL[a|b]]

def label_state(i):
    g = STATES[int(i)]
    return "|".join(names[j] for j in range(NQ) if g>>j&1) or "0"

def mi(a,b,c=0):
    return QH[a|c]+QH[b|c]-QH[a|b|c]-QH[c]

def zy_exact(a,b,c,d):
    # Positive means a violation of the usual nonnegativity inequality.
    return (2*mi(a,b)-mi(c,d)-mi(c,a|b)-3*mi(a,b,c)-mi(a,b,d))

def mmrv_exact(a,b,c,xs):
    xm = 0
    value = len(xs)*(mi(a,b)-mi(a,b,c))-mi(a|b,c)
    for x in xs:
        value -= mi(a,b,x)+QH[x]
        xm |= x
    return value+QH[xm]

def zy_batch(a,b,c,d):
    jab=JOIN[a,b]; jac=JOIN[a,c]; jbc=JOIN[b,c]
    jabc=JOIN[jab,c]; jad=JOIN[a,d]; jbd=JOIN[b,d]
    jabd=JOIN[jab,d]; jcd=JOIN[c,d]; jcab=JOIN[c,jab]
    return (2*(RANK[a]+RANK[b]-RANK[jab])
            -(RANK[c]+RANK[d]-RANK[jcd])
            -(RANK[c]+RANK[jab]-RANK[jcab])
            -3*(RANK[jac]+RANK[jbc]-RANK[jabc]-RANK[c])
            -(RANK[jad]+RANK[jbd]-RANK[jabd]-RANK[d]))

def search_zy(samples,seed,chunk):
    rng=np.random.default_rng(seed)
    best=-10**9; bestq=None; hits=[]
    done=0
    while done<samples:
        n=min(chunk,samples-done)
        q=rng.integers(0,NS,size=(4,n),dtype=np.int32)
        vals=zy_batch(*q)
        k=int(np.argmax(vals))
        if int(vals[k])>best:
            best=int(vals[k]); bestq=tuple(int(x[k]) for x in q)
        where=np.flatnonzero(vals>0)
        for k in where[:max(0,20-len(hits))]:
            qq=tuple(int(x[k]) for x in q)
            vv=zy_exact(*(STATES[i] for i in qq))
            assert vv==int(vals[k])
            hits.append({"value_over_6":vv,"state_indices":qq,
                         "groups":[label_state(i) for i in qq]})
            if len(hits)>=20: break
        done+=n
        if hits: break
    return {"family":"ZY","sampled":done,"worst_value_over_6":best,
            "worst_state_indices":bestq,
            "worst_groups":None if bestq is None else [label_state(i) for i in bestq],
            "hits":hits}

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--samples",type=int,default=2000000)
    ap.add_argument("--seed",type=int,default=20261028)
    ap.add_argument("--chunk",type=int,default=100000)
    ap.add_argument("--output",default="nonshannon_search.json")
    args=ap.parse_args()
    result=search_zy(args.samples,args.seed,args.chunk)
    Path(args.output).write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(result,indent=2))
    # No hit is an expected negative-search outcome, so keep exit status zero;
    # the JSON records that no universal conclusion follows from sampling.
    raise SystemExit(0)
if __name__ == "__main__": main()
