default(nbthreads,1);
default(recover,0);

connector(p,X)={
  my(j=(p-1)/2,U=1,V=X,a);
  for(i=2,j,a=X*V-U;U=V;V=a);
  return(V-U);
};

verify(p,A,L)={
  my(k=(p-1)/6,F=connector(p,x), P=sum(i=0,k,polcoef(F,3*k-i)*t^i)+O(t^(k+1)), z=P^(1/3));
  my(G=sum(j=0,k,polcoef(z,j)*x^(k-j)),B=L*G, coeffs=vector(k+1,r,polcoef(B,r-1)));
  if(denominator(coeffs)!=1,error("nonintegral coefficients"));
  if(coeffs[1]%3==0 || sum(i=2,k+1,coeffs[i]%3)!=0,error("integrality obstruction"));
  my(d1=subst(L^3*F-(B-1)^3,x,x+A), d2=subst((B+1)^3-L^3*F,x,x+A), d3=subst(B-1,x,x+A));
  for(i=1,3,my(P=[d1,d2,d3][i]);if(polcoef(P,0)<=0 || vecmin(Vec(P))<0,error("shifted sign")));
  my(n=0);
  forstep(X=6,A-1,4,n++;if(ispower(subst(F,x,X),3),error("unexcluded finite cube")));
  if(subst(F,x,2)!=1,error("lost non-positive-height control"));
  print([p,A,L,coeffs,n]);
};

trace_solve(T)={
  my(P=sum(i=0,3,T[i+1]*(x+1)^(3-i)*x^i));
  if(poldegree(P)!=3,error("leading coefficient"));
  my(sol=thue(thueinit(P,1),1));
  my(back=vector(#sol,i,[sol[i][1]+sol[i][2],sol[i][1]]));
  for(i=1,#back,
    if(sum(j=0,3,T[j+1]*back[i][1]^(3-j)*back[i][2]^j)!=1,error("bad inverse"))
  );
  return(vecsort(back));
};

verify(7,6,3);
verify(13,6,9);
verify(19,6,81);
verify(31,22,729);
verify(37,159,6561);
F=[[0,3,3,2],[1,3,6,3],[1,6,9,5],[2,3,9,4],[1,9,12,7],[3,12,21,11]];
for(i=1,#F,print([i,trace_solve(F[i])]));
quit;
