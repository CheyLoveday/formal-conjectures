default(nbthreads,1);
default(recover,0);

{
global(K, a23);
K=bnfinit('x^3-6,1);
if(!bnfcertify(K) || K.no!=1 || K.disc != -972,error("field certification"));
if(K.zk!=[1,'x,'x^2] || #K.fu!=1 || lift(K.fu[1])!=1-6*'x+3*'x^2,error("wrong integral basis or unit"));
a23=ffgen(Mod(1,23)*('x^2+8*'x+18),'a);
if(a23^3!=6 || (3*a23)^3!=1 || 3*a23==1 ||
    (1-6*a23+3*a23^2)^176!=1 || (3*a23-1)^176!=3*a23,
    error("residue field check"));
print(["field",K.disc,K.no,vector(3,i,polcoef(lift(K.fu[1]),i-1))]);
}

label(g)={
  my(a=polcoef(g,0)%3,b=polcoef(g,1)%3,c=polcoef(g,2)%3,t=subst(g,'x,a23)^176,k);
  if(!a,error("not a unit at 3"));
  b=b*a%3; c=c*a%3;
  for(k=0,2,if(t==(3*a23)^k, return([b,(c+b*b)%3,k]))); error("nonunit at quadratic prime over 23");
};

labels(p)={
  my(roots=List(), gamma, g, P, r);
  for(s=1,p-1,
    if(s^3%p!=6%p,next);
    P=idealhnf(K,p,Mod('x-s,K.pol));
    if(idealnorm(K,P)!=p,error("wrong prime ideal"));
    gamma=bnfisprincipal(K,P,1);
    if(#gamma[1],error("nontrivial class"));
    g=lift(nfbasistoalg(K,gamma[2]));
    if(idealhnf(K,Mod(g,K.pol))!=P || abs(norm(Mod(g,K.pol)))!=p,
       error("generator check"));
    r=label(g);
    listput(roots,[s,[polcoef(g,0),polcoef(g,1),polcoef(g,2)],r]);
  );
  return(Vec(roots));
};

allowed(c)={
  if(gcd(c,138)!=1 || (c%9!=4 && c%9!=5),return(0));
  my(F=factor(c),p);
  for(i=1,matsize(F)[1],
    p=F[i,1];
    if(F[i,2]>2 || (p%3==1 && Mod(6,p)^((p-1)/3)!=1),return(0));
  );
  return(1);
};

{
my(C=select(allowed,[1..10000]), tags=Map(), fixed, F, S, T, a, refs, P, pass=List(), fail=List());
if(#C!=565,error("coefficient scope changed"));
fixed=labels(23);
if(#fixed!=1 || fixed[1][1]!=8,error("wrong fixed orientation"));
print(["prime",23,fixed]);
for(i=1,#C,
  F=factor(C[i]); S=[fixed[1][3]];
  for(j=1,matsize(F)[1],
    P=F[j,1];
    if(!mapisdefined(tags,P,&refs),
       refs=labels(P);
       if(#refs!=gcd(P-1,3),error("missing roots"));
       mapput(tags,P,refs);
       print(["prime",P,refs]);
    );
    T=List();
    for(k=1,#S,
      for(l=1,#refs,
        a=S[k]+2*F[j,2]*refs[l][3];
        listput(T,[a[1]%3,a[2]%3,a[3]%3]);
      );
    );
    S=Set(Vec(T));
  );
  if(setsearch(S,[0,0,1]),listput(pass,C[i]),listput(fail,C[i]));
  print(["coefficient",C[i],S]);
);
print(["summary",#C,#pass,#fail,Vec(pass),Vec(fail)]);
}
quit;
