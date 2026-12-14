default(nbthreads,1);
default(recover,0);
principal_count(B)={
  my(K=bnfinit(y^2+B));
  if(bnfcertify(K)!=1 || K.disc!=-B || K.tu[1]!=2,error("class certificate"));
  my(p2=idealprimedec(K,2),p3=idealprimedec(K,3),count=0,ns=K.cyc);
  if(#p2!=2 || #p3!=2,error("split support"));
  for(i=1,2,for(j=1,2,
    my(A=idealmul(K,idealpow(K,p2[i],2),p3[j]),V=bnfisprincipal(K,A,0),r=1);
    if(idealnorm(K,A)!=12,error("ideal norm"));
    for(k=1,#ns,
      my(g=gcd(3,ns[k]));
      if(V[k]%g,r=0;break);
      r*=g;
    );
    count+=r;
  ));
  print([B,K.no,count])
};
controls(Bmax)={
  forstep(b=1,Bmax,24,
    if(b%23 && issquarefree(b), principal_count(23*b));
  )
};
