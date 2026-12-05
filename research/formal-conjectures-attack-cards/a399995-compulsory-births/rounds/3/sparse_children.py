"""Pack scarce children of one increasing row and count positions on the 3 route."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import gzip
import hashlib
import json

HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parents[2]/"a399995-cross-parent"
SEED_SHA = "2ed953624cac2c0dddbd27afdcb7ec06846eb8840862ad00777e275e1bb8ded2"


def capacities(counts, width, budget):
    # Width counts integer labels (so the greatest permissible difference is width-1).
    # Translation normalizes the first chosen label to 0.
    best = [0]*(width+1)
    witness = []
    visited = 0

    def extend(chosen, candidates):
        nonlocal witness, visited
        visited += 1
        best[chosen[-1]+1] = max(best[chosen[-1]+1], len(chosen))
        if len(chosen) > len(witness):
            witness = chosen.copy()
        for i,(v,oldcost) in enumerate(candidates):
            later = [(y,cost+counts[y-v]) for y,cost in candidates[i+1:]
                     if y-v>=2 and cost+counts[y-v]<=budget]
            extend([*chosen,v], later)

    extend([0],[(v,counts[v]) for v in range(2,width) if counts[v]<=budget])
    for i in range(1,width+1):
        best[i] = max(best[i],best[i-1])
        assert 0 <= best[i]-best[i-1] <= 1
    return best,witness,visited


def independent(counts, width, budget):
    # One bit mask for future candidates at each exact cost. A least remaining
    # point branches once. Reassign bits according to the added difference.
    masks = [sum(1<<j for j in range(2,width) if counts[j]==c) for c in range(budget+1)]
    result = [0]*(width+1)
    states = 0

    def visit(last, size, menus):
        nonlocal states
        states += 1
        result[last+1] = max(result[last+1],size)
        available = sum(menus)  # disjoint by exact cost
        while available:
            bit = available & -available
            available ^= bit
            d = bit.bit_length()-1
            following = [0]*(budget+1)
            for old,menu in enumerate(menus):
                for inc in range(budget-old+1):
                    following[old+inc] |= menu & (masks[inc]<<d)
            visit(d,size+1,following)

    visit(0,1,masks)
    for i in range(1,width+1):
        result[i] = max(result[i],result[i-1])
    return result,states


def tile(length, caps):
    full, rest = divmod(length,len(caps)-1)
    return full*caps[-1]+caps[rest]


def main():
    raw = (PREVIOUS/"inputs/seed-16384.json.gz").read_bytes()
    if hashlib.sha256(raw).hexdigest()!=SEED_SHA:
        raise ValueError("changed 16,384-term seed")
    counts = Counter(json.loads(gzip.decompress(raw))["prefix"])
    bands = []
    for width,q in ((512,0),(512,1),(64,3)):
        cap,witness,visits = capacities(counts,width,q)
        second,visits2 = independent(counts,width,q)
        assert (second,visits2)==(cap,visits)
        costs = [sum(counts[y-x] for x in witness[:i]) for i,y in enumerate(witness)]
        assert max(costs)<=q and min(b-a for a,b in zip(witness,witness[1:]))>=2
        bands.append(dict(width=width,budget=q,maximum=cap[-1],optimal_offsets=witness,
                          costs=costs,anchored_rosters=visits,
                          first_width_for_each_size=[cap.index(k) for k in range(1,cap[-1]+1)]))
        if q==1:
            low_caps = cap
    # Literal set oracle including configurations whose smallest label is nonzero.
    for q in (0,1,3):
        cap,_,_=capacities(counts,12,q)
        for width in range(1,13):
            valid = 0
            for k in range(1,width+1):
                for xs in combinations(range(width),k):
                    if all(b-a>=2 for a,b in zip(xs,xs[1:])) and all(
                        sum(counts[y-x] for x in xs[:j])<=q for j,y in enumerate(xs)
                    ):
                        valid = max(valid,k)
            assert cap[width]==valid

    prior = json.loads((PREVIOUS/"rounds/3/small-suppliers.json").read_bytes())["bounds"]
    T, lower = 1_500_000,2_123_674
    assert counts[2]==2 and counts[3]==1
    rows = []
    for route,old in prior.items():
        for parity in ("odd","even"):
            s = old[parity+"_start"]
            m0 = old["old_min_visits_to_two"]
            m = m0 + (m0%2 != s%2)
            n = (s-m)//2
            overlap = tile(s-lower-1, low_caps)
            bound = T+1+3*(m+n-3)-overlap
            rows.append(dict(route=route,parity=parity,lower_s=s,lower_m=m,
                             n_at_lower_corner=n,overlap_at_lower_corner=overlap,
                             earliest_possible_index_of_five=bound))
    print(json.dumps(dict(small_widths_checked=36,panels=bands,position_bounds=rows),indent=2))


if __name__=="__main__":
    main()
