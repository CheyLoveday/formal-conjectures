from sage.all import *
for A,s in [(16,9),(16,25),(81,4),(81,25),(2**4*3**4,25),(2**5,9),(2**4,3**2),(2**5*3**4,5**2)]:
 d=QQ(A)/QQ(s*s)
 E=EllipticCurve(QQ,[0,0,0,-4*d,0])
 print('CASE',A,s,'d=',d,'disc=',E.discriminant())
 print('torsion',E.torsion_points())
 try:
  print('rank bound',E.rank_bound(),'analytic rank',E.analytic_rank())
 except Exception as e: print('rank error',repr(e))
 try:
  print('gens',E.gens())
 except Exception as e: print('gens error',repr(e))
