"""Check every past departure of every selected excursion parent, including the incoming H."""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb
import json


def q(c, t):
    return sum(c[x]*c[t-x] for x in c if 2*x<t) + (comb(c[t//2],2) if t%2==0 else 0)


def seed64():
    a = [0]
    while len(a)<64:
        a.append(sum(x+y==a[-1] for x,y in combinations(a,2)))
    return a


def case(N, child):
    assert N >= 18 and N%4 in (2,3)
    base = seed64()
    v = 27 + comb(N,2)
    s,H = v+1,v-54
    z = s-(1 if child==2 else 5)
    extra = Counter({8:(N if child==2 else v-22)-base.count(8), H-1:s-2})
    if child == 2:
        extra.update({z-4:(z-4)//2, z-22:1})
    else:
        extra.update({z-4:z//2, z-27:1, s-1:1})
    p = 16 if child==2 else 15
    suffix = [H,s,child,6,p,z,s,5]
    lead = base + sorted(extra.elements())
    word = lead + suffix
    rows = defaultdict(list)
    c = Counter()
    selected = set(suffix[:-1])
    bad = None
    visits = []
    for i,(x,y) in enumerate(zip(word,word[1:]),1):
        c[x]+=1
        if x in selected or bad is None:
            true=q(c,x)
            if x in selected:
                rows[x].append([i,y,true])
                assert y==true
            if y!=true and bad is None:
                bad=[i,x,y,true]
        if x==s:
            visits.append(i)
    assert bad[0] == 64 and len(visits) == 2 and visits[0] == len(lead)+2
    assert all(y<s for y in word[:visits[0]-1]) and not set((5,9)) & set(word[:-1])
    target_witnesses = []
    for j in visits:
        pairs = []
        by_value=defaultdict(list)
        for k,x in enumerate(word[:j],1):
            if x>0:
                for i in by_value[s-x]:
                    pairs.append([i,k])
                by_value[x].append(k)
        target_witnesses.append(pairs)
    assert [len(w) for w in target_witnesses] == ([0,1] if child==2 else [1,1])
    assert all(sorted([word[i-1],word[j-1]]) == [1,s-1] for w in target_witnesses for i,j in w)
    # The first extra 8 is necessarily followed by another 8 in our chosen filler order.
    t = 65
    assert word[t-1:t+1] == [8,8] and q(Counter(word[:t]),8)==16
    return {"N":N,"seed_length":64,"suffix":suffix,"exact_departures":dict(rows),
            "positions_by_visit":target_witnesses,"first_illegal":[*bad],
            "first_unchecked_eight":[t,8,8,16]}


if __name__ == "__main__":
    print(json.dumps([case(n, h) for n in (18,19,26,43) for h in (2,3)],indent=2))
