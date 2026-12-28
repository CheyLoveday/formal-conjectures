#!/usr/bin/env python3
"""Coordinate-ascent falsification of vector-group ZY on the 353-state Q."""
import argparse,json
from pathlib import Path
import numpy as np
import search_nonshannon as s

def value(q): return int(s.zy_exact(*(s.STATES[i] for i in q)))

def ascend(q,max_steps=100):
    q=np.array(q,dtype=np.int32)
    v=value(q)
    for step in range(max_steps):
        improved=False
        for k in range(4):
            qq=np.repeat(q[:,None],s.NS,axis=1)
            qq[k]=np.arange(s.NS,dtype=np.int32)
            vals=s.zy_batch(*qq)
            j=int(np.argmax(vals)); nv=int(vals[j])
            if nv>v:
                q[k]=j; v=nv; improved=True
        if not improved: break
    assert v==value(q)
    return v,tuple(int(x) for x in q),step+1

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--starts',type=int,default=10000)
    ap.add_argument('--seed',type=int,default=77123)
    ap.add_argument('--output',default='zy_ascent.json')
    a=ap.parse_args(); rng=np.random.default_rng(a.seed)
    best=(-10**9,None,None); hits=[]; max_steps=0
    # Include structured singleton and page-mixed seeds in addition to random.
    seeds=[]
    for _ in range(a.starts): seeds.append(tuple(rng.integers(0,s.NS,size=4)))
    for start,q0 in enumerate(seeds):
        v,q,steps=ascend(q0); max_steps=max(max_steps,steps)
        if v>best[0]: best=(v,q,steps)
        if v>0:
            hit={'value_over_6':v,'state_indices':q,
                 'groups':[s.label_state(i) for i in q], 'start':start}
            hits.append(hit)
            if len(hits)>=20: break
    out={'family':'ZY','starts_completed':start+1,'max_ascent_steps':max_steps,
         'best':{'value_over_6':best[0],'state_indices':best[1],
                 'groups':None if best[1] is None else [s.label_state(i) for i in best[1]]},
         'hits':hits,'scope':'heuristic coordinate ascent; absence of hits is not exhaustive'}
    Path(a.output).write_text(json.dumps(out,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(out,indent=2))
if __name__=='__main__': main()
