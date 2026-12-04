"""Certify the optimized weighted capacities by augmenting a maximum zero-cost independent set."""

import argparse
from array import array
import gzip
import hashlib
import json
from pathlib import Path


def run(paths):
    upper = 1061836
    count=array('I',[0])*(upper+1)
    index=0
    for path, expected, end in zip(paths,("ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b",
                                         "056aa4dd5f6ee3bac55f6eb8b8156ff7891602b6ab4a6fc3583974a761c8e91c"),(1000000,1500000)):
        assert hashlib.sha256(path.read_bytes()).hexdigest()==expected
        with gzip.open(path,"rb") as stream:
            for line in stream:
                if not line.strip() or line.startswith(b"#"):continue
                j,v=map(int,line.split())
                index+=1
                assert j==index and v>=0
                if v<=upper:count[v]+=1
        assert index==end
    take=bytearray(upper+2)
    for h in range(2,upper+1):
        take[h] = count[h]==0 and not take[h-1]
    paid=[]
    for h in range(2,upper):
        if count[h]==1 and not any(take[h-1:h+2]) and (not paid or paid[-1]+1<h):
            paid.append(h)
            if len(paid)==3:break
    assert len(paid)==3
    ans={}
    for key,budget,limit in [("first",3,1061666),("second",1,upper)]:
        holes=0
        maxima=[(-1,0)]*(budget+1)
        for h in range(2,limit+1):
            holes+=take[h]
            if h < paid[-1]+1:continue
            for q in range(budget+1):
                # Feasible: all selected holes plus first q paid singleton offsets.
                # Necessary: delete the at-most-q occupied entries of any candidate.
                n=holes+q
                score=h-1-2*n
                if score>maxima[q][0]:maxima[q]=(score,h)
        assert all(s>paid[-1]+1 for s,h in maxima)
        ans[key]=maxima
    return {"one_cost_independent_augmentations":paid,"optimized_value_and_first_height":ans,
            "second_joint_bound":sum(v for v,h in ans["second"])}


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("irvine",type=Path);p.add_argument("continuation",type=Path)
    a=p.parse_args();print(json.dumps(run((a.irvine,a.continuation)),indent=2,sort_keys=True))
