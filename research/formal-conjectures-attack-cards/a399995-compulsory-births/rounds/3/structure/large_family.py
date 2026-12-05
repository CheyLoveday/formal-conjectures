"""Verify the parity obstruction after the 1,500,000-term checkpoint."""
import argparse
from array import array
import gzip
import hashlib
import json
from pathlib import Path

EXPECTED=("ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b",
          "056aa4dd5f6ee3bac55f6eb8b8156ff7891602b6ab4a6fc3583974a761c8e91c")


def run(paths):
    k=1_063_288
    c=array('I',[0])*(k+6)
    index=top=0
    for path,digest,end in zip(paths,EXPECTED,(1_000_000,1_500_000),strict=True):
        assert hashlib.sha256(path.read_bytes()).hexdigest()==digest
        with gzip.open(path,'rb') as stream:
            for row in stream:
                if row.startswith(b'#') or not row.strip():
                    continue
                j,v=map(int,row.split())
                index+=1
                assert j==index and 0<=v<k
                c[v]+=1
                top=max(v,top)
        assert index==end
    assert top==k-1 and list(c[:12])==[2,1,2,1,2,0,4,1,2,0,2,1]
    for v in range(1,k+1):
        if v not in (5,9):
            c[v]=max(1,c[v])
            if v>k-5:
                c[v]+=c[v]%2
    s=2*k+11
    out=[]
    for name,d,q,h in [('first5',1,3,0),('return2',1,1,2),('return3',5,1,3),('first9',1,7,0)]:
        low=c[:]
        low[6]=21
        if h: low[h]+=1
        p=s-d
        n3=(q-1 if h==0 else 0)
        high={p:1,p-4:(s-2-2*n3-21)//2}
        if n3: high[s-3]=n3
        if h: high[s]=1
        if h==3: high[s-1]=1
        assert min(high)>s//2 and p>2*k
        # Both targets exceed twice the largest occupied low label; zeros are in the low half.
        actual=lambda target: sum(m*low[target-z] for z,m in high.items() if 0<=target-z<=k)
        assert actual(p)==s-21 and actual(s)-2*int(h!=0)==q
        donors=[(u,low[u]) for u in range(k+1) if low[u] and not low[u+d]]
        assert donors and all(n%2==0 for u,n in donors)
        assert low[6]==21 and low[6+d]==1 and low[k]==2
        out.append(dict(kind=name,delta=d,eligible_positive_gain_donors=donors))
    return dict(checkpoint=index,maximum=top,K=k,least_odd_s=s,controls=out)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('irvine',type=Path)
    p.add_argument('continuation',type=Path)
    args=p.parse_args()
    print(json.dumps(run((args.irvine,args.continuation)),indent=2))
