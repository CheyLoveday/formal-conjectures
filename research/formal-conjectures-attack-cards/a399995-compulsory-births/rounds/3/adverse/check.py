"""Verify sharp finite omission thresholds and independently generate each deletion word."""
from collections import Counter
from itertools import combinations
from math import comb, prod
from pathlib import Path
import json
import os
import subprocess
import tempfile

HERE=Path(__file__).resolve().parent


def positive_pairs(prefix, p):
    return [(i,j) for (i,x),(j,y) in combinations(enumerate(prefix,1),2)
            if x>0 and y>0 and x+y==p]


def masked(length, masks):
    # A fixed (left, right, sum) suppresses its pair for that sum. Streaming
    # histogram generation and the literal prefix audit below do not share logic.
    w=[0]
    counts=Counter(w)
    totals=Counter()
    for right in range(2,length+1):
        child=totals[w[-1]]
        for x,c in counts.items():
            totals[x+child]+=c
        for i,j,p in masks:
            if j==right and w[i-1]+child==p:
                totals[p]-=1
        counts[child]+=1
        w.append(child)
    return w


def inspect(w):
    last={}
    debt=Counter()
    jumps=[]
    for t,p in enumerate(w[:-1],1):
        exact=sum(x+y==p for x,y in combinations(w[:t],2))
        d=exact-w[t]
        if p not in last:
            assert d==0
        elif p>0:
            previous,old=last[p]
            assert d>=debt[p] and w[t]>=old+2
            if d>debt[p]:
                born=[(i,j) for i,j in positive_pairs(w[:t],p) if j>previous]
                delta=d-debt[p]
                assert len(born)-(w[t]-old-2)==delta
                jumps.append(dict(departure=t,parent=p,previous=previous,
                                  jump=delta,births=born))
        debt[p]=d
        last[p]=(t,w[t])
    return jumps,{p:d for p,d in debt.items() if d}


def certificate(row):
    w=masked(row['seam'],[])+row['suffix']
    assert w[-1]==5 and 5 not in w[:-1]
    jumps,debts=inspect(w)
    s=w[-2]
    rank=w[:-1].count(s)
    assert rank==(1 if row['kind']=='first' else 2)
    assert s not in debts and sum(debts.values())==2*rank+1
    assert 2*rank+len(positive_pairs(w[:-1],s))==5
    masks=[(*pair,j['parent']) for j in jumps for pair in j['births'][:j['jump']]]
    assert len(masks)==len(set(masks))
    assert masked(len(w),masks)==w
    alternatives=prod(comb(len(j['births']),j['jump']) for j in jumps)
    deletion=[]
    for removed in masks:
        smaller=[m for m in masks if m!=removed]
        alt=masked(len(w),smaller)
        other_jumps,other_debts=inspect(alt)
        assert sum(other_debts.values())<sum(debts.values())
        assert 5 not in alt
        divergence=next(i for i,(x,y) in enumerate(zip(w,alt),1) if x!=y)
        deletion.append(dict(deleted=removed,first_different_term=divergence,
                             child_at_original_deadline=alt[-1],remaining_deficits=other_debts))
    genuine=masked(len(w),[])
    assert 5 not in genuine
    return dict(rank=rank,length=len(w),parent=s,terminal_positions=positive_pairs(w[:-1],s),
                genuine_same_position=genuine[-1],first_different_term=next(
                    i for i,(x,y) in enumerate(zip(w,genuine),1) if x!=y),
                final_deficits=debts,jumps=jumps,number_of_positional_masks=alternatives,
                representative_masks=masks,deleting_one_mask=deletion)


def main():
    rows=json.loads((HERE/'words.json').read_bytes())
    checks=[certificate(r) for r in rows]
    censuses=[]
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/'census'
        cpp=HERE.parents[1]/'1/adverse/census.cpp'
        subprocess.run([os.environ.get('CXX','c++'),'-std=c++17','-O3',str(cpp),'-o',str(exe)],
                       check=True)
        # The row limit K is redundant since every faulty row owes at least one pair.
        for h,k in [(256,2),(256,4),(80,5),(100,3)]:
            out=subprocess.check_output([exe,'3',str(h),str(k),str(k)],text=True)
            nodes,minimum,first,second=map(int,out.splitlines()[0].split())
            assert not(k<=2 and first) and not(k<=4 and second)
            if (h,k)==(80,5):
                assert second==1
            if k==3:
                assert first==1
            censuses.append(dict(horizon=h,omission_budget=k,inspected_prefixes=nodes,
                                 minimum_assigned_child=minimum,exact_rank_one=first,
                                 exact_rank_two=second))
    print(json.dumps(dict(census=censuses,witnesses=checks),indent=2))


if __name__=='__main__':
    main()
