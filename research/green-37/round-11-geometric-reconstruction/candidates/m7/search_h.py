import random, math, time

def search(p, slope_set=(0,1,2), seconds=30):
    V=[(x,y) for x in range(p) for y in range(p)]
    dirs=[d for d in V if d!=(0,0)]
    ts=slope_set
    def sizes_of(state,G):
        sizes=[]
        for t in ts:
            S=set()
            for a,d in G:
                S.add(((a[0]+t*d[0])%p,(a[1]+t*d[1])%p))
            sizes.append(len(S))
        return sizes
    def score(state):
        G=[(state[i],dirs[i]) for i in range(len(dirs)) if state[i] is not None]
        if not G: return (-1,0,0,0,0)
        sizes=sizes_of(state,G)
        M=max(sizes)
        h=math.log(len(G))/math.log(M) if M>1 and len(G)>1 else 0
        # tie break by len(G)
        return (h, len(G), *sizes)
    best=(-1,None)
    t0=time.time()
    restarts=0
    while time.time()-t0<seconds:
        restarts+=1
        state=[random.choice(V) for _ in dirs]
        cur=score(state)
        for it in range(3000):
            i=random.randrange(len(dirs))
            old=state[i]
            d=dirs[i]
            r=random.random()
            if r<0.02:
                new=None
            elif r<0.6:
                # collide with existing projection at random slope
                G=[(state[j],dirs[j]) for j in range(len(dirs)) if state[j] is not None]
                if G:
                    t=random.choice(ts)
                    aj,dj=random.choice(G)
                    target=((aj[0]+t*dj[0])%p,(aj[1]+t*dj[1])%p)
                    new=((target[0]-t*d[0])%p,(target[1]-t*d[1])%p)
                else:
                    new=random.choice(V)
            else:
                new=random.choice(V)
            state[i]=new
            sc=score(state)
            if sc>=cur or random.random()<0.002:
                cur=sc
            else:
                state[i]=old
        if cur>best[0] if isinstance(best[0],tuple) else cur[0]>best[0]:
            best=(cur[0],(cur,state[:]))
    print(f"p={p} restarts={restarts} best h={best[0]:.6f} score={best[1][0] if best[1] else None}")
    if best[1]:
        cur,state=best[1]
        G=[(state[i],dirs[i]) for i in range(len(dirs)) if state[i] is not None]
        print("  |G|,sizes=",cur[1:])
        return state,dirs,cur
    return None

search(5,seconds=20)
#search(7,seconds=30)
