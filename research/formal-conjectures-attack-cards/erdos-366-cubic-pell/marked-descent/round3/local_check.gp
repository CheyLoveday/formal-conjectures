default(recover,0);
default(nbthreads,1);
Fpoly=polchebyshev(11,2,x/2)-polchebyshev(10,2,x/2);
Wpoly=subst(Fpoly,x,24*x^3-2);
Lpoly=6*x^3-1;

parts(h)={
  my(H=6*h^3,L=H-1, S=2*H-1);
  [h,H,L,subst(Fpoly,x,2*S),subst(Fpoly,x,-2*S)]
};

full(h)={
  my(v=parts(h), T=(polchebyshev(23,1,2*v[2]-1)+1)/2);
  if(v[3]*v[5]^2!=T-1 || v[2]*v[4]^2!=T,error("half-trace identities"));
  concat(v,[T-1,T]);
};

check(p,h,A,roots,k,reference,hcrt)={
  my(x=full(h), Q=if(k==3,Lpoly,Wpoly), deriv_mod=subst(deriv(Q),'x,reference[1])%p,
     old=vector(7,i,valuation(reference[i],p)), now=vector(7,i,valuation(x[i],p)),
     modulus=p^13,m,hv,fv,lim);
  if(!isprime(p) || p==2 || p==3 || deriv_mod==0 ||
     old[k]!=1 || now[k]!=7 ||
     (x[k]-p^6*reference[k])%modulus,error("local interpolation"));
  if(A!=now || (k==3 && [now[6],now[7]] != [7,0]) ||
     (k==4 && [now[6],now[7]] != [0,14]),error("wrong exact endpoint depths"));
  for(i=1,7,
    m=now[i]-old[i];
    if(m<0 || m%6 || roots[i]%p!=1 ||
       (x[i]-reference[i]*p^m*roots[i]^6)%p^(now[i]+6),error("invalid sixth-power witness"));
    if(Mod((x[i]/p^now[i])/(reference[i]/p^old[i]),p)^((p-1)/gcd(6,p-1))!=1,
       error("invalid residue character"));
  );
  if(hcrt%modulus!=h,error("CRT residue differs"));
  hv=parts(hcrt%modulus);
  fv=vector(5,i,valuation(hv[i],p));
  if(fv!=now[1..5] || [fv[3]+2*fv[5],fv[2]+2*fv[4]]!=now[6..7],error("CRT loses endpoint depth"));
  print([p,deriv_mod,old,now,[now[6]>=2||now[6]==0,now[7]>=3||now[7]==0]]);
};

{
my(row=input(),ref,h0,p0,B,C,crt,ps=List(), R=List(), small, sub, a, topDepths, provided);
[h0,p0,C,provided,crt]=row;
if(C!=p0^2 || !isprime(p0) || h0!=72 || h0%6 || crt%6,error("source data"));
ref=full(h0);
if(provided!=ref || ref[3]!=23*p0,error("wrong reference"));
for(j=1,9,
  row=input();
  listput(ps,row[1]);
  listput(R,row);
);
ps=Vec(ps);
if(#Set(ps)!=9 || setsearch(Set(ps),23) ||
   !vecmin(vector(9,i,isprime(ps[i]))) || ps[1]!=p0 ||
   prod(j=2,9,ps[j])!=ref[4],error("incomplete factorisation of reference"));
for(j=1,9,
  row=R[j];
  check(row[1],row[2],row[3],row[4],if(j==1,3,4),ref,crt);
);
for(j=1,3,
  small=[2,3,23][j];
  sub=if(j==3,5,10);
  if(crt%small^sub != h0%small^sub,error("wrong small-prime CRT"));
  a=parts(crt%small^sub);
  topDepths=[valuation(a[3],small)+2*valuation(a[5],small),
             valuation(a[2],small)+2*valuation(a[4],small)];
  if((topDepths[1]>0 && topDepths[1]<2)||(topDepths[2]>0 && topDepths[2]<3),error("failed small-prime marks"));
  print([small,topDepths]);
);
a=parts(crt%49);
if(crt%49!=3 || valuation(a[3],7)!=1 || valuation(a[5],7)!=0,error("unsupported external defect"));
print([7,valuation(a[3],7)+2*valuation(a[5],7),valuation(a[2],7)+2*valuation(a[4],7)]);
}
