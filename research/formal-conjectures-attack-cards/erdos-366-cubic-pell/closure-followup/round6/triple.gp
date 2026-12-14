P=x^3-4;
if(!polisirreducible(P),error("expected irreducible form"));
T=thueinit(P,1);
s1=thue(T,-1);
s3=thue(T,-3);
if(s1!=[[-1,0]]||s3!=[[1,1]],error("unexpected solution list"));
print([s1,s3]);
quit;
