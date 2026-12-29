import random, itertools, math

def proj_sets(G):
    # G list of (a0,a1,d0,d1) over F_p^2? generalized later
    return

def search_f3_2():
    p=3
    V=[(x,y) for x in range(p) for y in range(p)]
    dirs=[d for d in V if d!=(0,0)]
    # state: base choice per direction or None (excluded)
    # random hill climb to maximize ratio |G|^2/(|P0||P1||P2|)
    def score(state):
        G=[(state[i],dirs[i]) for i in range(len(dirs)) if state[i] is not None]
        if not G: return 0,0,0,0
        sets=[]
        for t in [0,1,2]:
            S=set()
            for a,d in G:
                S.add(((a[0]+t*d[0])%p,(a[1]+t*d[1])%p))
            sets.append(len(S))
        return len(G)**2/(sets[0]*sets[1]*sets[2]), len(G), sets[0], sets[1], sets[2]
    best=(0,None)
    for restart in range(200):
        state=[random.choice(V) for _ in dirs]
        cur=score(state)
        for it in range(2000):
            i=random.randrange(len(dirs))
            old=state[i]
            # try another base or None
            choices=V+[None]
            new=random.choice(choices)
            state[i]=new
            sc=score(state)
            if sc[0]>=cur[0]:
                cur=sc
            else:
                state[i]=old
        if cur[0]>best[0]:
            best=(cur[0],(state[:],cur))
    print("F3^2 best ratio",best[0],best[1][1] if best[1] else None)

def search_f5_2():
    p=5
    V=[(x,y) for x in range(p) for y in range(p)]
    dirs=[d for d in V if d!=(0,0)]
    def score(state):
        G=[(state[i],dirs[i]) for i in range(len(dirs)) if state[i] is not None]
        if not G: return (0,0,0,0,0)
        sets=[]
        for t in [0,1,2]:
            S=set()
            for a,d in G:
                S.add(((a[0]+t*d[0])%p,(a[1]+t*d[1])%p))
            sets.append(len(S))
        return (len(G)**2/(sets[0]*sets[1]*sets[2]), len(G), sets[0], sets[1], sets[2])
    best=(0,None)
    for restart in range(100):
        state=[random.choice(V) for _ in dirs]
        cur=score(state)
        for it in range(5000):
            i=random.randrange(len(dirs))
            old=state[i]
            new=random.choice(V+[None])
            state[i]=new
            sc=score(state)
            if sc[0]>=cur[0]:
                cur=sc
            else:
                state[i]=old
        if cur[0]>best[0]:
            best=(cur[0],(state[:],cur))
    print("F5^2 best ratio",best[0],best[1][1] if best[1] else None)

search_f3_2()
search_f5_2()
