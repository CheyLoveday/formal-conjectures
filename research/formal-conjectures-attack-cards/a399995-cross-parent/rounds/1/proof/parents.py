"""Select supplier rows before inspecting pairs at the first visit."""
from collections import Counter, defaultdict
from itertools import combinations
import gzip
import hashlib
import json
from pathlib import Path


def covered(a, s, selected, freq):
    counts = Counter(a[i] for i in selected)
    touches = internal_twice = 0
    for x, n in counts.items():
        if x > 0 and s > x:
            d = s - x
            touches += n * (freq[d] - (x == d))
            internal_twice += n * (counts[d] - (x == d))
    assert internal_twice % 2 == 0
    return touches - internal_twice // 2


def literal(a, s, selected, t):
    return [(i, j) for i,j in combinations(range(1,t+1),2)
            if (i in selected or j in selected) and min(a[i], a[j])>0 and a[i]+a[j]==s]


def main():
    path = Path(__file__).resolve().parents[3] / "inputs/seed-16384.json.gz"
    seed = json.loads(gzip.decompress(path.read_bytes()))
    a = [None] + seed["prefix"]
    assert len(a)==16385 and a[1:4]==[0,0,1]
    assert hashlib.sha256(''.join(f"{x}\n" for x in a[1:]).encode()).hexdigest()==seed["prefix_sha256_decimal_lf"]
    row = defaultdict(list)
    donors = defaultdict(set)
    freq = Counter()
    visited = Counter()
    controls = {}
    for t in range(1,len(a)-1):
        p, s = a[t:t+2]
        freq[p] += 1
        if t>=2:
            g=a[t-1]
            row[g].append(t)
            donors[p].add(g)
        if t<64 or s<=47 or freq[s]:
            continue
        baseline=set(row[p])
        two=baseline|set(row[g])
        expanded=baseline.union(*(row[u] for u in donors[p]))
        sets=[baseline,two,expanded]
        scores=[covered(a,s,sel,freq) for sel in sets]
        assert 0<=scores[0]<=scores[1]<=scores[2]
        visited["first_visits"]+=1
        for name,score in zip(("incoming","incoming_plus_last_supplier","incoming_plus_all_suppliers"),scores):
            visited[name+"_four"]+=score>=4
        for name, sel in zip(("incoming","incoming_plus_last_supplier","incoming_plus_all_suppliers"),sets):
            slots = {(min(a[i],s-a[i]),max(a[i],s-a[i])) for i in sel if 0<a[i]<s}
            weight = sum(freq[u]*freq[v] if u!=v else freq[u]*(freq[u]-1)//2 for u,v in slots)
            visited[name+"_whole_value_slots_four"] += weight>=4
        if t<=160:
            assert scores==[len(literal(a,s,sel,t)) for sel in sets]
        if s==85 or (not scores[-1] and "zero" not in controls):
            name="85" if s==85 else "zero"
            controls[name]={"position":t+1,"target":s,"parent":p,"previous":g,"scores":scores,
                "total_pairs":len(literal(a,s,set(range(1,t+1)),t)),
                "one_row_witnesses":literal(a,s,baseline,t),
                "extra_from_last_supplier":sorted(set(literal(a,s,two,t))-set(literal(a,s,baseline,t)))}
    for seq in ([0,0,1,4,4,4],[0,0,1,2,3,4,5]):
        local=[None]+seq
        for bits in range(1<<len(seq)):
            chosen={i+1 for i in range(len(seq)) if bits>>i&1}
            for s in range(1,11):
                assert covered(local,s,chosen,Counter(seq))==len(literal(local,s,chosen,len(seq)))
    print(json.dumps({"panel":dict(visited),"source_examples":controls,"overlap_checks":1920},indent=2,sort_keys=True))


if __name__ == "__main__":
    main()
