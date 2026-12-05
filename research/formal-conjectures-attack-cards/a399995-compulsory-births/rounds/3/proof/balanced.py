"""Hide the distant marker with a degree-compatible, explicitly ordered filler."""
from collections import Counter, defaultdict
from math import isqrt
from itertools import combinations
from pathlib import Path
import sys
import json

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'rounds/2/proof'))
from stack_counts import genuine, close, positive_pairs


def count_with_spacers(hist, first, count, target):
    # Ordered convolution of the exception labels, with diagonal removed.
    raw=sum(c*hist[target-x] for x,c in hist.items() if x>0 and target>x)
    if target%2==0:
        raw-=hist[target//2]
    pairs=raw//2
    # Cross terms with the distinct progression first+2i.
    pairs+=sum(c for x,c in hist.items() if x>0 and
               0<=target-x-first<2*count and (target-x-first)%2==0)
    # Two spacers correspond to distinct indices i<j with i+j=k.
    if (target-2*first)%2==0:
        k=(target-2*first)//2
        pairs+=max(0,min(count-1,(k-1)//2)-max(0,k-count+1)+1)
    return pairs


def build(n, mode):
    m=2*n-1
    seed=genuine(64)
    h=Counter(seed)
    anchor=128
    stride=1024
    minimum=(1024*(m+10))**2
    if mode==2:
        v=4*(isqrt(minimum)//2+2)
        h[8]=v
        W=27+v*(v-1)//2
    elif mode==3:
        v=2*isqrt(minimum)+1
        h[7]=h[8]=v
        W=18+v*v
    else:
        W=4*minimum
    assert W>=minimum and (mode==1 or W%2)
    radix=4*(isqrt(W)+1)
    h[anchor]=radix
    start=3*W//4
    x=[start+i*stride for i in range(m+1)]
    p=start+(m+2)*stride
    x[n]=p-47
    t=p+stride
    s=t if mode==1 else W+(1 if mode==2 else 5)

    def program(target, needed):
        quotient,remainder=divmod(needed,radix)
        h[target-anchor]=quotient
        h[target-1]=remainder

    for a,b in zip(x,x[1:]+[p]):
        program(a,b-2)
    program(p,t-4)
    if mode==1:
        h[s-1]=1
    else:
        program(t,s-4)
        quotient,remainder=divmod(s-2,radix)
        assert remainder%2==0
        h[W-anchor]=quotient
        h[W-4]=remainder//2
        if mode==3:
            h[s-1]=1
    h=+h
    extras=h-Counter(seed)
    total_extras=sum(extras.values())
    count=max(total_extras+1,2*radix+1)
    first=W//3
    last=first+2*(count-1)
    assert 8*last<3*W and first>anchor+48 and 2*last<start-anchor
    assert first+start-anchor>s and not any(first<=v<=last for v in h)
    assert count_with_spacers(h,first,count,p)+2==t-2
    assert h[5]==h[9]==0 and seed[-1] not in extras
    h.update([p,t-2,x[0]])
    assert 2*max(h.values())<=count+len(h)-1
    high_supply_count=h[p-anchor]
    nonspacers=len(h)-1
    upper_at_spacer=2+sum(c for a,c in h.items() if 0<a<=anchor)
    assert upper_at_spacer<p-anchor and high_supply_count>nonspacers
    trail=x[1:]+[p,t]+([] if mode==1 else [s,mode,6,16 if mode==2 else 15,W,s])+[5]
    rows=defaultdict(list)
    g=h.copy();curr=x[0];miss=[];visits=[]
    for child in trail:
        r=count_with_spacers(g,first,count,curr)
        assert r==positive_pairs(g,curr)
        deficit=2*g[curr]+r-child
        if deficit:
            miss.append([curr,deficit])
        if curr==s:
            visits.append([g[s],r,child])
        rows[curr].append(child);g[child]+=1;curr=child
    assert miss==[[p,1]] and visits==([[1,3,5]] if mode==1 else [[1,mode-2,mode],[2,1,5]])
    for path in (x[:n],x[n:]):
        _,_,seen,_,_=close(rows,x[0],trail[-2],p,set(path)|{p})
        assert 2*g[p]+count_with_spacers(h+seen,first,count,p)-rows[p][-1]==1
    # Inspect the actual ordered stream of all positive outgoing rows on one
    # instance per branch. Zero has its own two seed departures.
    if n==1:
        previous={}
        parent=seed[0]
        def observe(child):
            nonlocal parent
            if parent>0:
                assert parent not in previous or child>=previous[parent]+2
                previous[parent]=child
            parent=child
        for child in seed[1:]:
            observe(child)
        observe(first)
        i=0
        for label,multiplicity in sorted(extras.items()):
            for _ in range(multiplicity):
                observe(label)
                i+=1;observe(first+2*i)
        for j in range(i+1,count):
            observe(first+2*j)
        for child in [p,t-2,x[0],*trail]:
            observe(child)
    return dict(n=n,route=mode,target=s,threshold=n+1,max_multiplicity=max(h.values()),
                positive_support=count+len(h)-1,spacers=count,rows=len(rows),
                expensive_filler=p-anchor,filler_count=high_supply_count,
                nonspacer_positive_support=nonspacers,checkpoint_positive_low_mass=upper_at_spacer-2,
                eligible_parent_upper=nonspacers,spacer_output_ceiling=upper_at_spacer,
                postcheckpoint_errors=miss,terminal_visits=visits,
                first_artificial_child=first,genuine_term_65=genuine(65)[-1])


if __name__=='__main__':
    print(json.dumps([build(n,m) for n in (1,4,10) for m in (1,2,3)],indent=2))
