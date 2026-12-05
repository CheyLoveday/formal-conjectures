"""Certify minimum row counts for the last-exit projection on the two sparse witnesses."""
from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import tempfile
import subprocess
import sys
import os
import json

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parents[1]/'2/proof'))
from stack_counts import stacks, close, genuine, positive_pairs
from check import inspect


def prove_minimum(exe,w,b,k,winner):
    rows=stacks(w,b)
    frozen=Counter(w[:b])
    ranks=Counter(w[:-1])
    faults=inspect(w)[1]
    def score(p,selection):
        _,_,arrivals,_,_=close(rows,w[b-1],w[-2],p,selection)
        return 2*ranks[p]+positive_pairs(frozen+arrivals,p)-rows[p][-1]
    p=winner[0]
    assert len(winner)==len(set(winner))==k and score(p,winner)>0
    maxima=[]
    for p in sorted(faults):
        if k==1:
            continue
        payload=' '.join(map(str,[b,len(w),p,k-1,*w]))
        fields=list(map(int,subprocess.check_output([exe],input=payload.encode()).split()))
        n,m,*S=fields
        assert n==comb(len(rows)-1,k-2)
        assert len(set(S))==len(S)==k-1 and S[0]==p
        assert m==score(p,S)<=0
        if len(S)<=4:
            # Independent enumeration of each bounded small-arity maximum.
            others=sorted(set(rows)-{p})
            assert max(score(p,[p,*T]) for T in combinations(others,k-2))==m
        maxima.append(dict(parent=p,tested=n,maximum=m,maximizer=S))
    return dict(seam=b,available_rows=len(rows),minimum_rows=k,
                parents_checked=sorted(faults),maxima_at_size_one_less=maxima,
                winning_rows=winner,positive_margin=score(winner[0],winner))


def main():
    rows=json.loads((HERE/'words.json').read_text())
    source=[genuine(r['seam'])+r['suffix'] for r in rows]
    checks=[(source[0],3,9,[10,1,2,3,4,6,7,8,11]),
            (source[0],18,1,[10]),
            (source[1],3,10,[8,2,4,6,7,10,11,25,52,61]),
            (source[1],20,5,[8,4,25,52,61])]
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/'selected'
        subprocess.run([os.environ.get('CXX','c++'),'-std=c++17','-O3',str(HERE/'selected.cpp'),
                        '-o',str(exe)],check=True)
        data=[dict(hazard_parent=w[-2],**prove_minimum(exe,w,b,k,S)) for w,b,k,S in checks]
    print(json.dumps(data,indent=2))


if __name__=='__main__':
    main()
