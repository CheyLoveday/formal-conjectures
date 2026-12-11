# The private quadratic factor beside a perfect cube

On the right-cube branch $N+1=t^3$, factor $N=(t-1)(t^2+t+1)$. On the left-cube branch $N=t^3$, factor $N+1=(t+1)(t^2-t+1)$. Every prime other than 3 dividing the quadratic factor is 1 modulo 3, by the order of $t$ or $-t$ in the residue field. At 3 the quadratic has valuation zero or one. The gcd with the linear factor divides 3.

If the quadratic factor has no prime other than 3 at an exponent nonzero modulo three, it equals $y^3$ or $3y^3$. She's Lemmas 2–3 determine all such integers. On the right-cube branch the positive source $t=18$ yields $N=17\cdot7^3$, and the other positive candidate $t=1$ yields $N=0$. On the left-cube branch $t=1,2,19$ gives $N+1=2,9,20\cdot7^3$ respectively, each failing the cube-full requirement. This excludes every such phase pattern at all heights, with no condition on the other factor. In particular, $N=p^2 u^3$, $N+1=v^3$ is impossible for every prime $p\equiv2\pmod3$ even though the affine coefficient curve has points with both coordinates nonzero over every $\mathbb Z_\ell$. [She, Lemmas 2–4](https://math.colgate.edu/~integers/z103/z103.pdf#page=2)

## Marked split primes

Write the quadratic as $m^2-m+1$ with $m=t$ for the left cube and $m=-t$ for the right cube. In the Euclidean domain $\mathbb Z[\omega]$, $\omega^2+\omega+1=0$, this is the norm of $z=m+\omega$. Since $z-\bar z=\omega-\omega^2$ has norm 3, none of the split prime pairs divides both $z$ and $\bar z$. A specified split prime has five phase states: absent from the coefficient, or exponent one or two on one of its two conjugates. The factor $1-\omega$ occurs at most once. At all remaining primes the exponents in $z$ are multiples of three under the stated hypothesis. The units modulo cubes have representatives $1,\omega,\omega^2$.

Thus $z=(r+c\omega)(x+y\omega)^3$ for one coefficient built from the marked primes, unit and ramification. Its second coordinate is exactly one, yielding

$$c x^3+3(r-c)x^2 y-3rxy^2+c y^3=1.$$

With a marked split prime this binary cubic has no rational projective zero. A zero would make $(r+c\omega)(x+y\omega)^3$ rational, forcing equal conjugate valuations although the selected split prime has a nonzero valuation difference modulo three. For the six split-free coefficients, direct substitution yields a content obstruction, an explicitly split form $(x+y)(2x-y)(x-2y)$ or an irreducible cubic. Exact reconstruction of $z$, its norm and both endpoint factorizations tests each candidate. The factorization at all primes in the linear factor is unrestricted.

For the split primes $7,13,19,31$, the enumeration covers 3,750 oriented/ramified/unit coefficients. PARI/GP's certified Thue solve handled 3,124 forms, with the remaining forms eliminated by content or the linear factorization. The 126 signed roots yield 21 distinct indices $m\ge1$ after the symmetry $m\leftrightarrow1-m$. The largest is 4,625. An independent integer scan through 10,000 recovers the same 21 indices. All 40 positive ordered endpoint candidates fail an original fullness condition. Consequently a cube-endpoint witness requires a private-quadratic prime $p\equiv1\pmod3$ of exponent nonzero modulo three with $p\ge37$.

## Independent Mordell comparison

For $m^2-m+1=h y^3$ with canonical cube-free $h$, set $X=4hy$ and $Y=4h(2m-1)$. Then $Y^2=X^3-48h^2$. Recover $m\ge1$ and $y>0$ exactly when $X/(4h)$ is a positive integer and $Y/(4h)$ is a positive odd integer. Scanning all 381 cube-free $h\le456$ against the complete negative Bennett–Ghadermarzi tables returns 23 positive values of $m$. This inverse permits every prime in $h$. The 44 distinct ordered positive endpoint tests give a deficient prime in each case. For example, $(m,h,y)=(362,381,7)$ has $m^2-m+1=381\cdot7^3$ and tests both orientations. Thus $h\ge457$ for the private quadratic factor beside any cube in an Erdős #366 witness. [Mordell tables](https://personal.math.ubc.ca/~bennett/BeGa-data.html) · [Bennett and Ghadermarzi](https://doi.org/10.1112/S1461157015000182)

The two all-height inverses agree on the entire intersection of their domains. They return the same 11 pairs $(m,h)$ there.
