#!/usr/bin/env python3
"""Audit every RAW row of a completed large search, with exact integers."""
from __future__ import annotations
import argparse
import functools
import hashlib
import math
import re
from pathlib import Path
from controls_and_validate import factor,kernels,signatures,parse_raw

@functools.lru_cache(maxsize=None)
def cached_factor(n:int):
    return tuple(sorted(factor(n).items()))

def combine_factor(A:int,x:int,e:int):
    f=dict(cached_factor(A))
    for p,k in cached_factor(x): f[p]=f.get(p,0)+e*k
    return f

def audit(path:Path,N:int,K:int,mode:str)->None:
    data=path.read_bytes(); text=data.decode("utf-8")
    lines=text.splitlines()
    assert lines[0]==f"PARAM N {N} K {K} mode {mode}"
    ks=kernels(K); kset=set(ks)
    expected_kernels=f"KERNELS {len(ks)} values"+"".join(f" {k}" for k in ks)
    assert lines[1]==expected_kernels
    expected_pairs=[]
    for r,s,t in signatures(mode):
        if (r,s) not in expected_pairs: expected_pairs.append((r,s))
    allowed={}
    for r,s,t in signatures(mode): allowed.setdefault((r,s),set()).add(t)
    active=None; end_pairs=[]; end_counts={}; raws=[]
    for line in lines:
        if line.startswith("BEGIN_PAIR "):
            q=line.split(); active=(int(q[1]),int(q[2])); assert active in allowed
        elif line.startswith("RAW "):
            assert active is not None
            h=parse_raw(line)
            a,b,c,r,s,t,A,B,C,x,y,z,g,distinct,valid=h
            assert active==(r,s) and t in allowed[r,s]
            assert all(v>=1 for v in (A,B,C,x,y,z))
            assert A in kset and B in kset and C in kset
            assert A*x**r==a and B*y**s==b and C*z**t==c
            assert a+b==c and 0<a<=N and 0<b<=N and 0<c<=N
            assert all(4<=e<=7 for _,e in cached_factor(A))
            assert all(4<=e<=7 for _,e in cached_factor(B))
            assert all(4<=e<=7 for _,e in cached_factor(C))
            for leg,coef,base,e in [(a,A,x,r),(b,B,y,s),(c,C,z,t)]:
                fac=combine_factor(coef,base,e)
                assert all(k>=4 for k in fac.values())
                assert math.prod(p**k for p,k in fac.items())==leg
            assert g==math.gcd(a,b)
            assert distinct==int(a!=b)
            expect_valid=int(a!=b and math.gcd(a,b)==1 and math.gcd(a,c)==1 and math.gcd(b,c)==1)
            assert valid==expect_valid
            raws.append(h)
        elif line.startswith("END_PAIR "):
            q=line.split(); key=(int(q[1]),int(q[2]))
            assert key==active; active=None
            end_pairs.append(key); end_counts[key]=int(q[4])
        elif line.startswith("SUMMARY "):
            pass
    assert active is None and end_pairs==expected_pairs,(end_pairs,expected_pairs)
    summary_line=next(q for q in lines if q.startswith("SUMMARY "))
    q=summary_line.split()
    summary={q[i]:int(q[i+1]) for i in range(1,len(q),2)}
    assert sum(end_counts.values())==summary["pairs"]
    assert len(raws)==summary["raw_matches"]
    assert sum(h[-1] for h in raws)==summary["valid_witnesses"]
    assert summary["valid_witnesses"]==0
    assert summary["stopped_on_hit"]==0
    assert "COMPLETENESS exhaustive_for_declared_term_sets_and_signatures" in lines
    assert lines[-1]=="SEARCH_EXIT=1"
    stderr=path.with_name(path.stem+"_stderr.log")
    if stderr.exists(): assert stderr.read_bytes()==b""
    print("AUDIT_OK",path)
    print("scope",N,K,mode,"pairs",summary["pairs"],"raw",len(raws),"valid",summary["valid_witnesses"])
    print("unique_bases_factored",cached_factor.cache_info())
    print("sha256",hashlib.sha256(data).hexdigest())

def main():
    ap=argparse.ArgumentParser(); ap.add_argument("path",type=Path)
    ap.add_argument("N",type=int);ap.add_argument("K",type=int)
    ap.add_argument("mode",choices=["all","perm456"]);args=ap.parse_args()
    audit(args.path,args.N,args.K,args.mode)
if __name__=="__main__":main()
