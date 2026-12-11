# The opposite tangent and its denominators

Suppose $bv^3-au^3=1$ with all variables positive integers, and put $N=au^3$. The tangent to $bY^3-aX^3=Z^3$ at $(u:v:1)$ is $bv^2Y-au^2X=Z$. Its further intersection is

$$\left(-\frac{u(N+2)}{2N+1},-\frac{v(N-1)}{2N+1},1\right).$$

Substitution gives the line identity and

$$N(N+2)^3-(N+1)(N-1)^3=(2N+1)^3.$$

For $N\ge2$, simultaneous negation gives a positive rational pair on the opposite equation. Set $g=\gcd(2N+1,3)$ and $D=(2N+1)/g$. The integer $2N+1$ is coprime to both $N$ and $N+1$, hence to $a,b,u,v$. Subtracting twice either offset from $2N+1$ gives $-3$ or 3. Thus

$$\gcd(2N+1,N+2)=\gcd(2N+1,N-1)=g.$$

Each new cube root separately has reduced denominator $D$. In particular, each new endpoint has reduced denominator $D^3$ even after its coefficient is included. $D>1$ whenever $N\ge2$. For $N=1$, the second tangent coordinate is zero. This obstruction holds for all coefficient primes and either assignment of the original cube-free marks.

Clearing denominators yields $E_1-E_2=D^3$ for $E_1=N((N+2)/g)^3$ and $E_2=(N+1)((N-1)/g)^3$. All three positive terms exceed one for $N\ge2$. Both $E_i$ are coprime to $D$ and their difference is $D^3$, so the three terms are pairwise coprime. Normalizing any of them to one after a permutation leaves nonintegral terms.

Repeated tangents cannot repair the first pole. The opposite starting value evolves by $F(t)=(t+1)(t-1)^3/(2t+1)^3$. At a reduced fraction $t=X/Y$,

$$F(t)=\frac{(X+Y)(X-Y)^3}{Y(2X+Y)^3}.$$

For a prime $p\mid Y$ the numerator is a unit. At an odd $p$ the denominator retains exactly $v_p(Y)$, and at 2 its valuation cannot decrease. The initial nontrivial $D^3$ is odd. Hence every defined iterate has a nontrivial denominator, including compositions with the change of ordered sign $t\mapsto-1-t$. A pole at $t=-1/2$ would itself have denominator two, so it cannot be reached from the odd-pole family.
