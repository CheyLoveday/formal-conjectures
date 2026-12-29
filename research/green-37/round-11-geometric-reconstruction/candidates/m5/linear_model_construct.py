#!/usr/bin/env python3
"""Try to construct a scalar-linear F_p-vector model satisfying the Sat(h)
rank profile with literal scalar slopes and the boundary violation rank(Z,W)=15."""
import random, sys
p=101

def inv(a): return pow(a%p,p-2,p)
def rank_mod(rows):
    piv={}
    for r in rows:
        row=[x%p for x in r]
        for c,v in piv.items():
            if row[c]:
                f=row[c]
                # pivot vector normalized with 1 at c
                row=[(row[i]-f*v[i])%p for i in range(len(row))]
        nz=next((i for i,x in enumerate(row) if x),None)
        if nz is not None:
            f=inv(row[nz])
            row=[(x*f)%p for x in row]
            piv[nz]=row
    return len(piv)

def solve_linear(eqs, nvars):
    # eqs list of (coeffs list length nvars, rhs)
    rows=[[x%p for x in c]+[r%p] for c,r in eqs]
    piv=[]; where=[-1]*nvars
    r=0
    for col in range(nvars):
        sel=None
        for i in range(r,len(rows)):
            if rows[i][col]%p:
                sel=i; break
        if sel is None: continue
        rows[r],rows[sel]=rows[sel],rows[r]
        invp=inv(rows[r][col])
        rows[r]=[(x*invp)%p for x in rows[r]]
        for i in range(len(rows)):
            if i!=r and rows[i][col]%p:
                f=rows[i][col]
                rows[i]=[(rows[i][j]-f*rows[r][j])%p for j in range(nvars+1)]
        where[col]=r
        r+=1
        if r==len(rows): break
    # consistency
    for i in range(r,len(rows)):
        if all(x%p==0 for x in rows[i][:nvars]) and rows[i][-1]%p:
            return None
    # particular solution free=0, plus nullspace basis
    sol=[0]*nvars; free=[]
    for col in range(nvars):
        if where[col]==-1: free.append(col)
        else: sol[col]=rows[where[col]][-1]%p
    null=[]
    for f in free:
        v=[0]*nvars; v[f]=1
        for col in range(nvars):
            if where[col]!=-1:
                v[col]=(-rows[where[col]][f])%p
        null.append(v)
    return sol,null

def rand_vec(n): return [random.randrange(p) for _ in range(n)]
def matmul(A,B):
    n=len(A); m=len(B[0]); k=len(B)
    return [[sum(A[i][t]*B[t][j] for t in range(k))%p for j in range(m)] for i in range(n)]

def transpose(A): return [list(row) for row in zip(*A)]
def vecmat(v,A): return [sum(v[i]*A[i][j] for i in range(len(v)))%p for j in range(len(A[0]))]

random.seed(12345)
found=None
for attempt in range(200):
    # P = first 6 standard basis of F^18
    P=[[1 if j==i else 0 for j in range(18)] for i in range(6)]
    # Q random 6x18 with rank mod P =4 (last 12 coords rank4) and rank Q=6
    while True:
        Q=[rand_vec(18) for _ in range(6)]
        tail=[row[6:] for row in Q]
        if rank_mod(Q)==6 and rank_mod(tail)==4:
            break
    A0=[rand_vec(6) for _ in range(4)]
    if rank_mod(A0)!=4: continue
    U=P + matmul(A0,P)   # 10x18
    X=Q + matmul(A0,Q)
    if rank_mod(U)!=6 or rank_mod(X)!=6 or rank_mod(U+X)!=10: continue
    # Z_theta = (1-theta)U+theta X rank check at theta=2
    theta=2
    Z=[ [((1-theta)*U[i][j]+theta*X[i][j])%p for j in range(18)] for i in range(10)]
    if rank_mod(Z)!=6: continue
    # choose y_lambda for lambda 1,2,3 random 10-vectors
    lams=[1,2,3]
    ys=[rand_vec(10) for _ in lams]
    # unknowns: 10x18 D rows flattened row-major: idx i*18+j
    nvars=180
    eqs=[]
    # y^T D = -(1/lam) y^T U
    for lam,y in zip(lams,ys):
        yU=vecmat(y,U)
        rhs=[(-inv(lam)*x)%p for x in yU]
        for j in range(18):
            coeff=[0]*nvars
            for i in range(10): coeff[i*18+j]=y[i]
            eqs.append((coeff,rhs[j]))
    # enforce D9,D10 in P (rows index 8,9): coords 6..17 =0
    for i in (8,9):
        for j in range(6,18):
            coeff=[0]*nvars; coeff[i*18+j]=1
            eqs.append((coeff,0))
    out=solve_linear(eqs,nvars)
    if out is None: continue
    sol,null=solve_linear(eqs,nvars)
    # random linear combination of nullspace
    coeff=[random.randrange(p) for _ in null]
    vec=sol[:]
    for c,v in zip(coeff,null):
        vec=[(vec[k]+c*v[k])%p for k in range(nvars)]
    D=[vec[i*18:(i+1)*18] for i in range(10)]
    if rank_mod(D)!=10: continue
    # check ranks
    UD=U+D; XD=X+D; UX=U+X
    rUD=rank_mod(UD); rX=rank_mod(X); rD=rank_mod(D)
    if rUD!=14: continue
    if rank_mod(X+D)!=16: continue
    if rank_mod(U+X+D)!=18: continue
    # Y=X+D rank 10 (c=1), X+2D, X+3D rank10
    if any(rank_mod(X+[[c*d%p for d in row] for row in D])!=10 for c in (1,2,3)): continue
    # W lambda ranks <=9 and =9
    Wranks=[rank_mod(U+[[l*d%p for d in row] for row in D]) for l in lams]
    if Wranks!=[9,9,9]: continue
    W2=U+[[2*d%p for d in row] for row in D]
    ZW=Z+W2
    rZW=rank_mod(ZW)
    rUZW=rank_mod(U+Z+W2)
    if rZW!=15 or rUZW!=18: continue
    print("SUCCESS attempt",attempt,"ranks",dict(W=Wranks,ZW=rZW,UZW=rUZW,Y1=rank_mod(X+D)))
    found=(U,X,D,P,Q,A0,ys)
    break
if found is None:
    print("no construction found")
else:
    print("saving matrices...")
    import json
    obj={k:v for k,v in zip(["U","X","D","P","Q","A0","ys"],found)}
    open("linear_model.json","w").write(json.dumps(obj))
