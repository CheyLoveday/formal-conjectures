# A cube endpoint cannot occur on a positive tripled Pell trace

Suppose $2N+1=4A^3-3A$ for a positive integer $N$ and an integer $A>1$. Oddness gives $A$ odd. Put $L=(A-1)/2$ and $H=L+1$. The triple-angle identity yields

$$N=L(4L+3)^2,\qquad N+1=H(4H-3)^2.$$

The hypotheses include every positive integral norm-one Pell orbit with actual index divisible by three. Cube the unit at one third of its index and take its real coordinate for $A$.

Choose either endpoint and write it as $T R^2$, where $T=L,R=4T+3$ on the left and $T=H,R=4T-3$ on the right. If $T R^2$ is a cube, $v_p(T)\equiv v_p(R)\pmod3$ for each prime. Thus $T=d u^3$ and $R=d v^3$ for one cube-free $d$ and positive $u,v$. The integer $d$ divides $R-4T=\pm3$, giving $d=1$ or 3.

For $d=3$, $v^3-4u^3=\pm1$. The positive-sign equation has only the integral solution $(v,u)=(1,0)$ by She, Lemma 8. Negating both variables deals with the other sign. For $d=1$, $v^3+4(-u)^3=3(\pm1)^3$. Győry, Hajdu and Saradha, Lemma 6, forces $|uv|\le1$. Positivity gives $u=v=1$ and $v^3-4u^3=-3$. This is the right orientation with $H=1$ and $N=0$, outside the domain. Consequently both endpoints of every positive tripled trace have a prime whose exponent is nonzero modulo three. This deduction needs no fullness assumptions. [She, Lemma 8](https://math.colgate.edu/~integers/z103/z103.pdf#page=5) · [Győry, Hajdu and Saradha, Lemma 6](https://math.unideb.hu/sites/default/files/inline-files/gyhsuj9.pdf#page=6)

## Bounded phase support on a single endpoint

If every prime whose exponent in $TR^2$ is nonzero modulo three belongs to a finite set $S$ with $3\in S$, factor $T=h u^3$ and $R=r v^3$ uniquely with cube-free $h,r$. Every prime outside $S$ divides at most one of $T$ and $R$ since $\gcd(T,R)\mid3$. Its exponent in that factor is divisible by three. Thus $h,r$ are both supported in $S$, and $r$ is odd. A prime outside $\{2,3\}$ has five possible assignments to these two cube-free coefficients. At 2 only $h$ can carry a nonzero exponent. At 3 write $e=v_3(T)$ and $f=v_3(R)$. If $e=f$, then $e\le1$. If $e\ne f$, their minimum is 1. The residue pairs $(e,f)\bmod3$ are consequently contained in

$$\{(0,0),(0,1),(1,0),(1,1),(1,2),(2,1)\}.$$

For each choice of $h,r$, solve $r v^3-4h u^3=3$ over the integers. Positive roots are left endpoints and negative roots recover the right orientation by simultaneous negation. The binomial is reducible over the rationals exactly when $4h/r$ is a rational cube. The allocation conditions then force $h=2r$. Here $r$ divides 3 for a solution, and $r(v^3-(2u)^3)=3$ has only small-coordinate candidates by the increasing gap between distinct cubes. In every remaining case a certified cubic Thue solve is finite. Every inverse recomputes both original endpoints and checks their exact full marks. This method leaves the other endpoint's prime support unrestricted.
