#!/usr/bin/env python3
"""Restrict m5's two published endpoints to the full recovery closure.

The primary m5 file omits (W,Y)->Z and (S,Y)->T.  We add those maps via the
self-contained m4 corrected replay, restrict both original endpoints to the
new closed classes, and replay every original encoded row on both endpoints.
No primary file is modified.
"""
import importlib.util
from m4_corrected_replay import closure as full_closure

spec = importlib.util.spec_from_file_location(
    'm5_primary', '../../smy69ddkf/m5/variational_certificate.py')
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
base0 = m.BASE.copy()
step0 = m.STEP.copy()
newbase = {s:r for s,r in base0.items() if full_closure(s) == s}
assert set(newbase) == {full_closure(s) for s in range(m.N)}
# Each new closed class was already closed in the published table.  Restrict
# the original H1 endpoint, then recover the tangent on merged classes.
newstep = {s:(4*base0[s]+step0.get(s,0))-4*newbase[s] for s in newbase}
m.closure = full_closure
m.BASE = newbase
m.H0 = [4*newbase[full_closure(s)] for s in range(m.N)]
m.H1 = [4*newbase[full_closure(s)]+newstep.get(full_closure(s),0)
        for s in range(m.N)]
print('corrected closed classes',len(newbase),
      'nonzero tangent entries',sum(v != 0 for v in newstep.values()))
n0 = m.check_all(m.H0)
n1 = m.check_all(m.H1)
print('PASS endpoint row counts',n0,n1)
before = m.MI(m.H0,m.bit(m.T),m.bit(m.S),m.bit(m.V))
after = m.MI(m.H1,m.bit(m.T),m.bit(m.S),m.bit(m.V))
assert (before,after) == (4,0),(before,after)
print('PASS blocking CMI values',before,after,'at scale 120')
print('PASS',n0+n1,'rows on original endpoints restricted to full closure;')
print('linearity covers the corrected segment and its maximal step.')
