#!/usr/bin/env python3
"""Direct Copy-Lemma LP controls for the corrected old-cap one-page assignment.

An entropic assignment must admit every extension used here.  Given disjoint
base B and copied C, R satisfies (B,R)=(B,C) in distribution and R is
independent of all original variables conditional on B.  We fix original
ranks to the round-09 assignment and ask whether nine-variable Shannon
constraints permit such an R.  This is a discovery/falsification LP, not a
proof of the Green-37 target.
"""
import argparse,itertools,json,time
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
import search_nonshannon as model

N=8; AUX=8; SIZE=1<<(N+1); RBIT=1<<AUX

def shannon_rows():
    rows=[]; names=[]
    # monotonicity H(S)-H(S-i)>=0
    for s in range(1,SIZE):
        i=(s&-s).bit_length()-1
        row=np.zeros(SIZE); row[s^(1<<i)]+=1; row[s]-=1
        rows.append(row); names.append(('mono',s,i))
    # elemental CMI I(i;j|S)>=0
    for i,j in itertools.combinations(range(N+1),2):
        others=[k for k in range(N+1) if k!=i and k!=j]
        for bits in range(1<<(N-1)):
            s=0
            for k,pos in enumerate(others):
                if bits>>pos&1: s|=1<<k
            row=np.zeros(SIZE)
            # -I(i;j|S) = H(S)-H(S+i)-H(S+j)+H(S+ij) <= 0.
            row[s]+=1; row[s|(1<<i)|(1<<j)]-=1
            row[s|(1<<i)]-=1; row[s|(1<<j)]-=1
            rows.append(row); names.append(('cmi',s,i,j))
    return np.array(rows),names

AUB,NAMES=shannon_rows()
BUB=np.zeros(len(AUB))
BOUNDS=[(0,None)]*SIZE; BOUNDS[0]=(0,0)
# Original ranks are fixed; aux-only coordinates remain free.
for s in range(1<<N): BOUNDS[s]=(model.H(s),model.H(s))

def copy_equalities(B,C):
    eq=[]; labels=[]
    # Marginal (B,R) equals (B,C), including all subbases.
    b=B
    while True:
        row=np.zeros(SIZE); row[b|RBIT]+=1
        eq.append((row,float(model.H(b|C)))); labels.append(('marginal',b))
        if b==0: break
        b=(b-1)&B
    # Conditional independence from every original variable given B.
    rest=((1<<N)-1)^B
    for extra in range(1<<N):
        if extra&B: continue
        S=B|extra
        row=np.zeros(SIZE); row[S|RBIT]+=1
        rhs=model.H(S)+model.H(B|C)-model.H(B)
        eq.append((row,float(rhs))); labels.append(('ci',S))
    return np.array([x[0] for x in eq]),np.array([x[1] for x in eq]),labels

def run_case(B,C,time_limit=5):
    aeq,beq,labels=copy_equalities(B,C)
    res=linprog(np.zeros(SIZE),A_ub=AUB,b_ub=BUB,A_eq=aeq,b_eq=beq,
                bounds=BOUNDS,method='highs',options={'time_limit':time_limit})
    return res,labels

def label(s): return ''.join(model.NAMES[i] for i in range(N) if s>>i&1) or '0'

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--mode',choices=['singletons','closed','all'],default='singletons')
    ap.add_argument('--limit',type=int,default=0,help='0 means no case limit')
    ap.add_argument('--output',default='copy_lp_results.json')
    args=ap.parse_args(); start=time.monotonic(); out=[]; tested=0
    cases=[]
    closed=sorted(model.BASE_RANK)
    bases=closed if args.mode=='closed' else range(1<<N)
    for B in bases:
        if args.mode=='singletons':
            Cs=[1<<i for i in range(N) if not (B>>i&1)]
        elif args.mode=='closed':
            Cs=[c for c in closed if c and not (c&B)]
        else:
            Cs=[c for c in range(1,1<<N) if not (c&B)]
        for C in Cs: cases.append((B,C))
    if args.limit: cases=cases[:args.limit]
    for B,C in cases:
        res,labels=run_case(B,C); tested+=1
        rec={'B':label(B),'C':label(C),'status':int(res.status),'message':res.message}
        if res.status!=0:
            rec['B_mask']=B;rec['C_mask']=C
            out.append(rec)
            print('NONFEASIBLE_OR_UNRESOLVED',json.dumps(rec),flush=True)
            if res.status==2: break
        if tested%100==0: print('tested',tested,'elapsed',time.monotonic()-start,flush=True)
    result={'tested':tested,'mode':args.mode,'elapsed_seconds':time.monotonic()-start,
            'nonzero_statuses':out,
            'scope':'fixed old-cap one-page polymatroid; LP feasibility only, no graph construction'}
    Path(args.output).write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(result,indent=2))
if __name__=='__main__': main()
