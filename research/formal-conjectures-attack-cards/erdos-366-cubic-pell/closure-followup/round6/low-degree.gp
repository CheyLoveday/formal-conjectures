{
my(P3=x^3-4, P5=x^3-3*x^2+15*x-5, P5ram=x^3-15*x^2+15*x-25,
   fixed3, unram5, ram5, unram_inverse, ram_inverse, cubics=[P3,P5,P5ram]);
if(!vecmin(vector(#cubics,i,polisirreducible(cubics[i]))), error("reducible Thue form"));
fixed3=vector(2,i,vecsort(thue(thueinit(P3,1),-(2*i-1))));
unram5=vecsort(thue(thueinit(P5,1),8));
ram5=vecsort(thue(thueinit(P5ram,1),-8));
if(fixed3!=[[[-1,0]],[[1,1]]] || unram5!=[[-1,-3],[1,1],[2,0]] || ram5!=[[-2,0]],
   error("unexpected complete solution set"));
for(i=1,2,my(z=fixed3[i][1][1],h=fixed3[i][1][2]); if(z^3-4*h^3 != -(2*i-1), error("triple inverse")));
unram_inverse=vector(#unram5,i,my(a=unram5[i][1],b=unram5[i][2],
  C=a^3+15*a*b^2,D=3*a^2*b+5*b^3,t=(-C+5*D)/8,S=(t+1)/4,y=(5*b^2-a^2)/4);
  if((a-b)%2 || C-D!=8 || denominator(S)!=1 || denominator(y)!=1 || 4*S^2-2*S-1!=y^3,error("quintic inverse"));
  [a,b,S,y]);
ram_inverse=vector(#ram5,i,my(a=ram5[i][1],b=ram5[i][2],
  C=a^3+15*a*b^2,D=3*a^2*b+5*b^3,t=5*(C-D)/8,S=(t+1)/4,y=(a^2-5*b^2)/4);
  if((a-b)%2 || -C+5*D!=8 || denominator(S)!=1 || denominator(y)!=1 || 4*S^2-2*S-1!=5*y^3,error("ramified quintic inverse"));
  [a,b,S,y]);
print([fixed3,unram_inverse,ram_inverse]);
}
