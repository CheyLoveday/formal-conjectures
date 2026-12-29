import ast, math, sys
from collections import Counter, defaultdict
p=5
fn=sys.argv[1]; M=float(sys.argv[2])
state,dirs=ast.literal_eval(open(fn).read())
G=list(zip(state,dirs)); ng=len(G)
h=math.log(ng)/math.log(M)
def proj(t,a,d): return ((a[0]+t*d[0])%p,(a[1]+t*d[1])%p)
for t in range(p):
    c=Counter(proj(t,a,d) for a,d in G)
    print("t",t,"size",len(c),"fiberdist",dict(sorted(Counter(c.values()).items())))
def entropy(vals):
    cnt=Counter(vals); N=len(vals)
    return -sum(c/N*math.log(c/N) for c in cnt.values())
def chain(s,u,v,r,c):
    lam=(c*(r-s)*pow((r-u)%p,-1,p))%p
    bys=defaultdict(list); byv=defaultdict(list)
    for i,(a,d) in enumerate(G):
        bys[proj(s,a,d)].append(i); byv[proj(v,a,d)].append(i)
    walks=[]
    for bi,(a,d) in enumerate(G):
        for ai in bys[proj(s,a,d)]:
            for ci in byv[proj(v,a,d)]:
                walks.append((ai,bi,ci))
    def add(x,y): return ((x[0]+y[0])%p,(x[1]+y[1])%p)
    def sm(t,x): return ((t*x[0])%p,(t*x[1])%p)
    U=[];V=[];X=[];D=[];Z=[];Y=[];W=[]
    for ai,bi,ci in walks:
        aA,dA=G[ai]; aB,dB=G[bi]; aC,dC=G[ci]
        Ui=proj(s,aB,dB); Vi=proj(v,aB,dB); Xi=proj(u,aA,dA); Di=dC; Zi=proj(r,aA,dA)
        U.append(Ui);V.append(Vi);X.append(Xi);D.append(Di);Z.append(Zi)
        Y.append(add(Xi,sm(c,Di))); W.append(add(Ui,sm(lam,Di)))
    N=len(walks); den=math.log(M)
    def Hp(vals): return entropy(vals)/den
    out={}
    out['N']=N
    out['q']=Hp(list(zip(X,V)))
    out['y']=Hp(Y)
    out['x_s']=Hp(U); out['x_u']=Hp(X); out['x_v']=Hp(V)
    out['zw']=Hp(list(zip(Z,W)))
    out['w']=(math.log(N)-entropy(list(zip(Z,Y))))/den
    out['walk']=math.log(N)/den
    out['h']=h
    out['cap']=h+(2*h-2)/h
    out['lam']=lam
    return out
best=[]
for s in range(p):
  for u in range(p):
    if u==s: continue
    for v in range(p):
      if v==s: continue
      for r in range(p):
        if r==s or r==u: continue
        for c in [1,2,3,4]:
          m=chain(s,u,v,r,c)
          # score target q=2,y=h,x~1; also z/w? prioritize q,y,x
          score=abs(m['q']-2)+abs(m['y']-h)+abs(m['x_s']-1)+abs(m['x_u']-1)+abs(m['x_v']-1)
          best.append((score,s,u,v,r,c,m))
best.sort(key=lambda x:x[0])
for sc,s,u,v,r,c,m in best[:8]:
    print("score %.4f"%sc,"suvr c",s,u,v,r,c,{k:round(m[k],4) for k in ['q','y','x_s','x_u','x_v','zw','w','walk','h','cap']})
