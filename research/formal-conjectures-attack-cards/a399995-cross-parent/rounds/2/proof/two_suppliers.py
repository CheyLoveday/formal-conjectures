"""Verify a fixed rule on second arrivals, remembering both actual suppliers."""
from collections import Counter, defaultdict
from itertools import combinations
import gzip
import hashlib
import json
from pathlib import Path


def witnesses(a, row, freq, s):
    return [(i,j) for i in row if s < 2*a[i] and a[i]<s
            for j in freq.get(s-a[i],[])]


def main():
    path=Path(__file__).resolve().parents[3]/"inputs/seed-16384.json.gz"
    frozen=json.loads(gzip.decompress(path.read_bytes()))
    a=[None]+frozen['prefix']
    assert hashlib.sha256(''.join(f"{x}\n" for x in a[1:]).encode()).hexdigest()==frozen['prefix_sha256_decimal_lf']
    row=defaultdict(list)
    positions=defaultdict(list)
    counts=Counter()
    examples={}
    for t in range(1,len(a)-1):
        q,s=a[t:t+2]
        positions[q].append(t)
        if t>=2:
            row[a[t-1]].append(t)
        if t<64 or s<=47 or len(positions[s])!=1:
            continue
        i,=positions[s]
        p=a[i-1]
        assert p!=q
        first=witnesses(a,row[p],positions,s)
        second=witnesses(a,row[q],positions,s)
        both=first+second
        assert len(set(both))==len(both)
        counts['eligible']+=1
        counts['first_supplier_two']+=len(first)>=2
        counts['last_supplier_two']+=len(second)>=2
        counts['either_supplier_alone_two']+=max(len(first),len(second))>=2
        counts['union_two']+=len(both)>=2
        counts['one_each']+=len(first)==len(second)==1
        for name,test in [('strict_gain',len(first)==len(second)==1),('empty',not both)]:
            if test and name not in examples:
                literal=[(h,j) for h,j in combinations(range(1,t+1),2) if min(a[h],a[j])>0 and a[h]+a[j]==s]
                assert all(tuple(sorted(pair)) in literal for pair in both)
                bins=Counter('old-old' if j<=i else 'old-new' if h<=i else 'new-new' for h,j in literal)
                examples[name]={'target':s,'arrivals':[i,t+1],'suppliers':[p,q],
                                'first_row_pairs':first,'second_row_pairs':second,
                                'first_departure':a[i+1], 'all_pairs_by_time':dict(bins)}
    print(json.dumps({'panel':dict(counts),'controls':examples},indent=2,sort_keys=True))


if __name__=='__main__':
    main()
