\\ All integral solutions with right-hand side one, including the axis.
forms=[x^3+105241032*x^2+43524*x-508945630740,151639937*x^3+178877004*x^2-1533226584*x-166972084];
B=84824271791;
{
for(i=1,2,
  P=forms[i];
  if(!polisirreducible(P) || poldisc(P)!=3888*B^3, error("unexpected cubic"));
  sols=thue(thueinit(P,1),1);
  print([Vec(P),sols]);
);
}
