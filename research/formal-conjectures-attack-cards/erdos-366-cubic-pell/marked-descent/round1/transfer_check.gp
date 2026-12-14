default(recover,0);
default(nbthreads,1);

record(h,fac,exponents,d47,d137)={
  my(H=6*h^3,L=H-1,S=2*H-1,Q=polchebyshev(11,2,S)-polchebyshev(10,2,S),
     Qneg=polchebyshev(11,2,-S)-polchebyshev(10,2,-S), top=(polchebyshev(23,1,S)+1)/2,
     output);
  if(h%6 || valuation(L,23)!=1, error("wrong coefficient-six source"));
  if(#fac!=#exponents || prod(j=1,#fac,fac[j]^exponents[j])!=L ||
      !vecmin(vector(#fac,j,isprime(fac[j]))), error("uncertified lower factorisation"));
  if(H*Q^2!=top || L*Qneg^2!=top-1 ||
      gcd(H*L,Q)!=1 || gcd(L,Qneg)!=23 ||
      valuation(Qneg,23)!=1 || Q%9!=4, error("wrong lift or transfer"));
  if(!isprime(47) || !isprime(137) || valuation(Q,47)!=d47 ||
      valuation(Q,137)!=d137, error("wrong private depth"));
  output=vector(#fac,j,[fac[j],exponents[j],exponents[j]+2*valuation(Qneg,fac[j])]);
  print([h,H,L,output,[[47,d47,2*d47],[137,d137,2*d137]],Q%9]);
};

record(6543204,[7,23,388234843,3841529803],[2,1,1,1],2,0);
record(7983627804498836910420,[23,29,337,2311,95744413,32570632423734402715537,1884763158075071746529229191],[1,1,1,1,1,1,1],2,1);
quit;
