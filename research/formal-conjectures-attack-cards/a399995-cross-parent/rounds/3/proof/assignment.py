"""Check old-new cost cuts and their exact finite controls."""
from collections import Counter
from itertools import permutations
from math import comb
from pathlib import Path
import gzip
import json


def matching(menus):
    used = {}
    def extend(d, seen):
        for j in menus[d]:
            if j in seen:
                continue
            seen.add(j)
            if j not in used or extend(used[j], seen):
                used[j] = d
                return True
        return False
    for d in range(len(menus)):
        extend(d, set())
    return len(used)


def cut(menus,cost,levels):
    if matching(menus)<len(menus):
        return None
    return sum(len(menus)-matching([[j for j in row if cost[j]<l] for row in menus])
               for l in range(1,levels+1))


def pairs(c,s):
    return sum(c[x]*c[s-x] for x in c if 0<2*x<s)+(comb(c[s//2],2) if s%2==0 else 0)


def case98(a):
    b,t,s=74,84,98
    base=Counter(a[1:b+1])
    last=Counter(a[1:t+1])
    assert a.index(s)==143 and a[75]==46
    assert pairs(base,s)==3 and base[s-a[75]]==0
    menus=[]
    ranges=[]
    for p,r in [(46,3),(49,2)]:
        assert base[p]<r<=last[p]-(a[t]==p)
        lo,hi=2*r+pairs(base,p),2*r+pairs(last,p)
        ranges.append([lo,hi])
        menus.append([j for j in range(b+2,t+1) if lo<=a[j]<=hi])
    cost={j:base[s-a[j]] for j in range(b+2,t+1)}
    assert cut(menus,cost,2)==2 and all(cut([row],cost,2)==0 for row in menus)
    assert ranges==[[55,57],[56,63]] and menus==[[76,84],[80,82,84]]
    return dict(target=s,first_arrival=143,checkpoint=b,deadline=t,old=3,forced_new=2,
                duty_ranges=ranges,eligible_token_positions=menus,
                eligible_values=[[a[j] for j in row] for row in menus],
                costs=[[cost[j] for j in row] for row in menus])


def family(a,n,h):
    v=27+comb(n,2); s=v+1; high=s-55
    fixed=Counter(a[1:65])
    new8=n-fixed[8] if h==2 else v-22-fixed[8]
    assert new8>0 and pairs(fixed,8)==10
    extras=Counter({8:new8,high-1:s-2,high:1})
    if h==2:
        extras.update({v-4:(v-4)//2,v-22:1})
    else:
        z=v-4
        extras.update({z-4:z//2,z-27:1,s-1:1})
    assert high!=8 and pairs(fixed+extras,8)==10
    child=2*(fixed[8]+1)+pairs(fixed,8)
    assert child==16 and extras[child]==0
    return dict(n=n,first_child=h,s=s,additional_eights=new8,mandatory_value=child,
                available_new_slots=extras[child])


def main():
    p=Path(__file__).resolve().parents[3]/'inputs/seed-16384.json.gz'
    a=[None]+json.loads(gzip.decompress(p.read_bytes()))['prefix']
    sample=case98(a)
    menus=[[0,1,2]]*3;cost=[0,0,2]
    assert cut(menus,cost,2)==2 and cut(menus[:2],cost,2)==0
    assert cut([[0],[0]],cost,2) is None
    assert cut([[0],[1]],cost,2)==0
    # Reusing one risky label twice creates a new midpoint pair even with no old cost.
    assert pairs(Counter([7,7]),14)==1 and pairs(Counter([7]),14)==0
    # Cross-check every menu triple on three slots against explicit injections.
    tested=0
    for code in range(512):
        selected=[[j for j in range(3) if code>>(3*d+j)&1] for d in range(3)]
        possible=[sum(cost[j] for j in assign) for assign in permutations(range(3))
                  if all(j in menu for j,menu in zip(assign,selected))]
        lower=cut(selected,cost,2)
        assert (lower is None)==(not possible)
        if possible: assert lower<=min(possible)
        tested+=1
    print(json.dumps({'source':sample,'families':[family(a,n,h) for n in (18,19,26,43) for h in (2,3)],
                      'exhaustive_menu_controls':tested},sort_keys=True,indent=2))


if __name__=='__main__':
    main()
