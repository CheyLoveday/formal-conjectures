\\ PARI/GP. Use the displayed integral model and its uniformizer w=-x/y.
k=y^3+y^2-6*y-7;
K=nfinit(k); t=Mod(y,k); E=ellinit([0,t,0,t^2-5,6-t^2],K);
P=[2,t+2]; R=[1-t,-t^2+t+4]; T=[-4*t^2+t+23,-15*t^2+3*t+86];
check(c,s)=if(!c,error(s));
check(ellisoncurve(E,P) && ellisoncurve(E,R) && ellisoncurve(E,T),"point on curve");
pr=idealprimedec(K,19)[1];
check(pr.e==3 && pr.f==1 && K.index==1,"19-power basis");
basis(a)=vector(3,i,polcoef(lift(a),i-1))~;
scaled(A)={my(B=ellmul(E,A,19));check(#B==2 && idealval(K,B[1],pr)<0 && idealval(K,B[2],pr)<0,"formal neighborhood");return(basis(-B[1]/(19*B[2])));}
M=matconcat([scaled(R),scaled(T),basis(1/(2*(t+2)))]);
check(valuation(denominator(M),19)==0,"integral directions");
print("scaled formal vectors and tangent (columns) = ",lift(Mod(M,19)));
print("determinant modulo 19 = ",lift(Mod(matdet(M),19)));
check(lift(Mod(matdet(M),19))==4,"determinant");
quit;
