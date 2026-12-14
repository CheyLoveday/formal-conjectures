# Perfect cube upper endpoints at least degrees

Suppose the least successful odd degree $M$ has a perfect cube upper endpoint. Its required set contains no new primes because every newly required prime would have terminal depth four. Hence $M$ is the squarefree product of initial defects.

For a lower-owned $p\mid M$, every prime of $Q_p(S)$ was absent initially, so none divides $M$. Its final depth is twice its connector depth. Thus $Q_p(S)$ must be a cube. For an upper-owned $p\ge5$ the same argument gives that $Q_p(S)/p$ must be a cube, since $p$ has exact connector depth one.

For $p=7,13,19,31,37$, write $F(X)=Q_p(X/2)$ and take the polynomial part $g$ of its cube root at infinity. The [comparison](cube_comparison.json) gives $Dg$ integral, with constant nonzero modulo 3 and all other coefficients and $D$ zero modulo 3. Every $g(X)$ is at least $1/D$ from an integer. The shifted cubic inequalities place the real cube root within $1/D$ of $g(X)$ for $X\ge6,6,6,22,159$ respectively. The finite remainders are checked by exact cube tests. The [GP cross-check](cube_independent.gp) reconstructs each series and checks every finite case. This excludes all five lower-owner branches.

For degree five use $\epsilon=(1+\sqrt5)/2$. The [Minkowski bound](https://ocw.mit.edu/courses/18-785-number-theory-i-fall-2021/mit18_785f21_lec14.pdf#page=6) is $\sqrt5/2<2$, giving class number one. There is no unit strictly between 1 and $\epsilon$, since its integral trace would be in $(0,1)$ or $(2,\sqrt5)$. Powers of $\epsilon$ and the sign thus give every unit.

When $Q_5(S)$ is a cube take $\alpha=(4S-1+\sqrt5)/2$ of that norm. A common prime of the conjugates lies above 5 and would force $v_5(Q_5(S))=1$, impossible. Therefore $\alpha=\epsilon^j(x+y\epsilon)^3$ for $j=0,1,2$, with $\epsilon$-coefficient one. If instead $5\mid H$ and $Q_5(S)/5$ is a cube, use $\beta=(1+b\sqrt5)/2$, where $b=(4S-1)/5$. Its norm is $-Q_5(S)/5$ and the conjugate ideals are coprime by trace one. The unit decomposition gives three trace-one cubics. The [six complete Thue solves](cube_degree_five.json), with inverse checks and changed bases, exclude degree five in both orientations. The [separate degree-three check](low-degree.md) covers a final lower-owned 3-step with a perfect cube upper endpoint.

## Coverage of the original question

For any hypothesised least witness, absorb the 2-part of its fundamental degree into the base, then use the odd-degree analysis. If the fundamental degree is even, its upper endpoint is a square $x^2$ and needs $x$ powerful. For even $x$ the two coprime odd neighbours $x-1,x+1$ must both be powerful. For odd $x$ only their odd parts need that mark, since the combined 2-depth of $x^2-1$ is already at least three. This separates the exact transfer from the even-centred E364 triple case.

The endpoint exclusion through primes 19 remains valid without any degree assumption. Index one still includes arbitrary pairs of larger coefficients. At positive odd degrees the closure criterion is exact, but no universal proof of a new depth-one connector prime follows from the subset count or these pure cube exclusions. The basis with $H=6h^3$ still has unbounded lower squareclass $23b$ for $b>1000$. Thus neither an ordered witness nor a complete global exclusion is known from these rounds.

## A count for fixed lower squareclass

For fixed $B>0$ squarefree and odd $m$, take $H=1+Bu^2$. The [same sieve](../round3/argument.md) gives $O_{B,m}(Y/(\log(2Y))^{\tau(m)})$ inputs $u\le Y$ whose upper lift is cube-full. Use the polynomial $1+Bu^2$ and all composed upper rank polynomials. The former is irreducible. In the real cyclotomic field of a rank $d>1$ the corresponding $H_0=(2-\zeta_d-\zeta_d^{-1})/4$ lies in $(0,1)$ at the chosen real embedding. Thus $(H_0-1)/B$ is not a square there. Adjoining $u$ doubles the degree, proving irreducibility of each composition. The simple roots are disjoint away from finitely many primes. A root at depth one gives final upper depth one for the factor $H$, or two for a rank factor, at primes away from $m$. The sieve has exactly $\tau(m)$ factors. Its constant depends on the fixed degree.

The [complete final-step analysis](low-degree.md) rules out **any trace degree divisible by 3 or 5** when the final upper endpoint is a perfect cube. This uses neither leastness nor a lower defect at that prime.
