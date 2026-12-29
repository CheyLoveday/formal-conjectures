import itertools, random

# ---------- exact algebraic budget control over F_p ----------
def val(coeffs,x,y,p):
    # coeffs tuple length 6 for monomials 1,x,y,x2,xy,y2
    c0,cx,cy,cxx,cxy,cyy=coeffs
    return (c0+cx*x+cy*y+cxx*x*x+cxy*x*y+cyy*y*y)%p
def grad(coeffs,x,y,p):
    c0,cx,cy,cxx,cxy,cyy=coeffs
    return ((cx+2*cxx*x+cxy*y)%p,(cy+cxy*x+2*cyy*y)%p)

def jac_rank_max(p, vecpolys, pts):
    # vecpolys: m x n list of coeff tuples? for n=2,m=2
    m=len(vecpolys); n=2
    best=0
    for (x,y) in pts:
        M=[[0]*n for _ in range(m)]
        for i in range(m):
            gx,gy=grad(vecpolys[i],x,y,p)
            M[i][0]=gx; M[i][1]=gy
        # rank over F_p
        if m==1:
            r=1 if any(M[0]) else 0
        else:
            det=(M[0][0]*M[1][1]-M[0][1]*M[1][0])%p
            if det: r=2
            else:
                r=0
                for row in M:
                    if any(row): r=1; break
        best=max(best,r)
    return best

def run_random(p, n, m, D, trials=500, seed=0):
    # supports only n=2,m=2,D<=2 here
    random.seed(seed)
    pts=[(x,y) for x in range(p) for y in range(p)]
    worst=0; count=0; hist={}
    slopes=list(range(p))  # all p slopes
    for tr in range(trials):
        a=[]; d=[]
        for i in range(m):
            a.append(tuple(random.randrange(p) for _ in range(6)))
            d.append(tuple(random.randrange(p) for _ in range(6)))
        coranks=[]
        for t in slopes:
            # F_t coefficients = a + t d mod p
            Ft=[tuple((a[i][j]+t*d[i][j])%p for j in range(6)) for i in range(m)]
            r=jac_rank_max(p,Ft,pts)
            coranks.append(n-r)
        s=sum(coranks)
        worst=max(worst,s); count+=1
        hist[s]=hist.get(s,0)+1
        if s>n:
            print("VIOLATION",p,a,d,coranks); return
    print(f"p={p} n={n} m={m} random maps D=2, trials={count}: max sum coranks over all {p} slopes = {worst} (bound n={n}); hist={hist}")

run_random(5,2,2,2,trials=300,seed=1)
run_random(7,2,2,2,trials=200,seed=2)

# ---------- find explicit non-algebraic function F_3^2 -> F_3^2 with image sizes 2,6,6 ----------
p=3; n=2
pts=[(x,y) for x in range(p) for y in range(p)]
vals=[(u,v) for u in range(p) for v in range(p)]
random.seed(7)
found=None
for tr in range(2_000_000):
    g=[random.choice(vals) for _ in pts]
    sizes=[]
    for t in range(p):
        im=set()
        for (x,y),(u,v) in zip(pts,g):
            im.add(((u+t*x)%p,(v+t*y)%p))
        sizes.append(len(im))
    if sorted(sizes)==[2,6,6]:
        found=(g,sizes); break
print("nonalgebraic F3^2 function:",found)
if found:
    g,sizes=found
    print("  mapping (x,y)->g:", dict(zip(pts,g)))
    print("  |P_0|,|P_1|,|P_2| =",sizes, " product=",sizes[0]*sizes[1]*sizes[2], " N^2=",9*9)

# ---------- check algebraicity requirement: interpolate degree? (F_3 functions can need degree 2<p) ----------
