default(nbthreads,1);
default(recover,0);

\\ Exhaust the monic equation X^3-D Z^3=36 after removing cube factors
\\ from D. H=6h^3 and L=23 b^3 t^2 are recovered only after exact checks.
cube_free(c)={
  my(f=factor(c));
  return(for(i=1,matsize(f)[1],if(f[i,2]>=3,return(0)));1);
};

cube_residues(m, hstep, require_unit)={
  my(n=gcd(m,hstep));
  return(Set(vector(m/n,i,my(z=(i-1)*n);if(!require_unit || gcd(z,require_unit)==1,z^3%m,-1))));
};

affine_ok(c,m)={
  my(A=cube_residues(m,6,0),B=cube_residues(m,1,if(m==23,23,0)));
  my(r=Set(apply(x->(6*x-1)%m,A)));
  for(i=1,#B,if(B[i]>=0 && setsearch(r,23*c^2*B[i]%m),return(1)));
  return(0);
};

factor_inverse(Y)={
  my(f=factor(Y),b=1,w=1);
  for(i=1,matsize(f)[1],
    if(!isprime(f[i,1]),error("inverse primality"));
    b*=f[i,1]^(f[i,2]%2);
    w*=f[i,1]^(f[i,2]\2);
  );
  if(b*w^2!=Y || !issquarefree(b),error("inverse"));
  return([b,w]);
};

solve_monic(A)={
  my(F=factor(A),s=1,D=1);
  for(i=1,matsize(F)[1],
    s*=F[i,1]^(F[i,2]\3);
    D*=F[i,1]^(F[i,2]%3);
  );
  if(D*s^3!=A || D<=1 || !cube_free(D),error("radicand"));
  my(P=x^3-D);
  if(!polisirreducible(P),error("polynomial"));
  my(roots=vecsort(thue(thueinit(P,1),36)));
  for(i=1,#roots,if(roots[i][1]^3-D*roots[i][2]^3!=36,error("uncertified inverse")));
  return([s,D,roots]);
};

exhaust(bound)={
  my(mods=[9,7,13,19,31,37,43,61,67,73,23],
      rejections=vector(#mods), raw=0, badsupport=0, badsplit=0,
      selected=0, signed=0, marked=0, evaluated=0);
  for(c=1,bound,
    if(!cube_free(c),next);
    raw++;
    if(gcd(c,138)>1,badsupport++;next);
    my(f=factor(c),ok=1);
    for(i=1,matsize(f)[1],
      my(p=f[i,1]);
      if(p%3==1 && lift(Mod(6,p)^((p-1)/3))!=1,ok=0;break);
    );
    if(!ok,badsplit++;next);
    for(i=1,#mods,
      if(!affine_ok(c,mods[i]),rejections[i]++;ok=0;break);
    );
    if(!ok,next);
    selected++;
    my(A=828*c^2,s,D,roots);
    [s,D,roots]=solve_monic(A);
    signed+=#roots;
    my(inverse=List());
    for(j=1,#roots,
      my(X=roots[j][1],Z=roots[j][2]);
      if(X<=0 || X%36 || Z<=0 || Z%s,next);
      my(h=X/6,Y=Z/s);
      if(6*h^3-23*c^2*Y^3!=1,error("wrong equation"));
      evaluated++;
      if(Y%2==0 || Y%23==0,next);
      my(b,w,t);
      [b,w]=factor_inverse(Y);
      t=c*w^3;
      if(gcd(23,b*t)!=1 || 6*h^3-23*b^3*t^2!=1,error("bad marked inverse"));
      marked++;
      listput(inverse,[h,b,t,w]);
    );
    if(#roots,print(["nonempty",c,s,D,roots,Vec(inverse)]));
  );
  print(["count",bound,raw,badsupport,badsplit,mods,rejections,selected,signed,evaluated,marked]);
};

\\ A changed coefficient checks that the solver retains an actual positive
\\ root, even when ordinary source guards later reject the coefficient.
check_solver()={
  my(A=36*(6*6^3-1),s,D,roots);
  [s,D,roots]=solve_monic(A);
  if(!setsearch(Set(roots),[36,s]),error("lost positive control"));
  if((36^3-D*s^3)!=36,error("bad positive control"));
  print(["changed_coefficient_control",A,s,D,roots]);
};

exhaust(10000);
check_solver();
quit;
