"""Check arbitrary-width constructions with parameter-dependent frozen histograms."""
from collections import Counter, defaultdict
from itertools import combinations
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'rounds/2/proof'))
from stack_counts import close, genuine, positive_pairs

def construction(n, mode):
    assert n>=1 and mode in (1,2,3)
    seed=genuine(64)
    c=Counter(seed)
    d=max(seed)
    step=4*(d+1)
    m=2*n-1
    min_w=16*step*(m+6)
    W=min_w
    if mode!=1:
        h=mode
        low=16 if h==2 else 15
        low0=c+Counter([h,6,low])
        W0=2*low0[low]+positive_pairs(low0,low)
        def outgoing(extra):
            if low==16:
                old=low0[8]
                return W0+extra*old+extra*(extra-1)//2
            return W0+extra*low0[7]
        if h==2:
            # Triangle numbers have both parities in every four consecutive ranks.
            extra=0
            while outgoing(extra)<min_w or outgoing(extra)%2!=1:
                extra+=1
        else:
            assert low0[7]==1
            extra=max(0,min_w-W0)
            extra+=(outgoing(extra)%2==0)
        c[8]+=extra
        W=outgoing(extra)
    start=3*W//4
    x=[start+step*i for i in range(m+1)]
    p=start+step*(m+2)
    donor=p-d
    x[n]=donor
    t=p+step
    s=t if mode==1 else W+(1 if mode==2 else 5)
    assert t+step<W and s<2*(start-1)
    if mode!=1:
        c[W-4]=(s-2)//2
        if mode==3:c[s-1]=1
        c[t-1]=s-4  # Two frozen 2s also pair with the earlier child t-2.
    if mode==1:
        c[s-1]=1
    for i,v in enumerate(x):
        child=x[i+1] if i<m else p
        c[v-1]=child-2
    c[p-1]=t-4
    # The count before this first p has exactly the precomputed positive pairs.
    assert c[p]==0 and positive_pairs(c,p)==t-4
    c.update([p,t-2,x[0]])
    tail=x[1:]+[p,t]
    if mode!=1:
        tail += [s,mode,6,low,W,s]
    tail += [5]
    return c,x[0],tail,dict(p=p,t=t,s=s,marker=donor,anchor=d,route=mode,
                            chain=x, frozen_positions=sum(c.values()))

def literal_count(word, target):
    counts = Counter()
    total = 0
    for z in word:
        total += counts[target-z]
        counts[z] += 1
    return total

def literal_small(frozen, x, tail, par):
    seed = genuine(64)
    last = [par['p'],par['t']-2,x]
    remaining = frozen-Counter(seed)-Counter(last)
    word = seed+list(remaining.elements())+last
    assert Counter(word)==frozen and literal_count(word[:-2],par['p'])==last[1]
    loss = []
    for child in tail:
        current=word[-1]
        predicted=literal_count(word,current)
        if child!=predicted:
            loss.append((current,child,predicted))
        word.append(child)
    assert loss==[(par['p'],par['t'],par['t']+1)]

def audit(n, mode, exhaustive):
    frozen,x,tail,par=construction(n,mode)
    p,s,y=par['p'],par['s'],par['marker']
    if n==1:
        literal_small(frozen,x,tail,par)
    h=frozen.copy()
    rows=defaultdict(list)
    current=x
    deviations=[]
    arrivals=[]
    for i,child in enumerate(tail):
        positive=positive_pairs(h,current)
        full=2*h[current]+positive
        if full!=child:
            deviations.append([current,child,full])
        if current==s:
            arrivals.append([h[current],positive,child])
        rows[current].append(child)
        h[child]+=1
        current=child
    assert len(deviations)==1 and deviations[0][0]==p
    omitted=frozen[par['anchor']]
    assert deviations[0][2]-deviations[0][1]==omitted
    assert tail[-1]==5 and 5 not in tail[:-1] and not frozen[5] and not frozen[9]
    assert arrivals==([[1,3,5]] if mode==1 else [[1,mode-2,mode],[2,1,5]])
    assert all(b>=a+2 for row in rows.values() for a,b in zip(row,row[1:]))
    rank=h-Counter([tail[-1]])
    def deficit(selected):
        _,_,seen,_,_=close(rows,x,tail[-2],p,selected)
        return 2*rank[p]+positive_pairs(frozen+seen,p)-rows[p][-1]
    left=set(par['chain'][:n])|{p}
    right=set(par['chain'][n:])|{p}
    assert len(left)==len(right)==n+1 and deficit(left)==deficit(right)==omitted
    checked=0
    if exhaustive:
        for rest in combinations(sorted(set(rows)-{p}),n-1):
            active=(*rest,p)
            assert deficit(active)==0
            checked+=1
    return dict(n=n,mode=mode,s=s,p=p,hidden_donor=y,frozen_positions=par['frozen_positions'],
                frozen_anchor_multiplicity=omitted,rows=len(rows),threshold=n+1,checked_n_rosters_containing_p=checked,
                actual_underpayment=deviations,terminal_visits=arrivals,
                left_certificate=sorted(left),right_certificate=sorted(right))

if __name__=='__main__':
    print(json.dumps([audit(n,m,n<=4) for n in (1,2,3,4,8,20) for m in (1,2,3)],indent=2,sort_keys=True))
