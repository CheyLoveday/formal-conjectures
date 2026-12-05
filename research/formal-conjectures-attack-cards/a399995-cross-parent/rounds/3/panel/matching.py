"""Find two supplier events whose allowed children compete for one earlier position."""

from collections import Counter
import gzip
import hashlib
from itertools import combinations
import json
from pathlib import Path

BASE = Path(__file__).resolve().parents[3]


def positives(c, p):
    return sum(n*c[p-z] for z,n in c.items() if 0<2*z<p) + (c[p//2]*(c[p//2]-1)//2 if p%2==0 else 0)


def menus(base, end, last, s):
    # Count only parents strictly after the base with a completed departure by the end.
    extra = end - base
    support = sorted(extra)
    for p in support:
        if p<=0:
            continue
        low = positives(base,p)
        high = positives(end,p)
        for r in range(base[p]+1, end[p]+1-(p==last)):
            lo,hi=2*r+low,2*r+high
            options={v: (base[s-v] if 0<v<s else 0) for v in support if lo<=v<=hi}
            yield p,r,lo,hi,options


def witness(B,E,last,s,rank,demand_frozen=False):
    extra=E-B
    budget=5-2*rank
    old=positives(B,s)
    allowance=budget-old if demand_frozen else budget
    if allowance<0:
        return
    es=list(menus(B,E,last,s))
    assert all(m for *_,m in es)
    # A strict two-event cut needs each cheapest option to be the same unique slot.
    groups={}
    for e in es:
        p,r,lo,hi,m=e
        cost=min(m.values())
        cheapest=[v for v in m if m[v]==cost]
        if cost>allowance or len(cheapest)!=1 or extra[cheapest[0]]!=1:
            continue
        v=cheapest[0]
        for prior in groups.get(v,[]):
            pp,rr,ll,hh,mm=prior
            if pp==p or min(mm.values())+cost>allowance:
                continue
            valid=[(mm[x]+m[y],x,y) for x in mm for y in m if x!=y or extra[x]>=2]
            if valid and min(valid)[0]>allowance:
                def save(e):
                    p,r,l,h,m=e
                    return dict(parent=p,rank=r,lower=l,upper=h,menu={v:[w,extra[v]] for v,w in m.items()})
                return dict(rank=rank,target=s,old_positive_pairs=old,allowed_new_pairs=allowance,
                            cheap_value=v,cheap_capacity=extra[v],events=[save(prior),save(e)],
                            minimum_assignment=min(valid),independent_sum=min(mm.values())+cost)
        groups.setdefault(v,[]).append(e)


def panel(values):
    hits={}
    for i in range(65,min(len(values),512)+1):
        t=i-1
        s=values[i-1]; E=Counter(values[:t]); rank=1+E[s]
        if s<=47 or rank>2:continue
        for h in (4,8,12,16,24,32,48,64,t//2,3*t//4,t-9):
            b=t-h
            if b<3:continue
            B=Counter(values[:b])
            for frozen in (True,False):
                k=f"{rank}-"+("with_frozen" if frozen else "block_only")
                if k in hits:continue
                got=witness(B,E,values[t-1],s,rank,frozen)
                if got:
                    got.update(checkpoint=b,terminal=t,arrival=i)
                    for row in got['events']:
                        p,r=row['parent'],row['rank']
                        at=[i+1 for i,v in enumerate(values[:t]) if v==p][r-1]
                        child=values[at]
                        assert b<at<t and child in row["menu"]
                        row.update(observed_parent_position=at,observed_child=child)
                    frozen_positions = [(a+1,c+1) for a,c in combinations(range(b),2)
                                        if values[a]>0 and values[c]>0 and values[a]+values[c]==s]
                    assert len(frozen_positions)==got['old_positive_pairs']
                    bridges = [(a+1,row['observed_parent_position']+1) for row in got['events']
                               for a in range(b) if values[a]>0 and values[a]+row['observed_child']==s]
                    assert len(set(bridges)) >= got['minimum_assignment'][0]
                    got['explicit_selected_new_pairs'] = bridges
                    if frozen:
                        got['explicit_frozen_pairs'] = frozen_positions
                    hits[k]=got
        if len(hits)==4:break
    return hits


def relaxed(values):
    B=Counter(values[:64])
    out=[]
    for h in (2,3):
        v,s=180,181; z=176
        E=B.copy()
        E[8]=18 if h==2 else v-22
        E[125]+=s-2
        if h==2:
            E[v-4]+=(v-4)//2
            E[v-22]+=1
        else:
            E[z-4]+=z//2
            E[z-27]+=1
            E[s-1]+=1
        E[126]+=1
        row=next(e for e in menus(B,E,126,s) if e[:2]==(8,3))
        assert row==(8,3,16,16,{})
        out.append({"s":s,"branch":h,"parent":8,"rank":3,"interval":[16,16],"needed":1,"capacity":E[16]-B[16]})
    return out


def main():
    b=gzip.decompress((BASE/"inputs/seed-16384.json.gz").read_bytes())
    assert hashlib.sha256(b).hexdigest()=="9c186d1900fcd737401daba281ec741ea371defde181f1bb164b68cbb8f87d3f"
    w=json.loads(b)["prefix"]
    print(json.dumps({"search_ceiling":512,"source_cuts":panel(w),"relaxed_181":relaxed(w)},sort_keys=True,indent=2))


if __name__=="__main__":
    main()
