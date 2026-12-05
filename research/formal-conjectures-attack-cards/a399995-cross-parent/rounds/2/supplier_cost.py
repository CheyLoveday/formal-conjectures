"""Optimize reflected-offset thresholds on the previously authenticated 1,500,000 terms."""
import argparse
from collections import Counter
import gzip
import hashlib
from itertools import combinations, product
import json
from pathlib import Path


def load(paths):
    freq = Counter()
    expected = ("ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b",
                "056aa4dd5f6ee3bac55f6eb8b8156ff7891602b6ab4a6fc3583974a761c8e91c")
    i = 0
    for path, digest, end in zip(paths, expected, (1_000_000, 1_500_000), strict=True):
        if hashlib.sha256(path.read_bytes()).hexdigest()!=digest:
            raise ValueError("unexpected compressed table")
        with gzip.open(path,"rt") as stream:
            for line in stream:
                if not line.strip() or line.startswith("#"):
                    continue
                pos, x = map(int,line.split())
                i += 1
                if i != pos or x < 0:
                    raise ValueError("invalid row")
                freq[x] += 1
        if i!=end:
            raise ValueError("incomplete table")
    return freq


def capacities(freq, hmax, budget):
    prev2 = prev = [0]*(budget+1)
    for h in range(2,hmax+1):
        weight = freq[h]
        cur = prev.copy()
        for q in range(weight,budget+1):
            cur[q] = max(prev[q], 1+prev2[q-weight])
        yield h, cur
        prev2, prev = prev, cur


def optimize(freq, smin, budget):
    best = [None]*(budget+1)
    for h, cap in capacities(freq,(smin-1)//2,budget):
        for q, alpha in enumerate(cap):
            lower = h-1-2*alpha
            if best[q] is None or lower>best[q]["minimum_positive_pairs_at_supplier"]:
                best[q] = dict(budget=q, height=h, capacity=alpha, earlier_children=alpha+1,
                               minimum_positive_pairs_at_supplier=lower)
    return best


def controls():
    count=0
    for tail in product(range(3),repeat=6):
        freq=Counter(dict(enumerate(tail,2)))
        for h, got in capacities(freq,7,3):
            exact=[0]*4
            for length in range(h):
                for support in combinations(range(2,h+1),length):
                    if any(b-a==1 for a,b in zip(support,support[1:])):
                        continue
                    cost=sum(freq[d] for d in support)
                    for q in range(cost,4):
                        exact[q]=max(exact[q],length)
            assert got==exact
            count+=1
    return count


if __name__=="__main__":
    arg=argparse.ArgumentParser(description=__doc__)
    arg.add_argument("irvine",type=Path)
    arg.add_argument("continuation",type=Path)
    a=arg.parse_args()
    freq=load((a.irvine,a.continuation))
    first=optimize(freq,2123334,3)
    second=optimize(freq,2123674,1)
    print(json.dumps(dict(literal_control_instances=controls(),first=first,second=second,
                         second_joint_lower=sum(row["minimum_positive_pairs_at_supplier"] for row in second)),
                     indent=2))
