#!/usr/bin/env python3
"""
Exact finite control for the same-output collision / fiber-rigidity theorem
on genuine rational direction-unique graphs in 1D integer normalization.

Covers:
 (A) rational slopes/denominators: s=0, v=1, u=1/2, r=5/2, c=3/4
     eta=(r-u)/c=8/3, q_r=2, q_eta=3, p_eta=8, Q=lcm(2,3)=6
 (B) integer slopes/probability control: s=0, v=1, u=1, r=2, c=1
 (C) second rational slope family: s=0, v=2, u=1/3, r=7/3, c=4/5
     eta=5/2, q_r=3, q_eta=2, p_eta=5, Q=lcm(3,2)=6
 (D) exact collision-budget identity sum_t sum_x n_{t,x}(n_{t,x}-1)=N(N-1)
"""
import math
from fractions import Fraction as F
from collections import defaultdict

def make_graph_A():
    """14-line graph with exact output collisions at r=5/2, c=3/4."""
    base = [(0,20),(15,14),(0,25),(15,-6),(0,9)]
    extra = [(0,31),(0,42),(15,26),(15,37),(0,10),(0,5),(10,15),(25,0),(5,4)]
    seen=set(); out=[]
    for a,d in base+extra:
        if d in seen: continue
        seen.add(d); out.append((a,d))
    return out

def make_graph_C():
    """5-line graph with exact output collision at r=7/3, c=4/5."""
    base=[(0,20),(14,14),(0,40),(14,18),(0,25)]
    seen=set(); out=[]
    for a,d in base:
        if d in seen: continue
        seen.add(d); out.append((a,d))
    return out

def P(t,g):
    return g[0] + t*g[1]

def analyze(lines,s,v,u,r,c,verbose=True):
    N=len(lines)
    assert len(set(d for a,d in lines))==N, "directions not unique"
    fs=defaultdict(list); fv=defaultdict(list)
    for i,(a,d) in enumerate(lines):
        fs[P(s,(a,d))].append(i); fv[P(v,(a,d))].append(i)
    walks=[]
    for ib,B in enumerate(lines):
        for ia in fs[P(s,B)]:
            for ic in fv[P(v,B)]:
                walks.append((ia,ib,ic))
    eta=(r-u)/c
    p_r,q_r=r.numerator,r.denominator
    p_e,q_e=eta.numerator,eta.denominator
    Q=q_r*q_e//math.gcd(q_r,q_e)
    if verbose:
        print(f"graph N={N}, walks={len(walks)}, s={s}, v={v}, u={u}, r={r}, c={c}")
        print(f"  eta={eta}, q_r={q_r}, q_eta={q_e}, p_eta={p_e}, Q=lcm(q_r,q_eta)={Q}")
    outputs=defaultdict(list)
    for wi,(ia,ib,ic) in enumerate(walks):
        A,B,C=lines[ia],lines[ib],lines[ic]
        Z=P(r,A); X=P(u,A); D=C[1]; Y=X+c*D
        outputs[(Z,Y)].append(wi)
    ncoll=0; maxfiber=0; nontriv=0
    for key,ws in outputs.items():
        maxfiber=max(maxfiber,len(ws))
        if len(ws)<2: continue
        nontriv+=1
        Z,Y=key
        for wi in ws:
            ia,ib,ic=walks[wi]; A,B,C=lines[ia],lines[ib],lines[ic]
            assert P(r,A)==Z
            assert P(u,A)+c*C[1]==Y
            assert C[1]==eta*A[1]+(Y-Z)/c  # fiber affine law D = eta d_A + beta_o
        dirsA=[lines[walks[w][0]][1] for w in ws]
        dirsB=[lines[walks[w][1]][1] for w in ws]
        dirsC=[lines[walks[w][2]][1] for w in ws]
        assert len(set(dirsA))==len(ws)
        assert len(set(dirsB))==len(ws)
        assert len(set(dirsC))==len(ws)
        for x in dirsA:
            assert (x-dirsA[0])%Q==0, (x,dirsA[0],Q)
        for x in dirsC:
            assert (x-dirsC[0])%p_e==0, (x,dirsC[0],p_e)
        for x in range(len(ws)):
            for y in range(x+1,len(ws)):
                ncoll+=1
                ia,ib,ic=walks[ws[x]]; IA,IB,IC=walks[ws[y]]
                A,B,C=lines[ia],lines[ib],lines[ic]
                Ap,Bp,Cp=lines[IA],lines[IB],lines[IC]
                daA,ddA=A[0]-Ap[0],A[1]-Ap[1]
                daB,ddB=B[0]-Bp[0],B[1]-Bp[1]
                daC,ddC=C[0]-Cp[0],C[1]-Cp[1]
                assert ddA!=0
                # collision equations
                assert daA+r*ddA==0
                assert c*ddC-(r-u)*ddA==0
                assert ddC==eta*ddA
                # integer divisibility
                assert ddA%q_r==0
                assert ddA%q_e==0
                assert ddC%p_e==0
                # four linear relations
                U=P(s,A); Up=P(s,Ap); V=P(v,B); Vp=P(v,Bp)
                assert U-Up==(s-r)*ddA
                assert daB+s*ddB-(s-r)*ddA==0
                assert daC+v*ddC-(v-s)*ddB-(s-r)*ddA==0
                assert (v-s)*ddB==(V-Vp)-(s-r)*ddA
                # distinctness
                assert U!=Up and A!=Ap and B!=Bp and C!=Cp
                assert ddC!=0 and C[1]!=Cp[1]
    if verbose:
        print(f"  outputs={len(outputs)}, nontrivial fibers={nontriv}, max fiber={maxfiber}, colliding pairs={ncoll}")
        print("  ALL FIBER-RIGIDITY CHECKS PASSED")
    return dict(N=N,walks=len(walks),outputs=len(outputs),nontriv=nontriv,maxfiber=maxfiber,
                colliding_pairs=ncoll,Q=Q,q_r=q_r,q_eta=q_e,p_eta=p_e,eta=str(eta))

def budget_check(lines,verbose=True):
    """Exact collision-budget identity on a 1D integer graph with unique directions."""
    N=len(lines)
    assert len(set(d for a,d in lines))==N
    # group unordered pairs by unique collision slope t=-(a_i-a_j)/(d_i-d_j)
    by_t=defaultdict(int)
    for i in range(N):
        ai,di=lines[i]
        for j in range(i+1,N):
            aj,dj=lines[j]
            t=F(aj-ai,di-dj)
            by_t[t]+=1
    total=sum(by_t.values())
    assert total==N*(N-1)//2
    # For each t, sum_x n_{t,x}(n_{t,x}-1) must equal 2*by_t[t]
    for t,pairs in by_t.items():
        dist=defaultdict(int)
        for a,d in lines:
            dist[a+t*d]+=1
        s=sum(n*(n-1) for n in dist.values())
        assert s==2*pairs, (t,pairs,s)
    S=sum(2*p for p in by_t.values())
    assert S==N*(N-1)
    # Corollary D2: sum_t (N/|P_t|-1) <= N-1 and sum_t log(N/|P_t|) <= N-1
    from fractions import Fraction
    tot=Fraction(0); blog=0.0
    for t in by_t:
        vals={a+t*d for a,d in lines}
        k=len(vals)
        tot += Fraction(N,k)-1
        blog += math.log(N/k)
    assert tot <= N-1 and blog <= N-1+1e-12, (tot,blog)
    if verbose:
        print(f"  collision budget: N={N}, distinct collision slopes={len(by_t)}, sum n(n-1)={S}=N(N-1) OK; sum(N/|P_t|-1)={float(tot):.6f}<=N-1, log budget={blog:.6f}<=N-1 OK")
    return len(by_t)

if __name__=='__main__':
    print("=== (A) rational slope / denominator control ===")
    resA=analyze(make_graph_A(),F(0),F(1),F(1,2),F(5,2),F(3,4))
    budget_check(make_graph_A())
    print("=== (B) integer-slope control ===")
    resB=analyze(make_graph_A(),F(0),F(1),F(1),F(2),F(1))
    print("=== (C) second rational family ===")
    resC=analyze(make_graph_C(),F(0),F(2),F(1,3),F(7,3),F(4,5))
    budget_check(make_graph_C())
    print("=== (D) budget on larger deterministic graph ===")
    big=[((d*d)%11 - 5*d, d) for d in range(1,31)]
    # ensure unique directions (d unique)
    budget_check(big)
    assert resA['colliding_pairs']>0 and resB['colliding_pairs']>0 and resC['colliding_pairs']>0
    print("ALL CONTROL GROUPS PASSED")

def interpolation_check(lines,s,v,u,c,r,t,verbose=True):
    lam=lambda x: c*(x-s)/(x-u)
    alpha=lambda x: (u-s)/(x-s)
    beta=lambda x: (x-u)/(x-s)
    assert r!=t and r not in (s,u) and t not in (s,u)
    assert lam(r)!=lam(t)
    # walk enumeration
    from collections import defaultdict as dd
    fs=dd(list); fv=dd(list)
    for i,(a,d) in enumerate(lines):
        fs[P(s,(a,d))].append(i); fv[P(v,(a,d))].append(i)
    nw=0
    for ib,B in enumerate(lines):
        for ia in fs[P(s,B)]:
            for ic in fv[P(v,B)]:
                nw+=1
                A,Bp,C=lines[ia],lines[ib],lines[ic]
                U=P(s,A); D=C[1]; X=P(u,A); Y=X+c*D
                Zr=P(r,A); Zt=P(t,A)
                d_rec=(Zt-Zr)/(t-r)
                a_rec=(t*Zr-r*Zt)/(t-r)
                assert d_rec==A[1] and a_rec==A[0]
                Wr=U+lam(r)*D; Wt=U+lam(t)*D
                D_rec=(Wr-Wt)/(lam(r)-lam(t))
                U_rec=(lam(r)*Wt-lam(t)*Wr)/(lam(r)-lam(t))
                assert D_rec==D and U_rec==U
                assert Y==alpha(r)*Zr+beta(r)*Wr
                assert Y==alpha(t)*Zt+beta(t)*Wt
    if verbose:
        print(f"  interpolation determinants: {nw} walks, r={r}, t={t}, lambda diff={lam(r)-lam(t)} OK")
    return nw

if __name__=='__main__':
    print("=== (E) two-slope interpolation/determinant controls ===")
    interpolation_check(make_graph_A(),F(0),F(1),F(1,2),F(3,4),F(5,2),F(7,3))
    interpolation_check(make_graph_A(),F(0),F(1),F(1),F(1),F(2),F(3))
    interpolation_check(make_graph_C(),F(0),F(2),F(1,3),F(4,5),F(7,3),F(-1,2))
    print("ALL INTERPOLATION CONTROLS PASSED")
