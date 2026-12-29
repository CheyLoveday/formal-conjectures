import random, itertools
random.seed(7)
def check(D, lambdas, slopes, trials=500):
    # grid values 0..L-1 with L=3 for D<=4
    L=3
    pts=list(itertools.product(range(L), repeat=D))
    # P_t maps coordinatewise scalar (lam_i+t)*v_i (projectively: zero if factor 0 else coordinate injective)
    def proj(t, v):
        return tuple(0 if lambdas[i]+t==0 else (lambdas[i]+t)*v[i] for i in range(D))
    max_ratio=0
    for trial in range(trials):
        k=random.randint(1,len(pts))
        S=random.sample(pts,k)
        imgs=[]
        for t in slopes:
            imgs.append(len({proj(t,v) for v in S}))
        prod=1
        for x in imgs: prod*=x
        assert k*k <= prod, (D,lambdas,slopes,k,imgs,prod)
        max_ratio=max(max_ratio,k*k/prod)
    # full box equality or inequality
    S=pts; k=len(S); imgs=[len({proj(t,v) for v in S}) for t in slopes]
    fprod=imgs[0]*imgs[1]*imgs[2]
    print(f"D={D} lambdas={lambdas} slopes={slopes} random_trials={trials} max_|S|^2/prod={max_ratio:.6f} full_box |S|={k} imgs={imgs} ratio={k*k/fprod:.12f}")
    assert k*k <= fprod

check(3, (0,-1,-2), (0,2,1))
check(4, (0,-1,-2,-5), (0,2,1))
check(4, (0,-1,-2,-5), (0,2,-5))
check(3, (0,-1,-2), (0,1,2))
print("SHEARER SUBSET CHECKS PASS")
