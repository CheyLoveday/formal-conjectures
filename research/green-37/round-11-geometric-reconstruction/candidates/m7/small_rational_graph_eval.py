import json, math, sys
from fractions import Fraction
from collections import Counter, defaultdict

fn=sys.argv[1] if len(sys.argv)>1 else 'int_candidate_M10.json'
data=json.load(open(fn))
M=data['M']; pairs=data['pairs']
# build G: one line per distinct d, line (a=x,d=d)
G=[]
for ds,(x,y,z) in pairs.items():
    d=Fraction(ds); a=Fraction(x)
    G.append((a,d,(x,y,z)))
print("file",fn,"lines",len(G),"claimed M",M)
def proj(t,a,d): return a+t*d
for t in [0,1,2,3,-1,Fraction(1,2)]:
    S={proj(t,a,d) for a,d,_ in G}
    print(" |P_t| t=",t,len(S))
# directions distinct
assert len({d for a,d,_ in G})==len(G)
# maxproj over 0,1,2
sizes=[len({proj(t,a,d) for a,d,_ in G}) for t in [0,1,2]]
Mact=max(sizes); Mfinite=Fraction(sizes[0]) # use exact? logM base Mact
print("sizes 0,1,2",sizes,"Mact",Mact,"log ratio |G|^? h=",math.log(len(G))/math.log(Mact))
# exact chain evaluation
def entropy(vals):
    cnt=Counter(vals); N=len(vals)
    return -sum((c/N)*math.log(c/N) for c in cnt.values())
results=[]
for s in [0,1,2]:
  for v in [0,1,2]:
    if v==s: continue
    for u in [0,1,2]:
      if u==s: continue
      for r in [0,1,2]:
        if r==s or r==u: continue
        for c in [Fraction(1),Fraction(-1),Fraction(2),Fraction(-2),Fraction(1,2)]:
          # fibers
          by_s=defaultdict(list); by_v=defaultdict(list)
          for i,(a,d,_) in enumerate(G):
              by_s[proj(s,a,d)].append(i); by_v[proj(v,a,d)].append(i)
          walks=[]
          for bi,(a,d,_) in enumerate(G):
              for ai in by_s[proj(s,a,d)]:
                  for ci in by_v[proj(v,a,d)]:
                      walks.append((ai,bi,ci))
          Nw=len(walks)
          # variables
          U=[];V=[];X=[];D=[];Z=[];Y=[];W=[]
          lam=c*(r-s)/(r-u)
          for ai,bi,ci in walks:
              aA,dA,_=G[ai]; aB,dB,_=G[bi]; aC,dC,_=G[ci]
              Ui=proj(s,aB,dB); Vi=proj(v,aB,dB); Xi=proj(u,aA,dA); Di=dC; Zi=proj(r,aA,dA)
              U.append(Ui);V.append(Vi);X.append(Xi);D.append(Di);Z.append(Zi)
              Y.append(Xi+c*Di); W.append(Ui+lam*Di)
          logM=math.log(Mact)
          def H(vals): return entropy(vals)/logM
          h=math.log(len(G))/logM
          q=H(list(zip(X,V))); y=H(Y); xs=H(U); xu=H(X); xv=H(V); zw=H(list(zip(Z,W)))
          # walk entropy? B uniform, each walk probability 1/Nw? B uniform and fibers uniform -> yes all walks uniform? probability 1/|G| *1/deg_s(B)*1/deg_v(B); not uniform across walks; compute Hwalk weighted by walk weights!
          # probability B=1/len G, A cond 1/ds, C cond1/dv
          probs=[]
          for ai,bi,ci in walks:
              aB,dB,_=G[bi]
              probs.append(Fraction(1,len(G)*len(by_s[proj(s,dB)] if False else by_s[proj(s,aB,dB)])) ) # nope
          # recompute weights correctly
          probs=[]
          for ai,bi,ci in walks:
              aB,dB,_=G[bi]
              w=Fraction(1,len(G)*len(by_s[proj(s,aB,dB)])*len(by_v[proj(v,aB,dB)]))
              probs.append(w)
          assert sum(probs)==1
          Hwalk=-sum(float(p)*math.log(float(p)) for p in probs)
          wrev=(Hwalk-entropy(list(zip(Z,Y))))/logM
          score=abs(q-2)+abs(y-h)+abs(xs-1)+abs(xu-1)+abs(xv-1)
          results.append((score,s,u,v,r,c,q,y,xs,xu,xv,zw,wrev,h,Hwalk/logM,Nw,len(Z)))
results.sort(key=lambda x:x[0])
print("top options (score s u v r c q y xs xu xv zw wrev h Hwalk/logM Nwalk nZ):")
for row in results[:10]:
    print(tuple(round(x,4) if isinstance(x,float) else x for x in row))
