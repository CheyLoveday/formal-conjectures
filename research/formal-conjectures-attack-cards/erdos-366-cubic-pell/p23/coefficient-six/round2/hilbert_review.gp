\\ Independent checks in the absolute degree-33 power basis.
\\ Run with `gp -q -f hilbert_review.gp`.
F = x^11-x^10-10*x^9+9*x^8+36*x^7-28*x^6-56*x^5+35*x^4+35*x^3-15*x^2-6*x+1;
K = 9^11*subst(F,x,x^3/9-2);
Q = subst(F,x,646);
D = 3*9^10;
A = [[-100,677,661,-4201,1335,4328,-2029,-1562,782,185,-93], [-53,351,440,-2082,270,2100,-653,-733,278,84,-35], [-60,418,366,-2588,1025,2587,-1448,-903,554,104,-66]];
B = [[1687,3505,-6776,-11981,7023,12339,-2211,-4771,-37,599,63], [716,799,-3840,-1789,5445,1209,-2771,-371,547,42,-34], [883,517,-6176,-772,12561,238,-10183,43,3387,-13,-386]];
if(!isprime(Q) || Q != 8163464078754032316632794368121,error("Incorrect prime"));
if(!polisirreducible(K) || poldegree(K)!=33 || pollead(K)!=1,error("Incorrect absolute field"));
C = factor(K*Mod(1,2));
if([poldegree(C[1,1]),poldegree(C[2,1])]!=[11,22] || C[,2]!=[1,1]~,error("Incorrect dyadic factors"));
roots = vector(3,i,lift(18*Mod(11,Q)^((i-1)*(Q-1)/3)));
if(length(Set(roots))!=3 || apply(a->lift(Mod(a,Q)^3),roots)!=[5832,5832,5832],error("Incorrect q factors"));
G4 = Mod(1,4)*K;
X4 = Mod(Mod(1,4)*x,G4);
use(T) = {
  my(alpha=(x^3-18)/9,g,unitnorm,u,fingerprint,dyadic,ta,room,local,trace,d,values,qbits);
  g=D*(subst(Polrev(T[1]),x,alpha)+x*subst(Polrev(T[2]),x,alpha)+x^2/3*subst(Polrev(T[3]),x,alpha));
  if(denominator(g)!=1,error("Failed to clear denominator"));
  unitnorm=polresultant(K,g)/D^33;
  if(unitnorm!=1,error("Element is not a unit of norm 1"));
  u=subst(g,x,X4)/Mod(D,4);
  fingerprint=liftall(u^(2^22-1)-1)/2;
  if(denominator(fingerprint)!=1,error("Dyadic numerator not divisible by two"));
  dyadic=vector(2,i,
    room=C[i,1];
    d=poldegree(room);
    ta=Mod(Mod(1,2)*x,room);
    local=subst(fingerprint,x,ta)/ta;
    trace=liftall(sum(j=0,d-1,local^(2^j)));
    if(poldegree(trace)>0,error("Trace must be constant"));
    polcoef(trace,0)
  );
  values=apply(a->lift(Mod(subst(g,x,a),Q)/Mod(D,Q)),roots);
  qbits=apply(a->(1-kronecker(a,Q))/2,values);
  if(#select(w->w==0,values),error("Unit wrongly vanishes at q"));
  [unitnorm,dyadic,values,qbits]
};
out=apply(use,[A,B]);
if((vecsum(out[1][2])%2)!=1 || (vecsum(out[2][2])%2)!=1,error("Wrong total dyadic trace"));
if(out[1][4]!=[1,1,0] || out[2][4]!=[1,0,1],error("Wrong q fingerprints"));
print("{");
print("  \"q\": ",Q,",");
print("  \"gamma_roots\": ", roots,",");
print("  \"columns\": [\"norm\", \"dyadic_trace_by_degree\", \"unit_residues_at_q\", \"nonsquare_bits_at_q\"],");
print("  \"unit_rows\": ",out);
print("}");
