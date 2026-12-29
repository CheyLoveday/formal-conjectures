from collections import Counter, defaultdict
from fractions import Fraction
import math, sys

def P_t(t, params):
    # params (l,m,n,a,b); scaled integer coords perhaps fractions
    l,m,n,a,b=params
    return (Fraction(t*a), Fraction(t*b), Fraction(1) - Fraction(t,2), ) # placeholder
# use exact formulas directly
def proj(t, p):
    l,m,n,a,b=p
    return (t*a, t*b, (Fraction(2-t,2))*l + t*(a*m+b*n), (1-t)*m, (1-t)*n)

def entropy_vals(vals):
    cnt=Counter(vals); N=len(vals)
    return -sum((c/N)*math.log(c/N) for c in cnt.values()), len(cnt)

def run(L):
    # l in 0..L^2 (or 1..L^2), m,n,a,b in 0..L (or 1..L); use 0.. inclusive may include zero dir; use 1.. ranges avoid zero
    params=[(l,m,n,a,b) for l in range(1,L*L+1) for m in range(1,L+1) for n in range(1,L+1) for a in range(1,L+1) for b in range(1,L+1)]
    s,u,v,r,c=0,1,1,2,1
    by_s=defaultdict(list); by_v=defaultdict(list)
    for p in params:
        by_s[proj(s,p)].append(p)
        by_v[proj(v,p)].append(p)
    print("L",L,"lines",len(params),"fib_sizes",dict(sorted(Counter(len(x) for x in by_s.values()).items())),"fibv",dict(sorted(Counter(len(x) for x in by_v.values()).items())))
    walks=[]
    for b in params:
        for a in by_s[proj(s,b)]:
            for cc in by_v[proj(v,b)]:
                walks.append((a,b,cc))
    N=len(walks)
    print(" walks",N)
    # variables
    U=[];V=[];X=[];D=[];Z=[];Y=[];W=[];T=[]
    lam=Fraction(c*(r-s), r-u) # 2
    for a,b,cc in walks:
        Ui=proj(s,b); Vi=proj(v,b); Xi=proj(u,a); Di=(cc[3],cc[4], -Fraction(cc[0],2)+cc[3]*cc[1]+cc[4]*cc[2], -cc[1], -cc[2])
        # note direction d=(a,b,-l/2+am+bn,-m,-n), params cc=(l,m,n,a,b)
        Zi=proj(r,a)
        Yi=tuple(Xi[k]+c*Di[k] for k in range(5))
        Wi=tuple(Ui[k]+lam*Di[k] for k in range(5))
        U.append(Ui);V.append(Vi);X.append(Xi);D.append(Di);Z.append(Zi);Y.append(Yi);W.append(Wi)
    # logM = 4 log L
    logM=4*math.log(L)
    def Hs(vals): return entropy_vals(vals)[0]
    res={}
    res['H_U']=Hs(U)/logM; res['H_V']=Hs(V)/logM; res['H_X']=Hs(X)/logM
    res['H_Y']=Hs(Y)/logM; res['H_Z']=Hs(Z)/logM; res['H_W']=Hs(W)/logM
    res['H_XY']=Hs(list(zip(X,Y)))/logM
    res['H_XV']=Hs(list(zip(X,V)))/logM
    res['H_ZW']=Hs(list(zip(Z,W)))/logM
    res['H_ZY']=Hs(list(zip(Z,Y)))/logM
    res['H_walk']=math.log(N)/logM
    res['h']=math.log(len(params))/logM
    res['w']=(math.log(N)-Hs(list(zip(Z,Y))))/logM
    res['q']=res['H_XV']; res['y']=res['H_Y']; res['x_s']=res['H_U'];res['x_u']=res['H_X'];res['x_v']=res['H_V']
    res['supp']=(len(Counter(U)),len(Counter(X)),len(Counter(Y)))
    return res

for L in [2,3]:
    r=run(L)
    print({k:(round(v,5) if isinstance(v,float) else v) for k,v in r.items()})
