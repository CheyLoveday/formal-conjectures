"""Test the high-half pair projection, the parity family, and a one-donor survivor."""
from collections import Counter
from itertools import combinations, combinations_with_replacement
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent


def count(xs, target, positive=False):
    return sum(x+y==target and (not positive or x*y>0) for x,y in combinations(xs,2))


def seed(n):
    xs=[0]
    while len(xs)<n:
        xs.append(count(xs,xs[-1]))
    return xs


def generators(fixed, p, s):
    c=Counter(fixed)
    h=max(p,s)//2
    return {x: ((c[s-x] if x<s else 0), c[p-x])
            for x in range(h+1,max(s,p)+2) if x!=s}


def reachable(gens, cost, pay):
    if min(cost,pay)<0:
        return False
    states={(0,0)}
    for c in range(cost+1):
        for k in range(pay+1):
            if (c,k) not in states:
                continue
            for dc,dk in gens:
                if c+dc<=cost and k+dk<=pay:
                    states.add((c+dc,k+dk))
    return (cost,pay) in states


KINDS={"first5":(5,None),"return2":(5,2),"return3":(5,3),"first9":(9,None)}


def family(s, kind):
    child,h=KINDS[kind]
    p=s-(5 if h==3 else 1)
    q=child-2*(2 if h else 1)
    fixed=list(seed(64))
    # Fill the low half through 50 except for the two missing labels.
    c=Counter(fixed)
    for v in range(1,51):
        if v in (5,9):
            continue
        goal=max(1,c[v])
        if v>=46:
            goal+=(goal%2)
        if v==6:
            goal=21-int(h is not None)
        fixed.extend([v]*(goal-c[v]))
    # Place all mandatory high entries in order, ending with the supplier.
    count_high_small=(q-1 if h is None else 0)
    auxiliary=(s-2-2*count_high_small-21)//2
    fixed.extend([p-4]*auxiliary)
    fixed.extend([s-3]*count_high_small)
    if h==3:
        fixed.append(s-1)
    if h:
        fixed.extend([s,h,6])
        assert count(fixed[:-2],s)==h and count(fixed[:-1],h)==6
    fixed.append(p)
    assert count(fixed,p)==s-21 and count(fixed,s,True)==q
    assert fixed.count(s)==int(h is not None)
    gen=generators(fixed,p,s)
    assert all(pay%2==0 for cost,pay in gen.values() if not cost)
    assert not reachable(set(gen.values()),0,21)
    assert gen[p-6]==(1,21) and gen[p-4]==(0,2) and gen[s+1]==(0,0)
    assert reachable(set(gen.values()),1,21) and reachable(set(gen.values()),0,22)
    # Independent literal checks on completed words, including their official ranks.
    def pay_and_child(extra, base=fixed):
        word=base[:-1]+extra+[p]
        return (count(word,p),count(word+[s],s))
    assert pay_and_child([p-6])==(s,child+1)
    assert pay_and_child([p-4]*11)==(s+1,child)
    modified=[50]+fixed   # only the histogram is used; insert 50 after the seed in a word
    changed=generators(modified,p,s)
    assert changed[p-50]==(0,3) and reachable(set(changed.values()),0,21)
    word50=fixed[:64]+[50]+fixed[64:]
    assert pay_and_child([p-50]*7,word50)==(s,child)
    return dict(s=s,p=p,case=kind,demand=21,budget=q,free_pair_budget=0,
                zero_cost_gains=sorted({b for a,b in gen.values() if a==0}),
                return_with_exact_supplier_and_one_extra_pair=child+1,
                least_supplier_deficit_with_exact_child=1,
                changed_donor=50,free_tokens_with_changed_donor=[p-50,7])


def controls():
    # Give the true high suffix back to the projection without its positions.
    w=seed(216)
    suffix=json.loads((HERE.parents[2]/"inputs/control-five.json").read_bytes())["matched_hazard"]["post64"]
    examples=[(w[:214],126,"genuine second visit"),(seed(64)+suffix[:-2],109,"relaxed first visit")]
    out=[]
    for word,s,name in examples:
        p=word[-1]
        h=max(p,s)//2
        fixed=[x for i,x in enumerate(word) if x<=h or x==s or i==len(word)-1]
        remaining=Counter(word)-Counter(fixed)
        g=generators(fixed,p,s)
        costs,earn=zip(*[g[min(x,max(p,s)+1)] for x in remaining.elements()])
        need=count(word,p)-count(fixed,p)
        spent=count(word,s,True)-count(fixed,s,True)
        assert count(word,p)==s and sum(costs)==spent and sum(earn)==need
        assert reachable(set(g.values()),spent,need)
        out.append(dict(kind=name,s=s,p=p,hidden_positions=sum(remaining.values()),
                        required_gain=need,free_pair_cost=spent))
    # All small high multisets, comparison by literal recounted position pairs.
    n=0
    for p,s in [(5,6),(6,5),(7,7),(3,9)]:
        fixed=[0,0,1,2,2,3,p,s]
        g=generators(fixed,p,s)
        for nfree in range(5):
            for word in combinations_with_replacement(g,nfree):
                cost=sum(g[v][0] for v in word)
                pay=sum(g[v][1] for v in word)
                assert count(fixed+list(word),s,True)-count(fixed,s,True)==cost
                assert count(fixed+list(word),p)-count(fixed,p)==pay
                assert reachable(set(g.values()),cost,pay)
                n+=1
    return out,n


if __name__=="__main__":
    trials=[family(s,k) for s in (131,133,181,301) for k in KINDS]
    examples,checked=controls()
    print(json.dumps(dict(families=trials,known_words=examples,small_multisets=checked),indent=2))
