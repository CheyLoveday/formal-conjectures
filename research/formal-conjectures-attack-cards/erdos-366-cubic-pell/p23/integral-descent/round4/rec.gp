\\ Reconstruct all trace cubics from certified class-coordinate equations.
\\ Invoke as gp -q -f -s 256M rec.gp; one JSON array per line.
forms(B,K,A,C)={
  my(V=bnfisprincipal(K,A,0),cyc=K.cyc,cnt=1,roots);
  for(i=1,#cyc,if(V[i]%gcd(3,cyc[i]),return()));
  roots=vector(#cyc,i,
    my(d=gcd(3,cyc[i]),m=cyc[i]/d,k);
    cnt*=d;
    k=if(m>1,lift(Mod(-V[i]/d,m)/(3/d)),0);
    vector(d,j,k+(j-1)*m)
  );
  for(mask=0,cnt-1,
    my(r=mask,J=idealhnf(K,1),j,eta,inv,a,b,g,T,elems);
    for(i=1,#cyc,
      j=roots[i][1+r%#roots[i]];
      r=r\#roots[i];
      if(j,J=idealmul(K,J,idealpow(K,K.gen[i],j,1)))
    );
    J=idealred(K,J);
    inv=idealinv(K,J);
    a=nfbasistoalg(K,inv[,1]); b=nfbasistoalg(K,inv[,2]);
    eta=bnfisprincipal(K,idealmul(K,A,idealpow(K,J,3)),3);
    if(eta[1]!=Col(vector(#cyc)),error("failed class inverse"));
    g=nfbasistoalg(K,eta[2]);
    if(norm(g)!=C*idealnorm(K,J)^3,error("norm"));
    for(u=1,K.tu[1]/2,
      elems=vector(4,i,g*a^(4-i)*b^(i-1));
      T=vector(4,i,binomial(3,i-1)*trace(elems[i]));
      my(t0=T[1],t1=T[2],t2=T[3],t3=T[4]);
      if(denominator(T)!=1 || t1^2*t2^2-4*t0*t2^3-4*t1^3*t3-27*t0^2*t3^2+18*t0*t1*t2*t3!=27*(-K.disc)^3*C^2,error("discriminant"));
      print([B,C,T]);
      g*=K.tu[2]
    )
  )
};
produce(P)={
  for(bmask=0,2^#P-1,
    my(B=prod(i=1,#P,if(bittest(bmask,i-1),P[i],1)),K=bnfinit(y^2+B));
    if(bnfcertify(K)!=1,error("class certificate"));
    my(split=List());
    for(i=1,#P,
      my(q=P[i],pr=idealprimedec(K,q));
      if(#pr==2,listput(split,[q,pr]));
    );
    for(code=0,5^#split-1,
      my(C=1,A=idealhnf(K,1),r=code);
      for(i=1,#split,
        my(s=r%5,e=1+(s>2),j=1+s%2);
        r=r\5;
        if(s,C*=split[i][1]^e;A=idealmul(K,A,idealpow(K,split[i][2][j],e)))
      );
      forms(B,K,A,C)
    )
  )
};
produce([2,3,5,7,11,13,17,19]);
