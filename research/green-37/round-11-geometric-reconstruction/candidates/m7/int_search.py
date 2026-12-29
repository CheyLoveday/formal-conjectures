import random, math, time

def max_matching_size(X,Y,Z):
    # pairs (x,y) with x in X,y in Y,z=2y-x in Z; need distinct differences d=y-x
    # Build graph edges by d; since d unique, just count differences d for which exists pair.
    D=set()
    Zs=Z
    for x in X:
        for y in Y:
            if 2*y-x in Zs:
                D.add(y-x)
    return len(D)

def anneal_integer(M, R, seconds=10):
    # sets of size M in [0,R]; try maximize |G|/M^1.5
    best=(0,None)
    t0=time.time()
    while time.time()-t0<seconds:
        X=set(random.sample(range(R+1), M))
        Y=set(random.sample(range(R+1), M))
        Z=set(random.sample(range(R+1), M))
        cur=max_matching_size(X,Y,Z)
        T=1.0
        for it in range(2000):
            if time.time()-t0>seconds: break
            which=random.choice([0,1,2])
            S=[X,Y,Z][which]
            old=random.choice(tuple(S))
            new=random.randrange(R+1)
            if new in S: continue
            S.remove(old); S.add(new)
            val=max_matching_size(X,Y,Z)
            if val>=cur or random.random()<math.exp((val-cur)/T):
                cur=val
            else:
                S.remove(new); S.add(old)
            T=max(0.05,T*0.999)
            if cur>best[0]:
                best=(cur,(set(X),set(Y),set(Z)))
        # end restart
    return best

for M in [5,7,10,15]:
    R=max(10, M*M)
    b=anneal_integer(M,R,seconds=8)
    print(f"M={M} R={R} bestN={b[0]} M^1.5={M**1.5:.2f} ratio={b[0]/M**1.5:.3f}")
    if b[1]:
        X,Y,Z=b[1]
        print("  X,Y,Z ranges",min(X),max(X),min(Y),max(Y),min(Z),max(Z))
