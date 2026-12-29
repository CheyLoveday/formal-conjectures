import random, math, time, json, sys
sys.path.append('.')
from int_search_save import pairs_by_diff

def anneal(M,R,seconds,seed):
    random.seed(seed)
    best=(0,None)
    t0=time.time()
    while time.time()-t0<seconds:
        X=set(random.sample(range(R+1), M)); Y=set(random.sample(range(R+1), M)); Z=set(random.sample(range(R+1), M))
        def sc(): return len(pairs_by_diff(X,Y,Z))
        cur=sc(); T=1.2
        for it in range(4000):
            if time.time()-t0>seconds: break
            which=random.randrange(3); S=[X,Y,Z][which]
            old=random.choice(tuple(S)); new=random.randrange(R+1)
            if new in S: continue
            S.remove(old); S.add(new); val=sc()
            if val>=cur or random.random()<math.exp((val-cur)/T): cur=val
            else: S.remove(new); S.add(old)
            T=max(0.05,T*0.9994)
            if cur>best[0]: best=(cur,(set(X),set(Y),set(Z)))
    return best
for M in [8,9]:
    b=anneal(M,M*M,20,seed=10+M)
    N,(X,Y,Z)=b
    print(f"M={M} N={N} h={math.log(N)/math.log(M):.6f} X={sorted(X)} Y={sorted(Y)} Z={sorted(Z)}")
    with open(f"int_candidate_M{M}.json","w") as f:
        json.dump({"M":M,"X":sorted(X),"Y":sorted(Y),"Z":sorted(Z),"pairs":{str(d):list(v) for d,v in pairs_by_diff(X,Y,Z).items()}},f,indent=2)
