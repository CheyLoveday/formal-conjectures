default(recover,0);
default(nbthreads,1);
K=bnfinit(x^3-6,1);
if(!bnfcertify(K) || K.no!=1,error("class number"));
R=bnrinit(K,3,1);
if(R.cyc!=[3,3],error("ray class invariants"));
linear(p)=Set([lift(bnrisprincipal(R,P,0)%3) | P<-idealprimedec(K,p),P.f==1]);
r23=linear(23);
if(#r23!=1 || r23[1]==[0,0]~,error("wrong orientation at 23"));
satisfies(c)={
  my(f=factor(c),A=r23,B,prev);
  for(i=1,matsize(f)[1],
    B=linear(f[i,1]);prev=A;
    A=Set(concat(vector(#B,j,vector(#prev,k,lift((prev[k]+2*f[i,2]*B[j])%3)))));
  );
  setsearch(A,[0,0]~)!=0;
};
{
my(raw=0,lost=List(),kept=List());
for(c=1,10000,
  if(gcd(c,138)>1 || (c%9!=4 && c%9!=5),next);
  my(f=factor(c),good=1);
  for(i=1,matsize(f)[1],
    if(f[i,2]>=3 || !#linear(f[i,1]),good=0;break)
  );
  if(!good,next);
  raw++;
  if(satisfies(c),listput(kept,c),listput(lost,c))
);
print([raw,#lost,#kept]);
print(Vec(lost));print(Vec(kept));
}
quit;
