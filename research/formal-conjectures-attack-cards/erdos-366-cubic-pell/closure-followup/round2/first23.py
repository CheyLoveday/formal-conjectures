"""Construct and check a degree-23 depth-two countercontrol."""
from math import prod
import json
from screen import trace, testprime

def Q(s, n):
    a,b=1,2*s
    for _ in range(2,12):
        a,b=b,(2*s*b-a)%n
    return (b-a)%n

def Qh(h,n):
    return Q((12*h**3-1)%n,n)

def exact_residue(q, exponent):
    h=next(h for h in range(1,q) if Qh(h,q)==0)
    lifts=[h]
    for k in range(1,exponent):
        new=[h+i*q**k for i in range(q) if Qh(h+i*q**k,q**(k+1))==0]
        assert len(new)==1
        h,=new
        lifts.append(h)
    h=next(h+i*q**exponent for i in range(q) if Qh(h+i*q**exponent,q**(exponent+1)))
    return h,lifts

def crt(rows):
    a,m=0,1
    for residue, modulus in rows:
        a+=m*((residue-a)*pow(m,-1,modulus)%modulus)
        m*=modulus
    assert 0<a<m
    return a,m

def main():
    small=(2,3,5,7,11,13,17,19)
    a, lifts47 = exact_residue(47,2)
    b, lifts137 = exact_residue(137,1)
    c = next(h for h in range(1,29**2) if (6*h**3-1)%29==0 and (6*h**3-1)%(29**2)!=0)
    h,step=crt([(0,prod(small)),(3,23**2),(c,29**2),(a,47**3),(b,137**2)])
    H=6*h**3
    S=2*H-1
    assert all(H%q**3==0 and (H-1)%q for q in small)
    assert H%6==0 and h%6==0
    assert all((H-1)%q==0 and (H-1)%(q*q) for q in (23,29))
    assert H%9==0 and Q(S,9)==4
    residues={}
    for q,e in ((47,2),(137,1)):
        assert testprime(q) and q%46 in (1,45) and q%9 not in (1,8)
        assert (S*S-1)%q != 0
        assert Q(S,q**e)==0 and Q(S,q**(e+1))!=0
        assert trace(S,23,q**(2*e))==q**(2*e)-1
        assert trace(S,23,q**(2*e+1))!=q**(2*e+1)-1
        residues[q]={"connector_depth":e,"connector_mod_next":Q(S,q**(e+1)),
                     "upper_half_mod_next":(trace(S,23,q**(2*e+1))+1)*pow(2,-1,q**(2*e+1))%q**(2*e+1)}
    assert trace(S,23,29)==1
    assert trace(S,23,29**2)!=1
    print(json.dumps(dict(h=h,progression_period=step,H=H,S=S,lifts_47=lifts47,lifts_137=lifts137,
                          first_defect=23,other_inherited_defect=29,
                          mod_9=Q(S,9),rank23_valuations=residues),indent=2))

if __name__=="__main__":
    main()
