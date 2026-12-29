import random, math, time, sys
p=int(sys.argv[1]); seconds=float(sys.argv[2]); k=int(sys.argv[3]) if len(sys.argv)>3 else 0
V=[(x,y) for x in range(p) for y in range(p)]
alldirs=[d for d in V if d!=(0,0)]
ts=[0,1,2]
dirs = alldirs if k==0 or k>=len(alldirs) else random.sample(alldirs,k)
fixed_all = (k==0 or k>=len(alldirs))

def sizes(state):
    ss=[]
    for t in ts:
        S=set()
        for a,d in zip(state,dirs):
            S.add(((a[0]+t*d[0])%p,(a[1]+t*d[1])%p))
        ss.append(len(S))
    return ss

def cost(state):
    ss=sizes(state)
    return max(ss)*1000+sum(ss)

best_state=None; best_m=99; best_ss=None
t0=time.time()
while time.time()-t0<seconds:
    state=[random.choice(V) for _ in dirs]
    cur=cost(state); T=3.0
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
        T=max(0.01,T*0.9997)
        ss=sizes(state); m=max(ss)
        if m<best_m or (m==best_m and sum(ss)<sum(best_ss)):
            best_m=m; best_ss=ss[:]; best_state=state[:]
    print("restart best",best_m,best_ss)
print("FINAL p",p,"k",len(dirs),"bestmax",best_m,"sizes",best_ss)
if fixed_all:
    # report h
    print("h=log(G)/log(max)=", math.log(len(dirs))/math.log(best_m))
# save
with open(f"anneal_p{p}_k{len(dirs)}.txt","w") as f:
    f.write(str((best_ss,best_state,dirs)))
