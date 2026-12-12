\\ Run with gp -q -f -s 256M thue_review.gp
check(s, T, U, H, A) = {
  my(xx, yy, f, tnf, sols, out, xx0, yy0, h, u, q);
  if(abs(matdet(A)) != 1, error("det"));
  [xx,yy] = A*[x,1]~;
  f = subst(subst(subst(T,x,z),y,yy),z,xx);
  if(poldisc(f)!=3888*84824271791^3,error("discriminant"));
  if(poldegree(f)!=3 || !polisirreducible(f),error("polynomial"));
  tnf = thueinit(f,1);
  sols = thue(tnf,1);
  out = vector(#sols,i,
     [xx0,yy0]=A*Col(sols[i]);
     q = subst(subst(T,y,yy0),x,xx0);
     u = subst(subst(U,y,yy0),x,xx0);
     h = subst(subst(H,y,yy0),x,xx0);
     if(q!=1 || h<=0 || 6*h^3!=1+84824271791*u^2,error("inverse"));
     [sols[i], [xx0,yy0], h, u]
  );
  print([s,Vec(f),out]);
};
T0=x^3+105241032*x^2*y+43524*x*y^2-508945630740*y^3;
U0=x^3-43524*x*y^2-12*y^3;
H0=2418*x^2+2*x*y+35080344*y^2;
T4=151639937*x^3+178877004*x^2*y-1533226584*x*y^2-166972084*y^3;
U4=121*x^3-2868*x^2*y-1032*x*y^2+3220*y^3;
H4=159260*x^2-10126*x*y+532776*y^2;
check(0,T0,U0,H0,[1,0;1,1]);
check(4,T4,U4,H4,[0,1;-1,0]);
