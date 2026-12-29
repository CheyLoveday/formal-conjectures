import itertools, sys
from fractions import Fraction
import numpy as np
from scipy.optimize import linprog

h = Fraction(5,3)
AD = 3*h - 2  # H(A,D) normalized = 3
Told = Fraction(5,2)
c0 = 2*h - 3*AD  # 2H(D)-3H(A,D) in 4-slope: 2h-3(3h-2)
# check: inequality 3 AD + t_{nu-mu} <= 2t_nu + 2h + 2t_{nu+mu}+t_{nu+2mu}
# -> t_target <= 2t + 2t + t + 2h - 3AD. yes c0=2h-3AD.

def build(K=2, extra_closure=True):
    coeffs=[(a,b) for a in range(-K,K+1) for b in range(-K,K+1) if (a,b)!=(0,0)]
    # params q = beta/alpha for linear combos alpha E + beta F (alpha !=0)
    qs=set()
    def add_q(alpha,beta):
        if alpha!=0:
            q=Fraction(beta,alpha)
            qs.add(q)
    # combos X=(a,b), Y=(c,d); terms X-Y, X, Y, X+Y, X+2Y, X+3Y etc
    for (a,b) in coeffs:
        add_q(a,b)
        for k in range(1,4):
            add_q(k*a,k*b)
    for (a,b) in coeffs:
        for (c,d) in coeffs:
            for (u,v) in [(a-c,b-d),(a,b),(c,d),(a+c,b+d),(a+2*c,b+2*d),(a+3*c,b+3*d),
                          (c-a,d-b),(c+a,d+b),(c+2*a,d+2*b),(c+3*a,d+3*b)]:
                add_q(u,v)
    qs.discard(Fraction(0))
    qs=sorted(qs)
    # variables: t_q for q in qs, plus t0 fixed h handled as constant
    idx={q:i for i,q in enumerate(qs)}
    const=0.0
    def ent(u,v):
        # returns (vector coefficients dict idx->coef, const, ok)
        # entropy of u E + v F
        if u==0 and v==0:
            return {},0.0,True
        if u==0:
            return {},float(h),True
        q=Fraction(v,u)
        if q==0:
            return {},float(h),True
        if q not in idx:
            return None
        return {idx[q]:1.0},0.0,True
    def pair_ent(a,b,c,d):
        # H(X,Y), X=(a,b),Y=(c,d)
        if a==0 and b==0 and c==0 and d==0:
            return {},0.0,True
        det=a*d-b*c
        if det!=0:
            return {},float(AD),True
        # rank <=1: if X nonzero, H(X,Y)=H(X) (Y proportional)
        if (a,b)!=(0,0):
            return ent(a,b)
        return ent(c,d)
    rows=[]; rhs=[]
    def add_le(lhs_dict,lhs_const, rhs_dict,rhs_const, tag):
        # lhs <= rhs  => (lhs_dict-rhs_dict) x <= rhs_const-lhs_const
        row={}
        for i,v in lhs_dict.items(): row[i]=row.get(i,0.0)+v
        for i,v in rhs_dict.items(): row[i]=row.get(i,0.0)-v
        rows.append(row); rhs.append(rhs_const-lhs_const)
    # outer caps and nonneg
    for q in qs:
        rows.append({idx[q]:1.0}); rhs.append(float(Told))
        rows.append({idx[q]:-1.0}); rhs.append(0.0)
    # inequalities
    n4=n5=0
    for (a,b) in coeffs:
        for (c,d) in coeffs:
            # 4-slope: 3H(X,Y)+H(X-Y) <= 2H(X)+2H(Y)+2H(X+Y)+H(X+2Y)
            tgt=ent(a-c,b-d)
            p=pair_ent(a,b,c,d)
            hx=ent(a,b); hy=ent(c,d); hxy=ent(a+c,b+d); hx2y=ent(a+2*c,b+2*d)
            if all(z is not None for z in [tgt,p,hx,hy,hxy,hx2y]):
                ld={}; lc=0.0
                for (vec,cc,mult) in [(tgt[0],tgt[1],1),(p[0],p[1],3)]:
                    for i,v in vec.items(): ld[i]=ld.get(i,0.0)+mult*v
                    lc+=mult*cc
                rd={}; rc=0.0
                for (vec,cc,mult) in [(hx[0],hx[1],2),(hy[0],hy[1],2),(hxy[0],hxy[1],2),(hx2y[0],hx2y[1],1)]:
                    for i,v in vec.items(): rd[i]=rd.get(i,0.0)+mult*v
                    rc+=mult*cc
                add_le(ld,lc,rd,rc,'4'); n4+=1
            # 5-slope: 106 H(X-Y) <= 51H(X)+55H(Y)+47H(X+Y)+28H(X+2Y)+4H(X+3Y)
            hx3y=ent(a+3*c,b+3*d)
            if all(z is not None for z in [tgt,hx,hy,hxy,hx2y,hx3y]):
                ld={}; lc=0.0
                for i,v in tgt[0].items(): ld[i]=ld.get(i,0.0)+106*v
                lc+=106*tgt[1]
                rd={}; rc=0.0
                for (vec,cc,mult) in [(hx[0],hx[1],51),(hy[0],hy[1],55),(hxy[0],hxy[1],47),(hx2y[0],hx2y[1],28),(hx3y[0],hx3y[1],4)]:
                    for i,v in vec.items(): rd[i]=rd.get(i,0.0)+mult*v
                    rc+=mult*cc
                add_le(ld,lc,rd,rc,'5'); n5+=1
    print(f'K={K}: vars={len(qs)} constraints={len(rows)} (4s={n4},5s={n5})')
    return qs, idx, rows, rhs

for K in [1,2]:
    qs,idx,rows,rhs=build(K)
    target=Fraction(1) if Fraction(1) in idx else qs[len(qs)//2]
    c_obj=np.zeros(len(qs)); c_obj[idx[target]]=-1.0
    A=[]; b=[]
    for row,r in zip(rows,rhs):
        arr=np.zeros(len(qs))
        for i,v in row.items(): arr[i]=v
        A.append(arr); b.append(r)
    res=linprog(c_obj, A_ub=np.array(A), b_ub=np.array(b), bounds=[(0,None)]*len(qs), method='highs')
    print('target',target,'status',res.status,'opt t_target=',-res.fun if res.success else None,'Told',float(Told),'targetreq',37/15)
