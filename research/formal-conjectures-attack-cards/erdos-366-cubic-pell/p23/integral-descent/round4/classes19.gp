\\ Independent count of cubic forms, without class group heuristics.
\\ gp -q -f -s 256M classes19.gp > classes19.json
classes(P)={
  my(rows=List(), summaries=List());
  for(bmask=0,2^#P-1,
    my(B=prod(i=1,#P,if(bittest(bmask,i-1),P[i],1)));
    my(K=bnfinit(y^2+B));
    if(bnfcertify(K)!=1,error("class certificate"));
    if(K.disc != if(B%4==3,-B,-4*B),error("discriminant"));
    my(indices=select(i->K.cyc[i]%3==0,[1..#K.cyc]));
    my(torsion=3^#indices, mult=K.tu[1]/2);
    if(mult!=if(B==1,2,if(B==3,3,1)),error("units"));
    my(split=List(), vectors=List());
    for(i=1,#P,
      my(q=P[i],pr=idealprimedec(K,q));
      if(#pr!=2,next);
      if(B%q==0,error("ramified"));
      my(vp=bnfisprincipal(K,pr[1],0),vm=bnfisprincipal(K,pr[2],0));
      for(k=1,#K.cyc,if((vp[k]+vm[k])%K.cyc[k],error("conjugate")));
      listput(split,q);
      listput(vectors,vector(#indices,k,vp[indices[k]]%3));
    );
    my(count=0,forms=0);
    for(smask=0,2^#split-1,
      my(J=select(i->bittest(smask,i-1),[1..#split]));
      my(signs=2^#J, hits=0);
      \\ Exponents 1 or 2 permute the two choices of sign modulo 3.
      for(mask=0,signs-1,
        my(v=vector(#indices));
        for(k=1,#J,v+=(1-2*bittest(mask,k-1))*vectors[J[k]]);
        if(v%3==vector(#indices),hits++);
      );
      my(total=hits*torsion*mult);
      for(mask=0,signs-1,
        my(C=prod(k=1,#J,split[J[k]]^(1+bittest(mask,k-1))));
        if(C%2==1,
          listput(rows,[B,C,0,C,signs,hits,total]);
          count++; forms+=total;
        );
        if(B%8==7,
          my(c=if(C%2==1,4*C,C/2));
          listput(rows,[B,c,1,C,signs,hits,total]);
          count++; forms+=total;
        );
      );
    );
    listput(summaries,[B,K.no,torsion,mult,Vec(split),count,forms]);
  );
  print("{\"primes\":",P,",");
  print("\"fields\":",vecsort(Vec(summaries),1),",");
  print("\"rows\":[");
  my(out=vecsort(Vec(rows),[1,2,3]));
  for(i=1,#out,print(out[i],if(i<#out,",","")));
  print("]}");
};
classes([2,3,5,7,11,13,17,19]);
