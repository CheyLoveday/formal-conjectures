\\ Reconstruct the untrusted prime-generator table with PARI/GP 2.17.3.
\\ gp -q -f generate-kernel-table.gp > kernel-generators.tsv
F=x^11-x^10-10*x^9+9*x^8+36*x^7-28*x^6-56*x^5+35*x^4+35*x^3-15*x^2-6*x+1;
B=bnfinit(F,1); primekeys=Map(); bound=10000000;
collect(r)={
  forstep(d=if(r==1,553,r),bound,552,
    my(f=factor(d),ok=1);
    for(j=1,matsize(f)[1],
      if(f[j,2]!=1 || (f[j,1]%46!=1 && f[j,1]%46!=45),ok=0;break));
    if(ok,for(j=1,matsize(f)[1],mapput(primekeys,f[j,1],1))));
}
writegen(q)={
  my(p=idealprimedec(B,q)[1],g=nfbasistoalg(B,bnfisprincipal(B,p,1)[2]),h=lift(g));
  if(abs(norm(g))!=q,error("generator norm"));
  print1(q,"\t");for(j=0,poldegree(h),if(j>0,print1(" "));print1(polcoef(h,j)));print();
}
collect(1);collect(505);collect(551);qs=Vec(primekeys);
if(#qs!=11787,error("unexpected prime count"));
for(i=1,#qs,writegen(qs[i]));
