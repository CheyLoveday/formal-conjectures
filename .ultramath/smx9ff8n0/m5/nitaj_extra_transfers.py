#!/usr/bin/env python3
"""Two additional explicitly displayed Martin--Miao transfers on Nitaj's seed."""
import math,sys
from sympy import factorint,isprime
sys.set_int_max_str_digits(0)
a=271**3
b=2**3*3**5*73**3
c=919**3
d=b-a
assert a+b==c and b>a and math.gcd(a,b)==1

def report(name,legs):
    print(name,'leg_digits',[len(str(x)) for x in legs])
    for i,x in enumerate(legs):
        f=factorint(x,limit=1000000)
        bad=[(int(p),int(e)) for p,e in f.items() if e<4 and isprime(p)]
        print('LEG',i,'bad_primes',bad,'factors_limited',f)

A=a**3*(a+2*b);B=c**3*d;C=b**3*(2*a+b)
assert A+B==C
print('CUBIC_IDENTITY_EXACT',A+B==C,'gcd_A_B',math.gcd(A,B),'A_eq_B',A==B)
report('cubic a^3(a+2b)+c^3(b-a)=b^3(2a+b)',(A,B,C))
assert A%53==0 and A%(53**2)!=0
assert B%2267==0 and B%(2267**2)!=0
print('CUBIC_SCOPED_REJECT exact bad primes 53^1|A and 2267^1|B')

A5=27*c**5*d
B5=a**3*(3*a+5*b)**2*(3*a+2*b)
C5=b**3*(5*a+3*b)**2*(2*a+3*b)
assert A5+B5==C5
print('DEGREE5_IDENTITY_EXACT',A5+B5==C5,'gcd_A5_B5',math.gcd(A5,B5),'A5_eq_B5',A5==B5)
report('degree5 27c^5(b-a)+a^3(3a+5b)^2(3a+2b)=b^3(5a+3b)^2(2a+3b)',(A5,B5,C5))
assert math.gcd(A5,B5)==27
assert A5%27==0 and A5%81!=0
print('DEGREE5_SCOPED_REJECT gcd=27; additionally 3^3||A5')
print('DONE no witness in these two specific instances')
