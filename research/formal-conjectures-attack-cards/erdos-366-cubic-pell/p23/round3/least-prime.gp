\\ Test each dyadic survivor at its own least private prime.
\\ Run: gp -q -f least-prime.gp > least-prime.json
\\ All source integers are encoded here. No external PARI packages or TSV.
F=x^11-x^10-10*x^9+9*x^8+36*x^7-28*x^6-56*x^5+35*x^4+35*x^3-15*x^2-6*x+1;
K=nfinit(F); al=Mod(x,F); f4=Mod(1,4)*F; a4=Mod(Mod(1,4)*x,f4);
raw=Map();
mapput(raw, 47, [5, 5, -28, -20, 42, 21, -29, -8, 9, 1, -1]);
mapput(raw, 137, [-2, -15, 22, 35, -49, -28, 35, 9, -10, -1, 1]);
mapput(raw, 139, [1, 0, 8, 0, -6, 0, 1]);
mapput(raw, 229, [-3, 6, 26, -14, -50, 7, 35, -1, -10, 0, 1]);
mapput(raw, 277, [-1, -3, 6, 1, -5, 0, 1]);
mapput(raw, 461, [-2, -4, -14, 10, 35, -6, -28, 1, 9, 0, -1]);
mapput(raw, 643, [-1, -9, 6, 15, -5, -7, 1, 1]);
mapput(raw, 829, [-2, -1, 10, 0, -30, 0, 27, 0, -9, 0, 1]);
mapput(raw, 1013, [4, -2, -20, 4, 21, -1, -8, 0, 1]);
mapput(raw, 3541, [-1, -5, -18, 20, 45, -21, -34, 8, 10, -1, -1]);
mapput(raw, 5059, [-4, -12, 10, 19, -6, -8, 1, 1]);
mapput(raw, 5981, [5, 19, -23, -40, 37, 29, -28, -9, 9, 1, -1]);
mapput(raw, 8693, [5, -6, -12, 29, 15, -27, -7, 9, 1, -1]);
mapput(raw, 20333, [3, -4, -11, 1, 15, 0, -7, 0, 1]);
mapput(raw, 24151, [3, 6, -24, -14, 26, 7, -9, -1, 1]);
mapput(raw, 24793, [-4, -13, 56, 38, -105, -29, 71, 9, -20, -1, 2]);
mapput(raw, 44851, [1, 4, 24, -30, -87, 42, 86, -20, -32, 3, 4]);
mapput(raw, 5385817, [-7, -5, 84, 17, -168, -20, 113, 8, -31, -1, 3]);
mapput(raw, 8749751, [0, 22, 35, -37, -41, 28, 16, -9, -2, 1]);
\\ Power basis coefficients, low degree first. Frobenius at 2 generates Gal(K/Q).
element(v)=sum(i=1,#v,v[i]*al^(i-1));
frobenius(a)=subst(lift(a),x,2-al^2);
finger(a)={my(u=liftall(lift(subst(lift(a),x,a4)^2047))-1); if(sum(i=0,10,polcoef(u,i)%2),error("non-unit at 2")); sum(i=0,10,2^i*lift(Mod(polcoef(u,i)/2,2)));}
\\ Compute a positive generator independently by correcting signs in all embeddings.
c=vector(21); t0=2; t1=al; for(i=1,21,c[i]=t1; t2=al*t1-t0; t0=t1; t1=t2);
units=vector(11,i,c[23-2*i]);
signs=matrix(11,11,i,j,Mod(nfeltsign(K,units[j])[i]<0,2));
inverse=signs^-1;
positive(a)={my(s=nfeltsign(K,a),v=lift(inverse*vector(11,i,Mod(s[i]<0,2))~));a*prod(i=1,11,if(v[i],units[i],1));}
primeorbit(p)={
  my(a=positive(element(mapget(raw,p))),o=vector(11));
  if(!isprime(p)||norm(a)!=p||vecmin(nfeltsign(K,a))<1,error("prime-generator check"));
  for(i=1,11,o[i]=a;a=frobenius(a)); if(a!=o[1],error("Frobenius period")); o;
}
\\ The unique zero of gamma identifies X mod p. Every other branch requires
\\ (X-r')/gamma(r') to be a quadratic residue. Return the zero, number of
\\ failing other branches, least failing root and corresponding nonsquare.
localcheck(p,rs,g)={
  my(z=select(r->subst(lift(g),x,Mod(r,p))==0,rs),r,bad=0,w=-1,v=-1);
  if(#rs!=11 || #z!=1,error("split-prime root multiplicity"));r=z[1];
  for(i=1,#rs,if(rs[i]!=r,
    my(c=lift(Mod(r-rs[i],p)/subst(lift(g),x,Mod(rs[i],p))));
    if(kronecker(c,p)==-1,bad++;if(w==-1,w=rs[i];v=c))));
  [r,bad,w,v];
}
controls()={
  my(a=6-al, b=90-al, ra=vecsort(liftall(polrootsmod(F,229))), rb=vecsort(liftall(polrootsmod(F,47))), arow,brow,wrong);
  arow=localcheck(229,ra,a);brow=localcheck(47,rb,b);wrong=localcheck(47,rb,b/(2+al));
  if(arow!=[6,0,-1,-1]||brow!=[43,0,-1,-1]||wrong[2]==0,error("integral controls"));
  if(norm(2+al)!=23||vecmin(nfeltsign(K,2+al))!=1||finger(2+al)!=1,error("ramified generator"));
  print("{\"controls\":{\"X6_q229\":",arow,",\"X90_q47\":",brow,",\"X90_q47_omit_ramified_generator\":",wrong,"},\"kernels\":[");
}
testcase(rec)={
  my(d=rec[1],ee=rec[2],ps=rec[3],p=vecmin(ps),rs=vecsort(liftall(polrootsmod(F,p))),m=#ps);
  my(orbits=vector(m,i,primeorbit(ps[i])),chars=vector(m,i,vector(11,j,finger(orbits[i][j]))),rows=List());
  if(d!=prod(i=1,m,ps[i]) || (ee!=0 && ee!=1),error("kernel factorization"));
  if(if(ee,d%552!=551,d%552!=1 && d%552!=505),error("kernel residue"));
  for(v=0,11^m-1,
    my(ex=vector(m,j,v\11^(j-1)%11),s=ee);
    for(j=1,m,s=bitxor(s,chars[j][ex[j]+1]));
    if(s==0,
      my(g=(2+al)^ee*prod(j=1,m,orbits[j][ex[j]+1]),a=localcheck(p,rs,g));
      if(a[2]<1,error("surviving local class for ",d));listput(rows,[ex,a])));
  if(#rows!=11,error("dyadic survivor count, ",d));
  print1("{\"D\":",d,",\"least_prime\":",p,",\"orientations_and_local_witnesses\":",Vec(rows),"}");
}
cases=[  [6234289, 0, [139, 44851]],  [9373513, 0, [461, 20333]],  [980857, 0, [277, 3541]],  [5385817, 0, [5385817]],  [1165271, 1, [47, 24793]],  [1208327, 1, [139, 8693]],  [3308687, 1, [137, 24151]],  [3845783, 1, [643, 5981]],  [5124767, 1, [1013, 5059]],  [8749751, 1, [8749751]],  [8922527, 1, [47, 229, 829]]];
controls(); for(i=1,#cases,if(i>1,print(","));testcase(cases[i]));print("]}");
