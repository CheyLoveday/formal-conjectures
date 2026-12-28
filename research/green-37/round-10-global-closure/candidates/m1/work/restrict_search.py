#!/usr/bin/env python3
"""Floating-point search control on full-exponent subgraphs of round-09 m6.
Not a proof certificate. Genuine chain weights are retained.
"""
import json, math, sys
from pathlib import Path
import numpy as np
MOD=5
PARAM=(0,3,1)
G0=json.load(open(Path(__file__).with_name('graph.json')))
G0=np.array(G0,dtype=np.int64)%5
LOGM=math.log(64)
def enc(v):
    return np.sum(v*np.array([5**j for j in range(6)],dtype=np.int64),axis=-1)
P=np.empty((3,len(G0)),dtype=np.int64)
D=enc((G0[:,1]-G0[:,0])%5)
for ti,t in enumerate(PARAM):
    P[ti]=enc(((1-t)*G0[:,0]+t*G0[:,1])%5)
assert len(set(D))==len(G0)
def entropy(keys,weights):
    _,inv=np.unique(np.asarray(keys,dtype=np.int64),return_inverse=True)
    p=np.bincount(inv,weights=np.asarray(weights,dtype=float))
    p=p[p>1e-15];p=p/p.sum()
    return float(-np.sum(p*np.log(p))/LOGM)
def profile(ids,s,u,v,r):
    ids=np.asarray(ids,dtype=np.int64);n=len(ids);h=math.log(n)/LOGM
    buckets_s={};buckets_v={}
    for i,g in enumerate(ids):
        buckets_s.setdefault(int(P[s,g]),[]).append(i)
        buckets_v.setdefault(int(P[v,g]),[]).append(i)
    qa=[];qb=[];qw=[];aa=[];bb=[];cc=[];ww=[]
    for ib in range(n):
        al=buckets_s[int(P[s,ids[ib]])];cl=buckets_v[int(P[v,ids[ib]])]
        qa.extend(al);qb.extend([ib]*len(al));qw.extend([1/(n*len(al))]*len(al))
        for ia in al:
            aa.extend([ia]*len(cl));bb.extend([ib]*len(cl));cc.extend(cl)
            ww.extend([1/(n*len(al)*len(cl))]*len(cl))
    qa=np.asarray(qa,dtype=np.int64);qb=np.asarray(qb,dtype=np.int64);qw=np.asarray(qw,dtype=float)
    aa=np.asarray(aa,dtype=np.int64);bb=np.asarray(bb,dtype=np.int64)
    cc=np.asarray(cc,dtype=np.int64);ww=np.asarray(ww,dtype=float)
    gids=ids
    q=entropy(P[u,gids[qa]]*15625+P[v,gids[qb]],qw)
    habc=entropy((aa*n+bb)*n+cc,ww)
    out={'n':n,'h':h,'q':q,'habc':habc,'xs':entropy(P[s,gids],np.ones(n)/n),
         'xu':entropy(P[u,gids],np.ones(n)/n),'xv':entropy(P[v,gids],np.ones(n)/n)}
    for c in (1,2,3,4):
        avec=((1-PARAM[u])*G0[gids[aa],0]+PARAM[u]*G0[gids[aa],1])%5
        dvec=(G0[gids[cc],1]-G0[gids[cc],0])%5
        y=enc((avec+c*dvec)%5)
        out[f'y{c}']=entropy(y,ww)
        if c==1:
            z=P[r,gids[aa]]
            lam=c*(PARAM[r]-PARAM[s])*pow(PARAM[r]-PARAM[u],-1,5)%5
            bvec=((1-PARAM[s])*G0[gids[bb],0]+PARAM[s]*G0[gids[bb],1])%5
            wvec=enc((bvec+lam*dvec)%5)
            joint=entropy(z*15625+wvec,ww)
            out['joint']=joint;out['wrev']=habc-joint
            hz=entropy(P[r,gids],np.ones(n)/n);hw=entropy(wvec,ww)
            out['K']=hz+hw-joint
    return out
def summarize(x):
    c=min((1,2,3,4),key=lambda c:abs(x[f'y{c}']-x['h']))
    target=x['h']+(2*x['h']-2)/x['h'];R=2*(x['h']-1)**2/x['h']
    return {'n':x['n'],'h':x['h'],'q':x['q'],'c':c,'y':x[f'y{c}'],
            'xs':x['xs'],'xu':x['xu'],'xv':x['xv'],'joint':x['joint'],
            'target':target,'joint-target':x['joint']-target,'wrev':x['wrev'],'R':R,'K':x['K']}
def run(ids,label):
    best=None
    for s in range(3):
        for u in range(3):
            if u==s:continue
            for v in range(3):
                if v==s:continue
                r=next(r for r in range(3) if r!=s and r!=u)
                z=summarize(profile(ids,s,u,v,r));z.update({'s':s,'u':u,'v':v,'r':r})
                score=max(abs(z['q']-2),abs(z['y']-z['h']),abs(z['xs']-1),abs(z['xu']-1),abs(z['xv']-1))
                z['score']=score
                if best is None or score<best['score']:best=z
    print(label,json.dumps(best,sort_keys=True),flush=True)
    return best
if __name__=='__main__':
    seed=int(sys.argv[1]) if len(sys.argv)>1 else 1
    count=int(sys.argv[2]) if len(sys.argv)>2 else 10
    rng=np.random.default_rng(seed);run(np.arange(len(G0)),'full')
    for k in range(count):
        n=int(rng.integers(700,1024));ids=np.sort(rng.choice(len(G0),size=n,replace=False))
        run(ids,f'random-{k}')
