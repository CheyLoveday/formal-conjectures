import random, math, time, json

def pairs_by_diff(X,Y,Z):
    Zs=set(Z); out={}
    for x in X:
        for y in Y:
            if 2*y-x in Zs:
                d=y-x
                if d not in out:
                    out[d]=(x,y,2*y-x)
    return out

def score(X,Y,Z):
    return len(pairs_by_diff(X,Y,Z))

def anneal(M,R,seconds,seed):
    random.seed(seed)
    best=(0,None)
    t0=time.time()
    while time.time()-t0<seconds:
        X=set(random.sample(range(R+1), M))
        Y=set(random.sample(range(R+1), M))
        Z=set(random.sample(range(R+1), M))
        cur=score(X,Y,Z); T=1.5
        for it in range(5000):
            if time.time()-t0>seconds: break
            which=random.randrange(3)
            S=[X,Y,Z][which]
            old=random.choice(tuple(S)); new=random.randrange(R+1)
            if new in S: continue
            S.remove(old); S.add(new)
            val=score(X,Y,Z)
            if val>=cur or random.random()<math.exp((val-cur)/T):
                cur=val
            else:
                S.remove(new); S.add(old)
            T=max(0.05,T*0.9995)
            if cur>best[0]:
                best=(cur,(set(X),set(Y),set(Z)))
    return best

for M,R,sec,seed in [(10,100,25,1),(12,144,25,2),(15,225,25,3)]:
    b=anneal(M,R,sec,seed)
    N,(X,Y,Z)=b
    D=pairs_by_diff(X,Y,Z)
    print(f"M={M} N={N} h={math.log(N)/math.log(M):.6f} X={sorted(X)} Y={sorted(Y)} Z={sorted(Z)}")
    # save best
    with open(f"int_candidate_M{M}.json","w") as f:
        json.dump({"M":M,"R":R,"X":sorted(X),"Y":sorted(Y),"Z":sorted(Z),"pairs":{str(d):list(v) for d,v in D.items()}},f,indent=2)
