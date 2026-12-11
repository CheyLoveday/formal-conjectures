\\ PARI/GP. A deterministic upper bound using the actual 2-descent image.
F=x^9-x^8-8*x^7+7*x^6+21*x^5-15*x^4-20*x^3+10*x^2+5*x-1;
D=y^3+y^2-6*y-7;
B=bnfinit(F,1);
check(c,s)=if(!c,error(s));
check(B.no==1 && bnfcertify(B)==1 && B.index==1,"class group or index");
rootelt=Mod(x,F);
cubic(s,u)=u^3+s*u^2+(s^2-5)*u+6-s^2;
incls=select(p->cubic(Mod(p,F),rootelt)==0,nfisincl(D,F));
check(#incls==1,"embedding");
t=Mod(incls[1],F);
check(polisirreducible(Mod(1,2)*F) && polisirreducible(Mod(1,2)*D),"inertness at 2");
check(poldisc(F)==19^8 && poldisc(D)==19^2,"discriminants");
check(liftall(factor(Mod(1,19)*F)[1,2])==9,"total ramification");
U=concat([-1],B.fu);
sg=matrix(9,9,i,j,if(nfeltsign(B,U[j])[i]==1,0,1));
check(matrank(Mod(1,2)*sg)==9,"unit signatures");
group=vector(9,i,if(nfeltsign(B,t+2)[i]==-1,1,if(nfeltsign(B,t)[i]==-1,2,3)));
fibers=vector(3,j,select(i->group[i]==j,[1..9]));
check(vector(3,i,#fibers[i])==[3,3,3],"real fibers");
four=Mod(Mod(1,4)*x,Mod(1,4)*F);
eight=Mod(Mod(1,8)*y,Mod(1,8)*D);
tofour(a)=subst(lift(a),x,four);
bits(a)={my(b=liftall(lift(a^511))-1);check(content(b)%2==0,"nonunit input");return(sum(i=0,8,2^i*lift(Mod(polcoef(b,i)/2,2))));}
tu=tofour(t);
residue(i,s)=i%8+(i\8%8)*s+(i\64)*s^2;
sq=Set(vector(512,i,residue(i-1,eight)^2));
localset=Set([0]);
for(i=0,511,if(setsearch(sq,cubic(eight,residue(i,eight))),localset=setunion(localset,[bits(residue(i,tu)-four)])));
goodreal=List(); goodboth=List();
{
for(mask=0,511,
  my(v=vector(9,i,bittest(mask,i-1))~,signs=lift(Mod(1,2)*sg*v));
  if(sum(j=1,3, my(I=fibers[j]); signs[I[1]] || signs[I[2]]!=signs[I[3]]),next);
  listput(goodreal,mask);
  my(u=prod(i=1,9,if(v[i],tofour(U[i]),1)));
  if(setsearch(localset,bits(u)),listput(goodboth,mask));
);
}
print("class_number = ",B.no,"; certified = 1; unit signature rank = 9");
print("t(theta) = ",lift(t));
print("real fibers (ascending real roots, indexed from one) = ",fibers);
print("local fingerprints = ",localset);
print("real admissible masks = ",Vec(goodreal));
print("joint admissible masks = ",Vec(goodboth));
check(#goodboth==4,"expected rank bound two");
print("E(K)/2E(K) has at most four elements, hence rank <= 2.");
quit;
