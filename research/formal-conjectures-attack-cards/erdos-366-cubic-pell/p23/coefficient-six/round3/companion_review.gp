\\ Recheck additional prime kernels via absolute polynomials and prime-field signs.
F = x^11-x^10-10*x^9+9*x^8+36*x^7-28*x^6-56*x^5+35*x^4+35*x^3-15*x^2-6*x+1;
G = 9^11*subst(F,x,x^3/9-2);
D = 3*9^10;
A = [[-100,677,661,-4201,1335,4328,-2029,-1562,782,185,-93], [-53,351,440,-2082,270,2100,-653,-733,278,84,-35], [-60,418,366,-2588,1025,2587,-1448,-903,554,104,-66]];
B = [[1687,3505,-6776,-11981,7023,12339,-2211,-4771,-37,599,63], [716,799,-3840,-1789,5445,1209,-2771,-371,547,42,-34], [883,517,-6176,-772,12561,238,-10183,43,3387,-13,-386]];
C = [[-64,145,2158,2461,-5017,-4639,4803,2457,-1964,-375,267], [100,-590,-1481,2965,2378,-4183,-827,2038,-132,-300,57], [141,-898,-1715,5267,1717,-7886,1013,3963,-1215,-594,229]];
C4 = [[36, -503, -466, 3367, 422, -4856, 494, 2439, -543, -393, 118], [-109, 654, 1431, -3835, -2299, 5838, 523, -3083, 424, 515, -134], [90, -466, -909, 3080, 1155, -4574, 74, 2356, -454, -387, 113]];
encode(U) = {
  my(a=(x^3-18)/9);
  D*(subst(Polrev(U[1]),x,a)+x*subst(Polrev(U[2]),x,a)+x^2/3*subst(Polrev(U[3]),x,a))
};
U1=encode(A);
U2=encode(B);
U3=encode(C);
U4=encode(C4);
GS=factor(G*Mod(1,2));
if(!polisirreducible(G) || [poldegree(GS[1,1]),poldegree(GS[2,1])]!=[11,22] || GS[,2]!=[1,1]~,error("Bad absolute field"));
G4=Mod(1,4)*G;
X4=Mod(Mod(1,4)*x,G4);
d_trace(U) = {
  my(n=polresultant(G,U)/D^33,fp,part);
  if(n!=1 || denominator(U)!=1,error("Invalid integral unit"));
  fp=liftall((subst(U,x,X4)/Mod(D,4))^(2^22-1)-1)/2;
  if(denominator(fp)!=1,error("Bad dyadic fingerprint"));
  part=vector(2,i,
    my(f=GS[i,1],r=Mod(Mod(1,2)*x,f),a=subst(fp,x,r)/r,t=liftall(sum(j=0,poldegree(f)-1,a^(2^j))));
    if(poldegree(t)>0,error("Nonconstant trace"));
    polcoef(t,0)
  );
  [n,part,vecsum(part)%2]
};
UD=apply(d_trace,[U1,U2,U3,U4]);
if(UD!=[[1,[0,1],1],[1,[1,0],1],[1,[1,1],0],[1,[1,1],0]],error("Unexpected unit constraints"));
nextemb(a,p) = lift(Mod(2-a*a,p));
orient(h,p,current) = {
  my(x0=24*h^3-2,R=lift(polrootsmod(F,p)),P=Set(),module_root,allow);
  if(#R!=11,error("Need split prime"));
  for(i=1,#current,
    j=current[i];
    M=vector(11,k,module_root=R[k];for(s=1,j,module_root=nextemb(module_root,p));module_root);
    if(#select(r->(x0-r)%p==0,M),error("Auxiliary denominator is zero"));
    allow=0;
    for(a=0,p-1,
      if(!sum(k=1,11,kronecker((a-R[k])*(x0-M[k]),p)==-1),
        allow=1; break
      )
    );
    if(allow,P=setunion(P,[j]))
  ); P
};
use(h) = {
  my(x0=24*h^3-2,q=subst(F,x,x0),a=2,z,rs,values,bits,mask,at47,at137,two,three,four,d2);
  if(!isprime(q) || q%3!=1,error("Need a prime norm"));
  while(Mod(a,q)^((q-1)/3)==1,a++);
  z=Mod(a,q)^((q-1)/3);
  rs=vector(3,i,lift(6*h*z^(i-1)));
  if(#Set(rs)!=3 || #select(r->((r^3-9*(x0+2))%q)!=0,rs),error("Wrong cubic roots"));
  values=apply(U->apply(r->lift(Mod(subst(U,x,r),q)/Mod(D,q)),rs),[U1,U2,U3,U4]);
  if(#select(r->r==0,concat(values)),error("Norm-one unit vanishes"));
  bits=apply(row->apply(r->(1-kronecker(r,q))/2,row),values);
  mask=apply(row->apply(t->(t+row[1])%2,row),bits);
  d2=h%2;
  two=select(j->mask[1][j+1]==d2 && mask[2][j+1]==d2,[0,1,2]);
  three=select(j->mask[3][j+1]==0,two);
  four=select(j->mask[4][j+1]==0,three);
  at47=orient(h,47,[0,1,2,3,4,5,6,7,8,9,10]);
  at137=orient(h,137,at47);
  [h,x0,q,at47,at137,bits,mask,two,three,four]
};
H0=[2,3,40,51,79,183,303,409,465,470,487,524,606,682,742,747,752,777,855,860,925,933,952,990];
prime_inputs=select(h->isprime(subst(F,x,24*h^3-2)),vector(1000,h,h));
if(H0!=prime_inputs,error("Incorrect complete prime-norm scan"));
RES=apply(use,H0);
for(j=1,#RES,if(RES[j][1]%2 && (RES[j][5]!=[0] || #RES[j][10]),error("Surviving odd-reference branch")));
if(!setsearch(Set(RES[1][10]),0),error("Exact even control was incorrectly excluded"));
print("{");
print("  \"unit_columns\": [\"absolute_norm\", \"dyadic_traces_degree_11_and_22\", \"dyadic_bit_for_even_h_odd_h0\"],");
print("  \"units\": ",UD,",");
print("  \"columns\": [\"h0\", \"X0\", \"prime_q\", \"orientations_after_47\", \"orientations_after_137\", \"unit_nonsquare_bits\", \"relative_parity_bits\", \"indices_matching_even_h_two_units\", \"indices_matching_even_h_three_units\", \"indices_matching_even_h_four_units\"],");
print("  \"rows\": ",RES);
print("}");
