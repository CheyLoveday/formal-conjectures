import random, math, time, sys
p=int(sys.argv[1]); seconds=float(sys.argv[2]); target_M=int(sys.argv[3]); k=int(sys.argv[4]) if len(sys.argv)>4 else 0
V=[(x,y) for x in range(p) for y in range(p)]
alldirs=[d for d in V if d!=(0,0)]
dirs=alldirs if k==0 else random.sample(alldirs,k)
ts=[0,1,2]
def counts(state):
    cs=[]
    for t in ts:
        c={}
        for a,d in zip(state,dirs):
            pt=((a[0]+t*d[0])%p,(a[1]+t*d[1])%p)
            c[pt]=c.get(pt,0)+1
        cs.append(c)
    return cs
def cost(state):
    cs=counts(state)
    tot=0
    for c in cs:
        # want target_M values all equal len/k; penalize deviations
        ideal=len(dirs)/target_M
        tot += (len(c)-target_M)**2*100
        tot += sum((v-ideal)**2 for v in c.values())
        # penalty for missing target_M
    return tot
best=None; best_cost=1e9
t0=time.time()
while time.time()-t0<seconds:
    state=[random.choice(V) for _ in dirs]
    cur=cost(state); T=5.0
    for it in range(20000):
        if time.time()-t0>=seconds: break
        i=random.randrange(len(dirs)); old=state[i]; d=dirs[i]
        r=random.random()
        if r<0.6:
            j=random.randrange(len(dirs))
            t=random.choice(ts)
            aj,dj=state[j],dirs[j]
            target=((aj[0]+t*dj[0])%p,(aj[1]+t*dj[1])%p)
            new=((target[0]-t*d[0])%p,(target[1]-t*d[1])%p)
        else:
            new=random.choice(V)
        state[i]=new
        nc=cost(state)
        if nc<=cur or random.random()<math.exp((cur-nc)/T):
            cur=nc
        else:
            state[i]=old
        T=max(0.05,T*0.9998)
        if cur<best_cost:
            best_cost=cur; best=state[:]
            cs=counts(best)
            print("best cost",best_cost,"sizes",[len(c) for c in cs],"fiber ranges",[ (min(c.values()),max(c.values())) for c in cs])
            if best_cost==0:
                print("FOUND UNIFORM"); break
    if best_cost==0: break
print("FINAL",best_cost,[len(c) for c in counts(best)] if best else None)
if best:
    with open(f"uniform_p{p}_M{target_M}_k{len(dirs)}.txt","w") as f:
        f.write(str((best,dirs)))
