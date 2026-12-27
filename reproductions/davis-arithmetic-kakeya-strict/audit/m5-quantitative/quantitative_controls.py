#!/usr/bin/env python3
"""Independent exact controls for gap.md; never imports or runs gap_check.py.

All numerical comparisons use Fraction or integers. SymPy is used only for
exact polynomial/rational-function identities, with no floating-point evalf.
"""
from fractions import Fraction as F
import sympy as sp

checks = []
def ok(name, condition):
    if not condition:
        raise AssertionError(name)
    checks.append(name)
    print("PASS", name)

def cubic(x):
    return x**3 - 4*x + 2

# The root enclosure used by gap.md, proved by signs and monotonicity.
lo, hi = F(1675, 1000), F(1676, 1000)
ok("cubic(1.675)<0", cubic(lo) < 0)
ok("cubic(1.676)>0", cubic(hi) > 0)
ok("cubic is increasing on [1.675,1.676]", 3*lo**2-4 > 0)
a, f, r = sp.symbols("alpha f rho", nonzero=True)
p = a**3 - 4*a + 2

# b=a/alpha agrees with the expression in strict.md (7).
b_root = 1 + 1/(a-1) - a
b_ratio = (2*a-2)/a
ok("b identity modulo cubic", sp.rem(sp.together((b_root-b_ratio)*a*(a-1)).as_numer_denom()[0], p, a) == 0)

# Exact rational interval bounds. On the enclosure A0 and B1 are monotone.
A0 = (3 + 2*a/(a-1))/(a-1)
B1 = a**2/(a-1)**2
A0_at = lambda x: F(5,1)/(x-1) + F(2,1)/(x-1)**2
B1_at = lambda x: (x/(x-1))**2
b_at = lambda x: 2 - 2/x
ok("A0<12", A0_at(lo) < 12)
ok("B1>6", B1_at(hi) > 6)
ok("0.80<b<0.81", b_at(lo) > F(80,100) and b_at(hi) < F(81,100))
ok("f coefficient in (B) is <4", 1 + F(2,1)/(lo-1) < 4)
ok("4*alpha<7", 4*hi < 7)
ok("rho<=3e follows from displayed crude bounds", F(12+1,6-1) < 3)

# Reproduce the second-cut upper bound from z_* and the defining inequality.
z = (1 + 2*f - a*r)/(a-1)
g = a-f
upper = (a*(1+z) - 3*g + 2)/(a-1)
claimed = a + A0*f - B1*r
diff = sp.together(upper-claimed)
num, den = sp.fraction(diff)
ok("second-cut identity modulo cubic", sp.rem(sp.expand(num), p, a) == 0)

# b_*<=0.81 under the outer input condition (e<=10^-6/30 suffices).
b_hi = b_at(hi)
e_outer_max_loose = F(1,30)*F(1,10**6)
ok("b_*<=0.81", b_hi + 4*e_outer_max_loose < F(81,100))

# Inner deficit: (4 alpha+15)/b_* < 30 since b_*>b>0.80.
ok("inner deficit factor <30", (4*hi+15)/F(80,100) < 30)

# The 0.043 sumset budget, with Delta=10^-3, b_*<=0.81,
# e<=tau/30, tau<=10^-6, alpha<1.676.
Delta = F(1,1000)
tau_max = F(1,10**6)
extra = 4*hi*(tau_max/30) + F(81,100)*(50*Delta + 2141*tau_max)
ok("sumset excess <0.043", extra < F(43,1000))
print("  exact excess upper bound =", extra, "=", format(float(extra), ".12g"))

# The lower-U budget: 32 b_* tau + 23e <34 tau.
ok("U lower-loss budget <34 tau", 32*F(81,100) + F(23,30) < 34)

# Telescoping: 1700 increments of Delta would exceed the possible range.
ok("telescoping range", 1700*Delta == F(17,10) and hi + 200*tau_max < F(17,10))

# Exact big-integer budgets for one lifting step and all six applications.
C = 35*30*200**1699
ok("one-step amplification <10^3920", C < 10**3920)
# Only the inputs to steps 0,...,5 need the section-3 hypothesis.
ok("sixth input condition: 30*200^1699*10^6 < 10^4400",
   30*200**1699*10**6 < 10**4400)
# In contrast, the post-sixth deficit 10^-480 would NOT permit a seventh step.
ok("post-sixth deficit would fail another input condition",
   30*200**1699*10**6 > 10**480)

# Final interpolation contradiction, including the 5*10^-480 term.
margin_lo = 12 - 7*hi - 6*F(43,1000) - 5*F(1,10**480)
ok("final strict interpolation margin >0", margin_lo > 0)
print("  final margin lower bound = 1/100 - 5/10^480")

# Simple coefficient accounting in section 2.
ok("BSG walk exponent", (1-2) + 2*(1-4) == 3-10)
ok("translation CS loss", 2*35+97 == 167)
ok("L_i-K' loss", 167+10+35 == 212)
ok("expansion loss", 212+2 == 214)
ok("ten-step final loss", 10*214+1 == 2141)

print("TOTAL", len(checks), "exact controls passed")
