# Checking the stronger input for composite odd exponents

This is a check of [Iulian Robert Andrei's Theorem F, 5 December 2026](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/6cfe6aa39dddbcd1bbe9e44a818a4f6c424bc8a7/README.md#L41-L95). We only need the lower exponent, so we do not use the numerical constants in that source. Write $r=ab$ for odd $r$ with $a,b>1$. We use $a$ for the source's factor $k$ to reserve $k$ for the number of consecutive integers.

## Divisibility

Put
$$
S(y)=\int_0^1(1-yt^a)^{r-1}\,dt,\quad
R(z)=\int_0^1(1-zt^r)^{b-1}\,dt,\quad
G(x)=xS(x^a)/S(1),\quad P(z)=z(R(z)/R(1))^r.
$$

Both normalizing values are positive. Integrating the binomial expansions gives $G'(x)=(1-x^a)^{r-1}/S(1)$ and $R+rzR'=(1-z)^{b-1}$. Thus $P(1)=1$ and $P'$ vanishes at $1$ to order $b-1$. Take positive integers $c_S,c_R$ clearing the respective denominators. Set $A=c_S S(1)$, $B=c_R R(1)$, and take large positive integers $x$ divisible by $AB$.

* $G=G(x)$ is an integer divisible by $B$, so $z=1-G^a\equiv1\bmod B$ and $m=R(z)/R(1)$ is an integer. Both $G,m$ are positive for large $x$ by the even exponents in their defining integrals. Let $n=(G^a-1)m^r$.
* The integer polynomial $B^r(1-P(z))$ is divisible in $\mathbb Z[z]$ by the monic $(z-1)^b$. Evaluate at $z=1-G^a$ to get $G^r\mid B^r(n+1)$, so $(G/B)^r\mid n+1$.
* At an $a$th root of unity $\zeta$, $G(\zeta)=\zeta$ and $G^a-1$ vanishes to order exactly $r$ by the derivative formula. Other zeros are simple. Thus
$$
U(x)=A^a\frac{G(x)^a-1}{(x^a-1)^r}
$$
is an integer polynomial by monic division, squarefree over the rationals and coprime to $x^a-1$. Its degree is $a(a-1)(r-1)>0$. Since $\gcd(A,x^a-1)=1$, the factor $(x^a-1)^r$ divides $G^a-1$.

By Schur there are infinitely many primes $\ell$ dividing a nonzero value of $U$. Exclude divisors of $AB$, the leading coefficient, discriminant and resultant with $x^a-1$. A root modulo $\ell$ is then simple and avoids $x^a=1$. Lift it to a root modulo $\ell^r$ and impose $x\equiv0\bmod AB$ by the Chinese remainder theorem, choosing $AB\ell^r\le x<2AB\ell^r$. Then $\ell^r\mid G^a-1$ and $\ell$ is coprime to $x^a-1$. It follows that $(\ell(x^a-1)m)^r\mid n$. These divisibilities give actual full parts on consecutive integers.

## Exponents

Write $g=\deg G=1+a(r-1)$. Then $\deg m=(r-a)g$ and $\deg n=D=ag(1+r(b-1))=(r^2-a(r-1))g$. Since $\ell^r\asymp x$, the guaranteed product of the two powers is of order
$$
x^{1+r(a+(r-a+1)g)}=x^{(rD-1)/(r-1)}.
$$
As $n\asymp x^D$, this verifies the pair exponent $r/(r-1)-1/((r-1)D)$. The two odd-power divisibilities in the [main comparison](README.md) then give the three-site exponents there. This argument uses no abc. The upper comparison in that report does.

For $r=9$ and $a=3$, [check.py](check.py) independently computes $G$ from the integral and $m=(5z^2-19z+95)/81$. It checks both original divisibilities and their images under the three-site lift on all four [source samples](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/6cfe6aa39dddbcd1bbe9e44a818a4f6c424bc8a7/verification/composite-r/instance_r9.txt). The finite checks need no primality assertion for the supplied parameters.
