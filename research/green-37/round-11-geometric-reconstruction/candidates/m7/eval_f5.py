import ast, math, itertools
from collections import Counter, defaultdict
p=5
ss,state,dirs=ast.literal_eval(open('anneal_p5_k24.txt').read())
print("sizes",ss,"len",len(dirs))
# G lines (a=state_i, d=dirs_i)
G=list(zip(state,dirs))
def proj(t,a,d): return ((a[0]+t*d[0])%p,(a[1]+t*d[1])%p)
for t in range(p):
    S={proj(t,a,d) for a,d in G}
    print("P_t size",t,len(S))
# map line index
idx={g:i for i,g in enumerate(G)}
# direction unique
assert len(set(dirs))==len(G)
# chain for each ordered (s,u,v) distinct? Sat requires s!=v, u!=s; u may=v. Evaluate all s in 0..4, u,v.
def entropy(vals):
    cnt=Counter(vals); N=len(vals)
    return -sum(c/N*math.log(c/N) for c in cnt.values()), len(cnt)

def chain_metrics(s,u,v,r,c=1):
    # λ_r=c(r-s)/(r-u) mod p
    from fractions import Fraction
    # in F_p
    lam=(c*(r-s)*pow((r-u)%p,-1,p))%p
    # fibers of P_s and P_v over B values
    bys=defaultdict(list); byv=defaultdict(list)
    for i,(a,d) in enumerate(G):
        bys[proj(s,a,d)].append(i)
        byv[proj(v,a,d)].append(i)
    walks=[]
    for bi,(a,d) in enumerate(G):
        fb=bys[proj(s,a,d)]; fc=byv[proj(v,a,d)]
        for ai in fb:
            for ci in fc:
                walks.append((ai,bi,ci))
    # variables line projections:
    # A line index ai; U=proj(s,A)=proj(s,B); V=proj(v,B); X=proj(u,A); D=d(C)=dirs[ci]; Z=proj(r,A)
    # Y=X+cD mod p; W=U+lam D
    def add(u,w): return ((u[0]+w[0])%p,(u[1]+w[1])%p)
    def sm(t,u): return ((t*u[0])%p,(t*u[1])%p)
    U=[];V=[];X=[];D=[];Z=[];Y=[];W=[]
    for ai,bi,ci in walks:
        aA,dA=G[ai]; aB,dB=G[bi]; aC,dC=G[ci]
        Ui=proj(s,aB,dB); Vi=proj(v,aB,dB); Xi=proj(u,aA,dA); Di=dC; Zi=proj(r,aA,dA)
        U.append(Ui);V.append(Vi);X.append(Xi);D.append(Di);Z.append(Zi)
        Y.append(add(Xi,sm(c,Di))); W.append(add(Ui,sm(lam,Di)))
    N=len(walks)
    def Hp(vals): 
        h,_=entropy(vals); return h/math.log(p)
    def Hpair(x,y): return Hp(list(zip(x,y)))
    Hwalk=math.log(N)
    HXV=Hpair(X,V); HZW=Hpair(Z,W); HZY=Hpair(Z,Y)
    # entropy of targeted variables
    res={}
    res['N']=N
    res['qx']=HXV/3.0 # log M = log p^? asymptotic p^? Here M=7 per copy? For product, logM per copy log7, not log p^3!
    # Wait normalization by log M where M = projection size 7? In source M is ideal scale not |P_s| necessarily. For product graph, M=7 per copy if x_s=1; use log7 denominator.
    den=math.log(7)
    res['q']=HXV/den
    res['y']=Hp(Y)/den
    res['x_s']=Hp(U)/den; res['x_u']=Hp(X)/den; res['x_v']=Hp(V)/den
    res['zw']=HZW/den
    res['w']=((Hwalk - HZW*math.log(p))/den)
    res['Hwalk_norm']=Hwalk/den
    res['lam']=lam
    # recoveries (some may fail depending on graph? Structural linear interpolation still holds)
    # check (W,Y)->Z identity alpha,beta
    ok=True
    alpha=((u-s)*pow((r-s)%p,-1,p))%p
    beta=((r-u)*pow((r-s)%p,-1,p))%p
    for i in range(N):
        if Y[i]!=add(sm(alpha,Z[i]), sm(beta,W[i])): ok=False
    res['interp']=ok and alpha!=0 and beta!=0
    # direction uniqueness recovery (D,O)->walk? not necessarily for arbitrary G? Check maybe
    return res

best=[]
for s in range(p):
  for u in range(p):
    if u==s: continue
    for v in range(p):
      if v==s: continue
      # r can be any !=s,u; pick r=v if v!=u else another
      rs=[x for x in range(p) if x!=s and x!=u]
      for r in rs:
        for c in [1,2,3,4]:
          m=chain_metrics(s,u,v,r,c)
          # score closeness q~2,y~h where h=log24/log7=1.633
          h=math.log(24)/math.log(7)
          score=abs(m['q']-2)+abs(m['y']-h)
          best.append((score,s,u,v,r,c,m))
best.sort(key=lambda x:x[0])
for item in best[:5]:
    sc,s,u,v,r,c,m=item
    print("score",sc,"s,u,v,r,c",s,u,v,r,c, {k:round(m[k],4) for k in ['q','y','x_s','x_u','x_v','zw','w','Hwalk_norm','interp']})
