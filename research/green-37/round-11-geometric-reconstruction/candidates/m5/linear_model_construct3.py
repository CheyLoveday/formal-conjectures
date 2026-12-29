#!/usr/bin/env python3
import random, json, sys
p=101
def inv(a): return pow(a%p,p-2,p)
def rank_mod(rows):
    rows=[[x%p for x in r] for r in rows if any(x%p for x in r)]
    m=len(rows); n=len(rows[0]) if m else 0
    r=0
    for c in range(n):
        piv=None
        for i in range(r,m):
            if rows[i][c]:
                piv=i; break
        if piv is None: continue
        rows[r],rows[piv]=rows[piv],rows[r]
        iv=inv(rows[r][c])
        rows[r]=[(x*iv)%p for x in rows[r]]
        for i in range(m):
            if i!=r and rows[i][c]:
                f=rows[i][c]
                rows[i]=[(rows[i][j]-f*rows[r][j])%p for j in range(n)]
        r+=1
        if r==m: break
    return r
def rand_vec(n): return [random.randrange(p) for _ in range(n)]
def matmul(A,B):
    k=len(B); m=len(B[0])
    return [[sum(A[i][t]*B[t][j] for t in range(k))%p for j in range(m)] for i in range(len(A))]
def vecmat(v,A):
    return [sum(v[i]*A[i][j] for i in range(len(v)))%p for j in range(len(A[0]))]
def rref_solve_rect(M, t):
    # solve M(3x8) x = t (8-vector) over F_p; return particular and null basis
    A=[[x%p for x in row]+[t[i]%p] for i,row in enumerate(M)]
    m=len(A); n=len(M[0]); where=[-1]*n; r=0
    for c in range(n):
        piv=next((i for i in range(r,m) if A[i][c]),None)
        if piv is None: continue
        A[r],A[piv]=A[piv],A[r]
        iv=inv(A[r][c]); A[r]=[(x*iv)%p for x in A[r]]
        for i in range(m):
            if i!=r and A[i][c]:
                f=A[i][c]; A[i]=[(A[i][j]-f*A[r][j])%p for j in range(n+1)]
        where[c]=r; r+=1
    for i in range(r,m):
        if all(A[i][j]%p==0 for j in range(n)) and A[i][n]%p: return None,None
    sol=[0]*n
    for c in range(n):
        if where[c]!=-1: sol[c]=A[where[c]][n]
    null=[]
    for c in range(n):
        if where[c]==-1:
            v=[0]*n; v[c]=1
            for cc in range(n):
                if where[cc]!=-1: v[cc]=(-A[where[cc]][c])%p
            null.append(v)
    return sol,null

random.seed(int(sys.argv[1]) if len(sys.argv)>1 else 1)
found=None
from collections import Counter
counts=Counter()
for attempt in range(300):
    if attempt%20==0: print('attempt',attempt,flush=True)
    P=[[1 if j==i else 0 for j in range(18)] for i in range(6)]
    # Q: 4 rows with random tails independent + 2 rows in P
    while True:
        q4=[rand_vec(18) for _ in range(4)]
        if rank_mod([row[6:] for row in q4])==4: break
    q2=[rand_vec(6)+[0]*12 for _ in range(2)]
    Q=q4+q2
    if rank_mod(Q)!=6 or rank_mod([row[6:] for row in Q])!=4: continue
    A0=[rand_vec(6) for _ in range(4)]
    if rank_mod(A0)!=4: continue
    counts['A0']+=1
    U=P+matmul(A0,P); X=Q+matmul(A0,Q)
    if rank_mod(U)!=6 or rank_mod(X)!=6 or rank_mod(U+X)!=10: continue
    counts['UX']+=1
    theta=2
    Z=[[((1-theta)*U[i][j]+theta*X[i][j])%p for j in range(18)] for i in range(10)]
    if rank_mod(Z)!=6: continue
    counts['Ztheta']+=1
    lams=[1,2,3]
    ys=[rand_vec(10) for _ in lams]
    # D9,D10 random in P
    D={8:rand_vec(6)+[0]*12, 9:rand_vec(6)+[0]*12}
    # M 3x8 with y[0..7]
    M=[[ys[li][i] for i in range(8)] for li in range(3)]
    # check rank M=3 and solve each coordinate
    # Prepare per-coordinate t
    # rhs_l = -(1/lam) y U - y9 D9 - y10 D10
    rhs=[]
    for li,lam in enumerate(lams):
        y=ys[li]; yU=vecmat(y,U)
        v=[(-inv(lam)*yU[j] - y[8]*D[8][j] - y[9]*D[9][j])%p for j in range(18)]
        rhs.append(v)
    Drows={i:[] for i in range(8)}
    ok=True
    # get null basis of M (dimension 8-rank)
    sol0,null=solve_res = rref_solve_rect(M,[0,0,0])
    if sol0 is None: ok=False
    if not ok: continue
    # for each coordinate solve
    for j in range(18):
        t=[rhs[li][j] for li in range(3)]
        sol,null=rref_solve_rect(M,t)
        if sol is None: ok=False; break
        # random null combination
        v=sol[:]
        for nb in null:
            c=random.randrange(p)
            v=[(v[k]+c*nb[k])%p for k in range(8)]
        for i in range(8): Drows[i].append(v[i])
    if not ok: continue
    for i in range(8): D[i]=Drows[i]
    Dm=[D[i] for i in range(10)]
    if rank_mod(Dm)!=10:
        counts['rankD']+=1; continue
    if rank_mod(U+Dm)!=14:
        counts['UD']+=1; continue
    if rank_mod(X+Dm)!=16:
        counts['XD']+=1; continue
    if rank_mod(U+X+Dm)!=18:
        counts['UXD']+=1; continue
    if any(rank_mod(X+[[c*d%p for d in row] for row in Dm])!=10 for c in (1,2,3)):
        counts['Yc']+=1; continue
    Wranks=[rank_mod(U+[[l*d%p for d in row] for row in Dm]) for l in lams]
    if Wranks!=[9,9,9]:
        counts[('Wranks',tuple(Wranks))]+=1; continue
    W2=U+[[2*d%p for d in row] for row in Dm]
    rzw=rank_mod(Z+W2)
    if rzw!=15:
        counts[('ZW',rzw)]+=1; continue
    if rank_mod(U+Z+W2)!=18:
        counts['UZW']+=1; continue
    # extra: rank(U,W2)=14, rank(Z,U)=10
    if rank_mod(U+Z)!=10: continue
    print("SUCCESS attempt",attempt,"Wranks",Wranks,"ZW",rank_mod(Z+W2))
    found=dict(U=U,X=X,D=Dm,P=P,Q=Q,A0=A0,ys=ys)
    break
if found is None:
    print("no construction found", counts)
else:
    open("linear_model.json","w").write(json.dumps(found))
    print("saved linear_model.json")
