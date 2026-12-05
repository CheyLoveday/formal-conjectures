#!/usr/bin/env python3
"""Independent exact controls and small-log validator (standard library only)."""
from __future__ import annotations
import argparse
import collections
import hashlib
import math
import re
from pathlib import Path

PRIMES=(2,3,5,7,11,13,17,19,23,29,31,37)

def factor(n:int)->dict[int,int]:
    if n<1: raise ValueError("factor domain is positive integers")
    out={}
    d=2
    while d*d<=n:
        while n%d==0:
            out[d]=out.get(d,0)+1; n//=d
        d=3 if d==2 else d+2
    if n>1: out[n]=out.get(n,0)+1
    return out

def full4_factor(n:int)->bool:
    return n>=1 and all(e>=4 for e in factor(n).values())

def reduced(v:int,e:int,p:int,k:int,K:int,out:set[int])->None:
    out.add(v)
    for q in range(PRIMES.index(p)+1,len(PRIMES)):
        r=PRIMES[q]
        pe=r**4
        if pe>K//v: break
        for exponent in range(4,8):
            w=v*r**exponent
            if w>K: break
            reduced(w,exponent,r,K,out)

def kernels(K:int)->list[int]:
    if K<1: return []
    # This recursive version below does not rely on the fixed PRIMES tuple.
    ps=[]
    p=2
    while p**4<=K:
        if all(p%d for d in range(2,math.isqrt(p)+1)): ps.append(p)
        p+=1
    out=set()
    def rec(v:int,start:int)->None:
        out.add(v)
        for i in range(start,len(ps)):
            p=ps[i]
            if p**4>K//v: break
            for e in range(4,8):
                w=v*p**e
                if w>K: break
                rec(w,i+1)
    rec(1,0)
    return sorted(out)

def term_map(e:int,N:int,K:int)->dict[int,tuple[int,int]]:
    reps={}
    for A in kernels(K):
        x=1
        while A*x**e<=N:
            n=A*x**e
            old=reps.get(n)
            rep=(A,x)
            if old is None or rep<old: reps[n]=rep
            x+=1
    return reps

def signatures(mode:str)->list[tuple[int,int,int]]:
    if mode=="all":
        return [(r,s,t) for r in range(4,8) for s in range(4,8) for t in range(4,8)]
    if mode=="perm456":
        return [(r,s,t) for r in range(4,7) for s in range(4,7) for t in range(4,7)
                if len({r,s,t})==3]
    raise ValueError(mode)

def independent_search(N:int,K:int,mode:str):
    tv={e:term_map(e,N,K) for e in range(4,8)}
    allowed=collections.defaultdict(set)
    for r,s,t in signatures(mode): allowed[r,s].add(t)
    raw=[]
    pairs=0
    for (r,s),ts in sorted(allowed.items()):
        for a,(A,x) in sorted(tv[r].items()):
            for b,(B,y) in sorted(tv[s].items()):
                if a+b>N: break
                pairs+=1
                c=a+b
                for t in sorted(ts):
                    if c not in tv[t]: continue
                    C,z=tv[t][c]
                    raw.append((a,b,c,r,s,t,A,B,C,x,y,z,math.gcd(a,b),int(a!=b),
                                int(a!=b and math.gcd(a,b)==1)))
    valid=[h for h in raw if h[-1]]
    return pairs,raw,valid,tv

def selftest(bound:int)->None:
    positives=[1,16,81,2**4*3**5]
    negatives=[2,4,8,2**4*3**3]
    assert all(full4_factor(n) for n in positives)
    assert not any(full4_factor(n) for n in negatives)
    assert full4_factor(16) and full4_factor(81) and not full4_factor(97)
    assert 16+81==97
    print("PREDICATE_CONTROLS positive",positives,"adverse",negatives,"triple",(16,81,97))

    # Independent smallest-prime-factor sieve for the interval oracle.
    spf=list(range(bound+1))
    spf[0]=0
    if bound>=1: spf[1]=1
    for p in range(2,math.isqrt(bound)+1):
        if spf[p]==p:
            for n in range(p*p,bound+1,p):
                if spf[n]==n: spf[n]=p
    def fast_full(n:int)->bool:
        while n>1:
            p=spf[n]; e=0
            while n%p==0: n//=p; e+=1
            if e<4: return False
        return True
    oracle={n for n in range(1,bound+1) if fast_full(n)}
    generated=set()
    for A in kernels(bound):
        x=1
        while A*x**4<=bound:
            generated.add(A*x**4); x+=1
    assert generated==oracle,(len(generated),len(oracle),sorted(generated^oracle)[:30])
    # A second oracle directly calls trial division on every integer.
    direct={n for n in range(1,bound+1) if full4_factor(n)}
    assert direct==oracle
    kernel_brute={n for n in range(1,bound+1)
                  if all(4<=e<=7 for e in factor(n).values())}|{1}
    assert set(kernels(bound))==kernel_brute
    assert len(kernels(bound))==len(set(kernels(bound)))
    print("GENERATOR_EQUALITY bound",bound,"4-full",len(oracle),"reduced-kernels",len(kernels(bound)))
    print("DUPLICATE_CONTROL 16 representations",[(A,x) for A in kernels(256) for x in range(1,5) if A*x**4==16])

def parse_raw(line:str):
    # raw grammar is fixed and deliberately verbose to prevent column ambiguity.
    m=re.fullmatch(r"RAW (\d+) (\d+) (\d+) exponents (\d+) (\d+) (\d+) coeff (\d+) (\d+) (\d+) bases (\d+) (\d+) (\d+) gcd\(a,b\) (\d+) distinct (\d+) VALID (\d+)",line)
    if not m: raise ValueError("bad RAW line: "+line)
    return tuple(map(int,m.groups()))

def validate_log(path:Path,N:int,K:int,mode:str)->None:
    text=path.read_text()
    assert f"PARAM N {N} K {K} mode {mode}" in text
    pairs,raw,valid,tv=independent_search(N,K,mode)
    logged=[parse_raw(line) for line in text.splitlines() if line.startswith("RAW ")]
    assert sorted(logged)==sorted(raw),(len(logged),len(raw),sorted(set(logged)^set(raw))[:5])
    for e in range(4,8):
        assert f"TERMS exponent {e} deduplicated {len(tv[e])}" in text
    # Sum each pair's count instead of comparing only a hash total.
    pair_counts={}
    for line in text.splitlines():
        if line.startswith("END_PAIR "):
            fields=line.split(); pair_counts[(int(fields[1]),int(fields[2]))]=int(fields[4])
    assert sum(pair_counts.values())==pairs,(sum(pair_counts.values()),pairs)
    expected=f"SUMMARY pairs {pairs} raw_matches {len(raw)} valid_witnesses {len(valid)} stopped_on_hit 0"
    if valid:
        # The C++ code may stop at the first valid hit, so this validator requires no hit.
        raise AssertionError("small control unexpectedly has a valid witness; inspect manually")
    assert expected in text,expected
    assert "COMPLETENESS exhaustive_for_declared_term_sets_and_signatures" in text
    print("LOG_VALIDATED",path,"N",N,"K",K,"mode",mode,"pairs",pairs,"raw",len(raw),"valid",len(valid))

def main()->None:
    ap=argparse.ArgumentParser()
    sub=ap.add_subparsers(dest="cmd",required=True)
    st=sub.add_parser("selftest"); st.add_argument("bound",type=int,nargs="?",default=100000)
    vl=sub.add_parser("validate-log"); vl.add_argument("path",type=Path)
    vl.add_argument("N",type=int); vl.add_argument("K",type=int); vl.add_argument("mode",choices=["all","perm456"])
    args=ap.parse_args()
    if args.cmd=="selftest": selftest(args.bound)
    else: validate_log(args.path,args.N,args.K,args.mode)
if __name__=="__main__": main()
