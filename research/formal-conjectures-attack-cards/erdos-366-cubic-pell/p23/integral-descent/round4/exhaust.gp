default(nbthreads,1);
default(recover,0);
\\ Each input is [T, RHS]. Output one row per form in the submitted order.
solveform(row) = {
  my(v=row[1], rhs=row[2], f, s=0, sol);
  if(v[1]==0, for(k=1,3, if(subst(Pol(v),x,1/k)!=0, s=k; break)));
  f=sum(i=1,4, v[i]*x^(4-i)*(1+s*x)^(i-1));
  if(poldegree(f)!=3 || !poldisc(f), error("singular or wrong degree"));
  sol=thue(thueinit(f,1),rhs);
  vector(#sol,i,[sol[i][1],sol[i][2]+s*sol[i][1]]);
};
{nforms=input();
for(k=1,nforms,print([k,solveform(input())]));
quit;}
