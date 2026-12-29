import random, math, time, json, sys

def count_diff(X,Y,Z):
    Zs=set(Z); D=set()
    for x in X:
        for y in Y:
            if 2*y-x in Zs:
                
                if y!=x: D.add(y-x)
    return len(D)

def anneal(M,R,seconds,seed):
    random.seed(seed)
    best=(0,None)
    t0=time.time()
    while time.time()-t0<seconds:
        X=set(random.sample(range(R+1), M)); Y=set(random.sample(range(R+1), M)); Z=set(random.sample(range(R+1), M))
        cur=count_diff(X,Y,Z); T=1.5
        for it in range(8000):
            if time.time()-t0>seconds: break
            which=random.randrange(3); S=[X,Y,Z][which]
            old=random.choice(tuple(S)); new=random.randrange(R+1)
            if new in S: continue
            S.remove(old); S.add(new); val=count_diff(X,Y,Z)
            if val>=cur or random.random()<math.exp((val-cur)/T): cur=val
            else: S.remove(new); S.add(old)
            T=max(0.05,T*0.9995)
            if cur>best[0]: best=(cur,(set(X),set(Y),set(Z)))
    return best
if __name__=='__main__':
    M=int(sys.argv[1]); R=int(sys.argv[2]); sec=float(sys.argv[3]); seed=int(sys.argv[4])
    b=anneal(M,R,sec,seed)
    N,(X,Y,Z)=b
    print(f"M={M} R={R} N={N} h={math.log(N)/math.log(M):.6f}")
    print("X",sorted(X)); print("Y",sorted(Y)); print("Z",sorted(Z))
    json.dump({"M":M,"X":sorted(X),"Y":sorted(Y),"Z":sorted(Z)},open(f"int_best_M{M}_{R}_{seed}.json","w"))
