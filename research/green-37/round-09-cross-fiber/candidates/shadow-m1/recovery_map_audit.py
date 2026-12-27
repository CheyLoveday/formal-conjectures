#!/usr/bin/env python3
"""Expose and repair the missing output-inverse maps in m4/m5.

Y=alpha_r Z+beta_r W with alpha_r,beta_r nonzero, so any two of Z,W,Y
determine the third.  Likewise any two of T,S,Y determine the third.
"""
import importlib.util

def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
    return m

m4=load('m4_published','../../smy69ddkf/m4/two_base_certificate.py')
y,w,z,t,s=m4.bit(m4.Y),m4.bit(m4.W),m4.bit(m4.Z),m4.bit(m4.T),m4.bit(m4.S)
assert (m4.H(y|w),m4.H(z|y|w)) == (70,75)
assert (m4.H(y|s),m4.H(t|y|s)) == (70,75)
print('PUBLISHED M4 DETERMINISM GAP: H(YW)=70/30 != H(ZYW)=75/30;')
print('and H(YS)=70/30 != H(TYS)=75/30, although the inverse maps force equality.')

m5=load('m5_published','../../smy69ddkf/m5/variational_certificate.py')
for name,tab,diff in [('tau=0',m5.H0,20),('tau=1/4',m5.H1,17)]:
    assert m5.H(tab,z|y|w)-m5.H(tab,y|w) == diff
    assert m5.H(tab,t|y|s)-m5.H(tab,y|s) == diff
    print('PUBLISHED M5 DETERMINISM GAP',name,f'difference={diff}/120 on both pairs')

import m4_corrected_replay as fixed
assert len(fixed.RANK)==51
assert fixed.closure(y|w)==fixed.closure(z|y|w)
assert fixed.closure(y|s)==fixed.closure(t|y|s)
assert fixed.H(y|w)==fixed.H(z|y|w)==75
assert fixed.H(y|s)==fixed.H(t|y|s)==75
print('CORRECTED M4: 51 closed classes; both determinism equalities hold at 75/30.')
print('Run m4_corrected_replay.py and m5_corrected_driver.py for all repaired rows.')
