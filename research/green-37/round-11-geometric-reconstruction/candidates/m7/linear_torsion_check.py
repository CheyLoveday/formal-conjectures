from fractions import Fraction
from collections import Counter, defaultdict
import math, sys

def run(p, c=1):
    # V=F_p^3, P=diag(0,-1,-2) i.e. diag(0,p-1,p-2)
    def P(v): return (0, (-v[1])%p, (-2*v[2])%p)
    def add(u,v): return tuple((x+y)%p for x,y in zip(u,v))
    def sub(u,v): return tuple((x-y)%p for x,y in zip(u,v))
    def smul(t,u): return tuple((t*x)%p for x in u)
    def L(t,v): return add(P(v), smul(t,v))
    V=[(x,y,z) for x in range(p) for y in range(p) for z in range(p)]
    zero=(0,0,0)
    G=[v for v in V if v!=zero]
    # line represented by v (base=P(v), dir=v); direction unique trivially
    # projections P_t(line)=L(t,v)
    # choose s=0,u=2,v=1,r=1
    s,u,v,r = 0,2,1,1
    # fibers P_s and P_v over line B
    by_s=defaultdict(list); by_v=defaultdict(list)
    for w in G:
        by_s[L(s,w)].append(w)
        by_v[L(v,w)].append(w)
    # Verify recoveries model-level on all G lines:
    # direction unique
    assert len(set(G))==len(G)
    # (U,V) recovers B: L_s(b) and L_v(b), difference gives (v-s)b? L_v-L_s=(v-s)I=1*I so b=L_v(b)-L_s(b)
    for b in G:
        assert sub(L(v,b),L(s,b))==b
    # any two distinct slopes t1,t2 recover w from projections: L(t2,w)-L(t1,w)=(t2-t1)w
    # compute λ_r
    lam = (c*(r-s)*pow((r-u)%p,-1,p))%p
    # c=1, r=1,u=2 => -1 mod p
    # build chains: B uniform on G, A uniform in by_s[P_s(B)], C uniform in by_v[P_v(B)]
    walks=[]
    for b in G:
        fb=by_s[L(s,b)]
        fc=by_v[L(v,b)]
        for a in fb:
            for cc in fc:
                walks.append((a,b,cc))
    total=len(walks)
    # verify all legal: projections equal
    for a,b,cc in walks:
        assert L(s,a)==L(s,b)
        assert L(v,cc)==L(v,b)
    # variables per walk
    # A line = a; B=b; C=cc
    U=[L(s,b) for a,b,cc in walks]
    Vv=[L(v,b) for a,b,cc in walks]
    X=[L(u,a) for a,b,cc in walks]
    D=[cc for a,b,cc in walks]  # d(C)=cc direction
    Z=[L(r,a) for a,b,cc in walks]
    Y=[add(X[i], smul(c,D[i])) for i in range(total)]
    W=[add(U[i], smul(lam,D[i])) for i in range(total)]
    # Verify exact identity Y = alpha Z + beta W with alpha=(u-s)/(r-s), beta=(r-u)/(r-s)
    alpha=( (u-s)*pow((r-s)%p,-1,p))%p
    beta=( (r-u)*pow((r-s)%p,-1,p))%p
    assert alpha%p!=0 and beta%p!=0 and lam%p!=0
    for i in range(total):
        assert Y[i]==add(smul(alpha,Z[i]), smul(beta,W[i])), (i,Y[i],Z[i],W[i])
    # Recoveries on each walk: (W,Y)->Z; (U,W)->D; (U,Z)->A? transitions etc
    # (U,Z)->? A from U=P_0(A)=P(a)? Wait A line param a; P_0(A)=base of A=P(a). (U=P(a), Z=P_1(a)); difference? L_1(a)-L_0(a)=a direction => recover a.
    for a,b,cc in walks:
        assert sub(L(1,a), L(0,a))==a
    # helper entropy from list of values
    def H(vals):
        cnt=Counter(vals); N=len(vals)
        return -sum((m/N)*math.log(m/N) for m in cnt.values()), len(cnt)
    # entropies in natural log base? Use log base p so normalized by log_p M; M=p^2 asymptotic
    def Hp(vals):
        h,_=H(vals); return h/math.log(p)
    def Hpair(x,y):
        return Hp(list(zip(x,y)))
    res={}
    res['N_walks']=total
    res['log_M_p']= 2 # asymptotic rank 2; use p^2
    for name,vals in [('U',U),('V',Vv),('X',X),('Y',Y),('Z',Z),('W',W),('D',D)]:
        h,n=H(vals); res['H_'+name+'_nat/logp']=h/math.log(p); res['H_'+name+'_lognat']=h; res['supp_'+name]=n
    res['H_XV/logp']=Hpair(X,Vv)
    res['H_ZW/logp']=Hpair(Z,W)
    res['H_ZY/logp']=Hpair(Z,Y)
    res['H_UW/logp']=Hpair(U,W)
    res['H_UD/logp']=Hpair(U,D)
    res['q']=res['H_XV/logp']/2.0
    res['y']=res['H_Y_nat/logp']/2.0
    res['x_s']=res['H_U_nat/logp']/2.0
    res['x_u']=res['H_X_nat/logp']/2.0
    res['x_v']=res['H_V_nat/logp']/2.0
    res['joint_ZW']=res['H_ZW/logp']/2.0
    res['w_reverse']= (res['H_XV/logp'] - res['H_ZW/logp'])/2.0 # since (U,O) recovers walk H(walk)=? use formula later
    # exact walk entropy
    Hwalk=math.log(total)
    res['H_walk/logp']=Hwalk/math.log(p)
    res['H_walk_norm']=Hwalk/math.log(p)/2.0
    res['w']= (Hwalk - res['H_ZW/logp']*math.log(p))/math.log(p)/2.0
    # posterior output fibers at O=(Z,Y) and (Z,W)
    out=defaultdict(list)
    for i in range(total): out[(Z[i],Y[i])].append(i)
    lens=Counter(len(x) for x in out.values())
    res['O_fibers']=dict(lens); res['num_outputs']=len(out)
    outw=defaultdict(list)
    for i in range(total): outw[(Z[i],W[i])].append(i)
    res['ZW_fibers']=dict(Counter(len(x) for x in outw.values())); res['num_ZW']=len(outw)
    # exact total walks from fiber products
    tot2=sum(len(by_s[L(s,b)])*len(by_v[L(v,b)]) for b in G)
    assert tot2==total
    return res

for p in [3,5,7]:
    res=run(p)
    print("p=",p)
    for k in ['N_walks','num_outputs','num_ZW','supp_U','supp_V','supp_X','supp_Y','supp_Z','supp_W','O_fibers','ZW_fibers',
              'q','y','x_s','x_u','x_v','joint_ZW','w','H_walk_norm']:
        print(" ",k,res[k])
