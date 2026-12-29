from collections import Counter, defaultdict
import math, sys

def proj2(t, p):
    l,m,n,a,b=p
    # doubled coordinates of P_t
    return (2*t*a, 2*t*b, (2-t)*l + 2*t*(a*m+b*n), 2*(1-t)*m, 2*(1-t)*n)
def dir2(p):
    l,m,n,a,b=p
    return (2*a, 2*b, -l + 2*(a*m+b*n), -2*m, -2*n)

def ent(vals):
    cnt=Counter(vals); N=len(vals)
    return -sum((c/N)*math.log(c/N) for c in cnt.values()), len(cnt)

def run(L):
    params=[(l,m,n,a,b) for l in range(1,L*L+1) for m in range(1,L+1) for n in range(1,L+1) for a in range(1,L+1) for b in range(1,L+1)]
    s,u,v,r,c=0,1,1,2,1
    by_s=defaultdict(list); by_v=defaultdict(list)
    for p in params:
        by_s[proj2(s,p)].append(p); by_v[proj2(v,p)].append(p)
    # count variables online to save memory
    cnts={k:Counter() for k in ['U','V','X','D','Z','Y','W','XV','ZY','ZW']}
    N=0
    for b in params:
        for a in by_s[proj2(s,b)]:
            for cc in by_v[proj2(v,b)]:
                N+=1
                U=proj2(s,b); V=proj2(v,b); X=proj2(u,a); Z=proj2(r,a)
                D=dir2(cc)
                Y=tuple(X[i]+c*D[i] for i in range(5))
                W=tuple(U[i]+2*D[i] for i in range(5)) # lam=2
                for k,val in [('U',U),('V',V),('X',X),('D',D),('Z',Z),('Y',Y),('W',W),('XV',(X,V)),('ZY',(Z,Y)),('ZW',(Z,W))]:
                    cnts[k][val]+=1
    logM=4*math.log(L)
    def H(k):
        cnt=cnts[k]
        return -sum((c/N)*math.log(c/N) for c in cnt.values())
    res={}
    for k in ['U','V','X','Y','Z','W']:
        res[k]=H(k)/logM
    res['q']=H('XV')/logM; res['zw']=H('ZW')/logM; res['zy']=H('ZY')/logM
    res['h']=math.log(len(params))/logM
    res['walk']=math.log(N)/logM
    res['w']=(math.log(N)-H('ZY'))/logM
    res['N']=N
    return res

for L in [2,3,4]:
    r=run(L)
    print("L",L,{k:(round(v,6) if isinstance(v,float) else v) for k,v in r.items()})
