import math,time

def primes(n):
    s=bytearray(b'\1')*(n+1)
    if n>=0:s[0]=0
    if n>=1:s[1]=0
    for p in range(2,math.isqrt(n)+1):
        if s[p]:s[p*p:n+1:p]=b'\0'*(((n-p*p)//p)+1)
    return [p for p in range(2,n+1) if s[p]]

def block_data(n):
    O=1;bs=[]
    for p in primes(n):
        if p==2:continue
        e=0;z=p
        while z<=n:e+=n//z;z*=p
        q=p**e;bs.append(q);O*=q
    return O,bs

def prodmask(mask,qs,offset=0):
    z=1
    while mask:
        lsb=mask&-mask;j=lsb.bit_length()-1
        z*=qs[offset+j];mask-=lsb
    return z

def enum_side(qs,mod):
    a=[(1,0)]
    for j,q in enumerate(qs):
        a += [(v*q%mod,m|(1<<j)) for v,m in a]
    return a

def survivors(n):
    O,qs=block_data(n);h=n-n.bit_count()-2;mod=1<<h
    cut=len(qs)//2; L=enum_side(qs[:cut],mod);R=enum_side(qs[cut:],mod)
    rd={}
    for v,m in R:rd.setdefault(v,[]).append(m)
    out=[]
    for vl,ml in L:
        inv=pow(vl,-1,mod)
        for target in {1,mod-1}:
            vr=target*inv%mod
            for mr in rd.get(vr,[]):
                S=prodmask(ml,qs)*prodmask(mr,qs,cut)
                T=O//S
                out.append((ml|(mr<<cut),S,abs(S-(1<<h)*T)==1,target))
    # Dedup (same mask can appear twice when h=1, and via multiple residue representations).
    return O,qs,h,sorted(set(out))

t0=time.time()
for n in range(4,151):
    O,qs,h,out=survivors(n)
    non=[z for z in out if z[0]!=0]
    if non or n%10==0 or n==150:
        print(n,'q',len(qs),'h',h,'all',len(out),'nonempty',len(non),'exact',sum(z[2] for z in out),'data',[(z[0],z[3],z[2]) for z in non[:8]],flush=True)
print('seconds',time.time()-t0)
