"""Run the bounded census and check the exceptional word with literal position pairs."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import json
import os
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent


def pairs(word, s, positive=False):
    return [(i,j) for (i,a),(j,b) in combinations(enumerate(word,1),2)
            if a+b == s and (not positive or min(a,b)>0)]


def genuine(length):
    word=[0]
    while len(word)<length:
        word.append(len(pairs(word,word[-1])))
    return word


def literal_tree(b, h, rows, budget):
    """Enumerate child VALUES first, then check the two inequalties independently."""
    word = genuine(b)
    count = 0
    smallest = None
    hits = Counter()
    def rec(word, last, debt):
        nonlocal count, smallest
        count += 1
        if len(word)==h:
            return
        p=word[-1]
        exact=len(pairs(word,p))
        last_child=last.get(p)
        for v in range(2,exact+1):
            d=exact-v
            if d<debt.get(p,0):
                continue
            if (last_child is None or len(word)==b) and d:
                continue
            if last_child is not None and v<last_child+2:
                continue
            new_debt={**debt,p:d}
            if sum(new_debt.values())>budget or sum(n>0 for n in new_debt.values())>rows:
                continue
            smallest=v if smallest is None else min(smallest,v)
            if v==5:
                if d==0:
                    hits[word.count(p)]+=1
            else:
                rec(word+[v],{**last,p:v},new_debt)
    rec(word,dict(zip(word[:-1],word[1:])),{})
    return [count,smallest,hits[1],hits[2]]


def trace(word, seam=64):
    assert word[:seam+1]==genuine(seam+1) and word[-1]==5 and 5 not in word[:-1]
    last = {}
    debts = Counter()
    jumps = []
    for i,p in enumerate(word[:-1],1):
        c=word[i]
        exact=len(pairs(word[:i],p))
        delta = exact-c-debts[p]
        assert delta>=0
        if p not in last:
            assert c==exact
        elif p>0:
            j,u=last[p]
            assert c>=u+2
            born=[z for z in pairs(word[:i],p,True) if z[1]>j]
            assert len(born)-(c-u-2)==delta
            if delta:
                jumps.append(dict(parent=p,depart=i,child=c,exact=exact,
                                  omitted_births=born[-delta:]))
        debts[p]+=delta
        last[p]=(i,c)
    terminal=pairs(word[:-1],word[-2],True)
    assert len(terminal)==3 and word[-2]==105 and word[:-1].count(105)==1
    assert len(pairs(word[:-1],105))==5
    first=jumps[0]['depart']
    assert word[:first]==genuine(first) and word[first]!=genuine(first+1)[-1]
    return dict(first_wrong_child_position=first+1,last_deficits={p:q for p,q in debts.items() if q},
                omitted_births_by_departure=jumps,positive_pairs_at_105=terminal)


def main():
    complete=[]
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/'census'
        subprocess.run([os.environ.get('CXX','c++'),'-std=c++17','-O3',str(HERE/'census.cpp'),
                        '-o',str(exe)],check=True)
        def run(b,h,l,d):
            stdout=subprocess.check_output([exe,*map(str,(b,h,l,d))],text=True)
            counts,suffix=stdout.rstrip('\n').split('\n') if stdout.strip().count('\n') else (stdout.strip(),'')
            return list(map(int,counts.split())), list(map(int,suffix.split()))
        tests=0
        for b,h in ((8,24),(12,33),(20,40),(64,77)):
            for l,d in ((0,0),(1,1),(1,4),(2,4)):
                got,_=run(b,h,l,d)
                assert got==literal_tree(b,h,l,d)
                tests+=1
        for h,l,d in ((101,3,1_000_000),(164,2,1_000_000),(420,1,1_000_000),(4096,1,1)):
            counts,suffix=run(64,h,l,d)
            result=dict(last_position=h,maximum_faulty_rows=l,maximum_debt=d,
                        explored_prefixes=counts[0],minimum_child=counts[1],
                        exact_fives_by_first_and_second_ranks=counts[2:])
            if suffix:
                assert len(suffix)==37
                result.update(shortest_suffix=suffix,certificate=trace(genuine(64)+suffix))
            complete.append(result)
    print(json.dumps(dict(checkpoint=64,small_complete_reference_cases=tests,census=complete),indent=2))


if __name__=='__main__':
    main()
