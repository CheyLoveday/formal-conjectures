#!/usr/bin/env python3
"""Exact integer audit of the preliminary m4 no-Type-I entropy vector.

Reads model_lp_no_typeI_solution.npz in the current directory.  Every stored
entropy must be within 1e-6 of an integer at scale 30, then all arithmetic is
integer.  Type-I Ingleton is deliberately not imposed (its unconditional
independence premise is only asymptotic).  This is an entropy-assignment audit,
not a probability-law or graph realization.
"""
from itertools import combinations, permutations
import numpy as np
A,U,V,D,X,Z,T,Y,W,S,E=range(11)
names=['A','U','V','D','X','Z','T','Y','W','S','E']
n=len(names); N=1<<n; AFUNS=(A,U,X,Z,T)
def bit(i): return 1<<i
def has(s,i): return bool(s&bit(i))
def label(s): return ''.join(names[i] for i in range(n) if has(s,i)) or '0'
def closure(s):
    s=int(s)
    while True:
        old=s
        if has(s,A): s|=sum(bit(i) for i in AFUNS)
        if has(s,D): s|=bit(V)
        if has(s,E) and (has(s,U) or has(s,V)): s|=bit(U)|bit(V)|bit(E)
        if has(s,U) and has(s,V): s|=bit(E)
        if sum(has(s,i) for i in (U,X,Z,T))>=2: s|=bit(A)
        if sum(has(s,i) for i in (X,D,Y))>=2: s|=bit(X)|bit(D)|bit(Y)
        if sum(has(s,i) for i in (U,D,W,S))>=2: s|=bit(U)|bit(D)|bit(W)|bit(S)
        if has(s,Z) and has(s,W): s|=bit(Y)
        if has(s,Z) and has(s,Y): s|=bit(W)
        if has(s,T) and has(s,S): s|=bit(Y)
        if has(s,T) and has(s,Y): s|=bit(S)
        if has(s,A) and has(s,Y): s|=bit(D)
        if s==old: return s

z=np.load('model_lp_no_typeI_solution.npz')
R={}
for s,v in zip(z['closed'],z['x']):
    k=int(round(float(v)))
    assert abs(float(v)-k)<1e-6,(s,v,k)
    R[int(s)]=k
assert set(R)=={closure(s) for s in range(N)}
def H(s): return R[closure(s)]
def MI(a,b,c=0): return H(a|c)+H(b|c)-H(a|b|c)-H(c)
def residual(C,B,Xv,Yv): return MI(C,B)-MI(C,B,Xv)-MI(C,B,Yv)-MI(Xv,Yv)
def ZYfun(u,v,z,x): return 2*MI(u,v)-MI(z,x)-MI(z,u|v)-3*MI(u,v,z)-MI(u,v,x)
def MMRVfun(u,v,z,xs):
    val=len(xs)*(MI(u,v)-MI(u,v,z))-MI(u|v,z); xm=0
    for xx in xs: val-=MI(u,v,xx)+H(xx); xm|=xx
    return val+H(xm)

bad=[]; counts={}
def upd(key,val,witness):
    counts[key]=counts.get(key,0)+1
    if val<0: bad.append((key,val,witness))
def require(ok,msg):
    if not ok: raise AssertionError(msg)

# Exact scalar premises encoded by model_lp_no_typeI.py.
for ss,val in [(bit(A),50),(bit(D),50),(bit(U)|bit(V),50),(bit(Y),50),
               (bit(U),30),(bit(V),30),(bit(X),30),(bit(A)|bit(D),90),
               (bit(U)|bit(D),70),(bit(X)|bit(D),80),(bit(X)|bit(V),60),
               (bit(T)|bit(Y),75)]:
    require(H(ss)==val,('scalar',label(ss),H(ss),val))
for zz in (Z,T):
    require(H(bit(zz))<=30,('outer',names[zz]))
    require(H(bit(zz)|bit(V))<=60,('q ZV',names[zz]))
for ww in (W,S):
    require(H(bit(ww))<=45,('first cut',names[ww]))
    require(H(bit(E)|bit(ww))<=60,('moving q E/channel',names[ww]))
for zz in (X,Z,T): require(H(bit(zz)|bit(E))<=60,('moving q E/A',names[zz]))
require(H(bit(E))<=30,'outer E')
require(H(bit(Z)|bit(Y))==75,'old joint cap boundary')
require(MI(bit(Z),bit(W))==0,'K=0')
require(H(bit(A)|bit(Y))-H(bit(Y))==40,'a_y=4/3')
require(H(bit(A)|bit(Y))-H(bit(Z)|bit(Y))==15,'w=1/2')

for i in range(n):
    for c in range(N):
        if not has(c,i): upd('mono',H(c|bit(i))-H(c),(i,c))
for i,j in combinations(range(n),2):
    for c in range(N):
        if c&(bit(i)|bit(j)): continue
        upd('CMI',MI(bit(i),bit(j),c),(i,j,c))
for mask in range(1,1<<len(AFUNS)):
    ss=sum(bit(AFUNS[k]) for k in range(len(AFUNS)) if mask>>k&1)
    require(MI(ss,bit(D),bit(U))==0,('CI_U',ss))
    require(MI(ss,bit(D),bit(V))==0,('CI_V',ss))
    counts['CI']=counts.get('CI',0)+2
    for bb in range(N):
        upd('cIng',-residual(bit(V),bb,ss,bit(D)),('V',ss,bb))
    if closure(ss|bit(V))&bit(U):
        for bb in range(N):
            upd('cIng',-residual(bit(U),bb,ss,bit(V)),('U',ss,bb))
for ii in permutations(range(n),4):
    upd('ZY',-ZYfun(*(bit(i) for i in ii)),ii)
for order in (2,3):
    for iu,iv in combinations(range(n),2):
        for iz in range(n):
            if iz in (iu,iv): continue
            rest=[i for i in range(n) if i not in (iu,iv,iz)]
            for ixs in combinations(rest,order):
                upd('MMRV',-MMRVfun(bit(iu),bit(iv),bit(iz),[bit(i) for i in ixs]),(iu,iv,iz,ixs))
print('counts',counts)
print('bad count',len(bad))
for row in bad[:20]: print('VIOLATION',row)
print('H(Z,Y)=75/30=5/2; K=0; w=15/30=1/2; target is 37/15, K>=1/30, w>=8/15')
if bad: raise SystemExit(1)
print('PASS encoded scalar/recovery/CI/Shannon/conditional-Ingleton/singleton-ZY/MMRV audit')
print('SCOPE: entropy assignment only; Type-I and grouped MMRV not checked here; no genuine law.')
