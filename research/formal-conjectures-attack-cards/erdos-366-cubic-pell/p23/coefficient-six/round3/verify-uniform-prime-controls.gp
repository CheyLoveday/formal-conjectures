F=x^11-x^10-10*x^9+9*x^8+36*x^7-28*x^6-56*x^5+35*x^4+35*x^3-15*x^2-6*x+1;
{
certs=readvec("uniform-prime-controls.ecpp");
if(#certs!=2,error("expected two certificates"));
ans=vector(2);
for(i=1,2,
  my(h=[2418,23046][i],H=6*h^3,X=4*H-2,Q=subst(F,x,X),e=valuation(Q,23),p=Q/23^e,C=certs[i]);
  if(e!=i-1 || C[1][1]!=p || !primecertisvalid(C),error("invalid control certificate"));
  ans[i]=[h,e,p,#C];
  C[1][1]+=2;
  if(primecertisvalid(C),error("adverse changed-prime certificate was accepted"));
);
print(ans);
}
