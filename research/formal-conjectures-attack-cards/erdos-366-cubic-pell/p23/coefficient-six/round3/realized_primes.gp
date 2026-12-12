F=x^11-x^10-10*x^9+9*x^8+36*x^7-28*x^6-56*x^5+35*x^4+35*x^3-15*x^2-6*x+1;
for(h=1,1000, n=subst(F,x,24*h^3-2); if(isprime(n),print(h,"\t",n)));
