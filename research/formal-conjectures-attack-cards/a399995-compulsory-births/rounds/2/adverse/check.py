"""Reconstruct row deficits, block schedules and singleton-omission controls."""
from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path
import json
import os
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent


def pairs(word, target, positive=False):
    return [(i,j) for (i,x),(j,y) in combinations(enumerate(word,1),2)
            if x+y==target and (not positive or min(x,y)>0)]


def genuine(n):
    w=[0]
    while len(w)<n:
        w.append(len(pairs(w,w[-1])))
    return w


def trace(w):
    prev={}
    debt=Counter()
    errors=[]
    for i,p in enumerate(w[:-1],1):
        q=len(pairs(w[:i],p))
        d=q-w[i]
        assert d>=debt[p]
        if p not in prev:
            assert d==0
        elif p>0:
            assert w[i]>=prev[p]+2
        if d>debt[p]:
            errors.append([i,p,q,w[i],d-debt[p]])
        debt[p]=d
        prev[p]=w[i]
    return {p:d for p,d in debt.items() if d},errors


def schedule(w,B):
    """Remove an admissible latest row. Check the reverse schedule by literal pairs."""
    seq=defaultdict(list)
    for p,c in zip(w[B-1:-1],w[B:]):
        seq[p].append(c)
    rank=Counter(w[:-1])
    active=set(seq)
    removal=[]
    while active:
        h=Counter(w[:B])
        for p in active:
            h.update(seq[p])
        for p in sorted(active):
            y=seq[p][-1]
            h[y]-=1
            R=sum(h[x]*h[p-x] if 2*x<p else h[x]*(h[x]-1)//2
                  for x in range(1,p//2+1))
            h[y]+=1
            if 2*rank[p]+R<=y:
                break
        else:
            return sorted(active),None
        active.remove(p)
        removal.append(p)
    order=list(reversed(removal))
    visible=w[:B]
    for p in order:
        visible.extend(seq[p][:-1])
        assert 2*rank[p]+len(pairs(visible,p,True))<=seq[p][-1]
        visible.append(seq[p][-1])
    return [],order


def witness(row):
    B=row['seam']
    w=genuine(B)+row['suffix']
    assert w[-1]==5 and 5 not in w[:-1] and w[B]==genuine(B+1)[-1]
    debt,errors=trace(w)
    s=w[-2]
    arrivals=[i for i,x in enumerate(w[:-1],1) if x==s]
    assert len(arrivals)==(2 if row['id'].startswith('return') else 1)
    R=pairs(w[:-1],s,True)
    assert 2*len(arrivals)+len(R)==5 and s not in debt
    start=errors[0][0]
    assert genuine(start)==w[:start] and genuine(start+1)[-1]!=w[start]
    final,ordr=schedule(w,B)
    assert not final
    detected=[b for b in range(3,start) if schedule(w,b)[0]]
    final2,sched2=schedule(w,start-1)
    if row['id'] in ('first109','return78','return89'):
        assert not detected
    return dict(id=row['id'],seam=B,length=len(w),parent=s,arrivals=arrivals,
                first_child=w[arrivals[0]],positive_pairs=R,first_bad_departure=start,
                final_debts=debt,total_omitted=sum(debt.values()),schedule_at_seam=ordr,
                detecting_genuine_seams=detected,last_legal_seam=start-1,
                last_seam_residue=final2,last_seam_schedule=sched2)


def one_pair():
    direct=genuine(8)+[5]
    d,e=trace(direct)
    assert d=={4:1} and e==[[8,4,6,5,1]] and (3,7) in pairs(direct[:8],4,True)
    nine=genuine(21)+[13,13,15,15,17,20,9]
    f,j=trace(nine)
    assert f=={8:1} and j==[[21,8,14,13,1]]
    assert len(pairs(nine[:-1],20,True))==7 and nine[:-1].count(20)==1
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/'census'
        cpp=HERE.parents[1]/'1/adverse/census.cpp'
        subprocess.run([os.environ.get('CXX','c++'),'-O3','-std=c++17',str(cpp),'-o',str(exe)],check=True)
        counts=list(map(int,subprocess.check_output([exe,'3','4096','1','1'],text=True).split()))
    assert counts[2:]==[0,0]
    return dict(genuine_checkpoint=3,maximum_total_omitted=1,horizon=4096,
                census_prefixes=counts[0],exact_fives_by_ranks=counts[2:],
                immediate_assigned_five=direct,its_single_error=e,
                exact_terminal_nine=nine,nine_single_error=j,
                pairs_at_20=pairs(nine[:-1],20,True))


def main():
    rows=json.loads((HERE/'words.json').read_text())
    rows.append(json.loads((HERE/'checkpoint-control.json').read_text()))
    print(json.dumps(dict(words=[witness(r) for r in rows],one_pair=one_pair()),indent=2))


if __name__=='__main__':
    main()
