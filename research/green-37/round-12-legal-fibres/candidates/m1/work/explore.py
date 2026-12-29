import math, mpmath as mp
from fractions import Fraction
from collections import defaultdict
mp.mp.dps = 60

def v_add(x,y): return tuple(a+b for a,b in zip(x,y))
def v_sub(x,y): return tuple(a-b for a,b in zip(x,y))
def v_mul(t,x): return tuple(t*a for a in x)
def P(t, line):
    a,d=line
    return v_add(a, v_mul(Fraction(t), d))

def graph_216():
    U_VALUES = list(range(6))
    V_VALUES = [4 ** j for j in range(36)]
    lines = [((Fraction(u % 3), Fraction(0)), (Fraction(-u), Fraction(v))) for u in U_VALUES for v in V_VALUES]
    return lines

def graph_squares(Q):
    lines = []
    for d in range(1, Q):
        x = (d * d) % Q
        lines.append(((Fraction(x),), (Fraction(d),)))
    return lines

def build_chain(lines, s, v, u, r, c):
    lines=[(tuple(Fraction(x) for x in a), tuple(Fraction(x) for x in d)) for a,d in lines]
    dirs=[d for a,d in lines]
    assert len(set(dirs))==len(dirs)
    by_s=defaultdict(list); by_v=defaultdict(list)
    for i,g in enumerate(lines):
        by_s[P(s,g)].append(i); by_v[P(v,g)].append(i)
    deg_s={k:len(val) for k,val in by_s.items()}
    deg_v={k:len(val) for k,val in by_v.items()}
    deg_u=defaultdict(int)
    for g in lines: deg_u[P(u,g)] += 1
    rows=[]
    lam=Fraction(c)*Fraction(r-s, r-u)
    for ib,B in enumerate(lines):
        U=P(s,B); V=P(v,B)
        for ia in by_s[U]:
            A=lines[ia]; X=P(u,A); Zr=P(r,A)
            for ic in by_v[V]:
                C=lines[ic]; D=C[1]
                Y=v_add(X, v_mul(Fraction(c), D))
                W=v_add(U, v_mul(lam, D))
                rows.append(dict(A=ia,B=ib,C=ic,U=U,V=V,D=D,X=X,Y=Y,Z=Zr,W=W,
                                 ds=deg_s[U], dv=deg_v[V], du=deg_u[P(u,A)]))
    return rows, len(lines), deg_s, deg_v, deg_u

def log2_frac(x):
    return mp.log(mp.mpf(x.numerator)/mp.mpf(x.denominator),2)

def stats(rows, N, label):
    groups=defaultdict(list)
    for i,row in enumerate(rows): groups[(row['Z'],row['Y'])].append(i)
    total=sum(Fraction(1,row['ds']*row['dv']) for row in rows)
    assert total==N
    W=len(rows)
    ElogLJ=mp.mpf(0); ElogLmin=mp.mpf(0); ElogL=mp.mpf(0)
    E_H_post=mp.mpf(0); E_S=mp.mpf(0); E_jstar=mp.mpf(0); E_jbin=mp.mpf(0)
    deg_conc=defaultdict(int)
    for (z,y), idx in groups.items():
        Zo=sum(Fraction(1,rows[i]['ds']*rows[i]['dv']) for i in idx)
        po=Zo/Fraction(N)
        # posteriors
        post={i: Fraction(1,rows[i]['ds']*rows[i]['dv'])/Zo for i in idx}
        # bins
        by_j=defaultdict(list)
        for i in idx:
            row=rows[i]
            js=row['ds'].bit_length()-1; jv=row['dv'].bit_length()-1
            by_j[(js,jv)].append(i)
        # sampled walk expectation over posterior: sum_i post_i log L_{o,J(i)}
        for i in idx:
            row=rows[i]; js=row['ds'].bit_length()-1; jv=row['dv'].bit_length()-1
            Loj=len(by_j[(js,jv)])
            ElogLJ += po*post[i]*mp.log(Loj,2)
            ElogL += po*post[i]*mp.log(len(idx),2)
            # entropy of posterior and min bin
        Hpost = -sum(float(post[i])*math.log(float(post[i]),2) for i in idx) # use mp
        Hpost = -sum(mp.mpf(post[i].numerator)/mp.mpf(post[i].denominator)*mp.log(mp.mpf(post[i].numerator)/mp.mpf(post[i].denominator),2) for i in idx)
        E_H_post += mp.mpf(po.numerator)/mp.mpf(po.denominator)*Hpost
        jstar=min(rows[i]['ds'].bit_length()-1 + rows[i]['dv'].bit_length()-1 for i in idx)
        mins=[i for i in idx if rows[i]['ds'].bit_length()-1 + rows[i]['dv'].bit_length()-1 == jstar]
        Lmin=len(mins)
        ElogLmin += mp.mpf(po.numerator)/mp.mpf(po.denominator)*mp.log(Lmin,2)
        Ejb = sum(mp.mpf(post[i].numerator)/mp.mpf(post[i].denominator)*(rows[i]['ds'].bit_length()-1+rows[i]['dv'].bit_length()-1-1) for i in idx)
        # not exact norm; skip
    print(f"=== {label}: N={N}, walks={W}, outputs={len(groups)}")
    print(f" E log2 L_(O,J) = {mp.nstr(ElogLJ,18)}  normalized/log2M? ")
    print(f" E log2 L_(O,J) per log2N = {mp.nstr(ElogLJ/mp.log(N,2),18)}")
    print(f" E log2 L^min_O = {mp.nstr(ElogLmin,18)}, per log2N = {mp.nstr(ElogLmin/mp.log(N,2),18)}")
    print(f" E log2 L_O = {mp.nstr(ElogL,18)}, per log2N = {mp.nstr(ElogL/mp.log(N,2),18)}")
    print(f" E H_post = {mp.nstr(E_H_post,18)}, per log2N = {mp.nstr(E_H_post/mp.log(N,2),18)}")
    return dict(ElogLJ=ElogLJ,ElogLmin=ElogLmin,ElogL=ElogL,EH=E_H_post,outputs=len(groups),walks=W)

if __name__=='__main__':
    mp.mp.dps=60
    lines=graph_squares(105)
    for r in [3,4,-1]:
        rows,N,ds,dv,du=build_chain(lines,0,1,2,r,1)
        stats(rows,N,f"Q=105 r={r}")
    lines=graph_216()
    for r in [1,-2]:
        rows,N,ds,dv,du=build_chain(lines,0,1,2,r,2)
        stats(rows,N,f"216 r={r}")

def detail(rows,N,label):
    groups=defaultdict(list)
    for i,row in enumerate(rows): groups[(row['Z'],row['Y'])].append(i)
    hist=defaultdict(int)
    bad=[]
    for (z,y),idx in groups.items():
        Zo=sum(Fraction(1,rows[i]['ds']*rows[i]['dv']) for i in idx)
        by_j=defaultdict(list)
        for i in idx:
            row=rows[i]; by_j[(row['ds'].bit_length()-1,row['dv'].bit_length()-1)].append(i)
        jstar=min(k[0]+k[1] for k in by_j)
        Lmin=sum(len(v) for k,v in by_j.items() if k[0]+k[1]==jstar)
        hist[Lmin]+=1
        if Lmin==1 and len(idx)>1:
            bad.append((len(idx), {k:len(v) for k,v in by_j.items()}, Zo))
    print(label,"Lmin hist",dict(sorted(hist.items())),"multi outputs with Lmin=1:",len(bad),"examples",bad[:3])
