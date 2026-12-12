# Two integral cubics cover every possible lift

Put $B=84824271791=7\cdot23\cdot526858831$ and $b_0=B/23$. Consider
$$
6h^3=1+B u^2,\qquad h\in\mathbb Z_{>0},\quad u\in\mathbb Z.
$$
The original lower requirement on this squareclass is $b_0\mid u$ because a prime of $b_0$ cannot divide the lower connector at 23. We retain all integral solutions before imposing this mark.

## A complete reduction

Let $d^2=-B$, $w=(1+d)/2$ and $M=(1+B)/4=21206067948$. Since $B$ is squarefree and $-B\equiv1\pmod4$, the maximal order is $O=\mathbb Z[w]$, with $w^2=w-M$. The only units are $\pm1$. The integer $u$ is odd by parity and $h$ is even by reduction modulo 8. Set
$$
\beta=(1+ud)/2,\qquad \operatorname{Tr}\beta=1,\qquad
\operatorname{N}\beta=12(h/2)^3.
$$
The ideals of $\beta$ and its conjugate are coprime by the trace. At every prime dividing the norm, the prime must split and exactly one of the two primes above it divides $\beta$. Indeed a conjugation-fixed prime would divide both ideals, and if both split primes divided one ideal they would divide both. Both 2 and 3 split by the two simple roots of $t^2-t+M$ at each. Conjugate if necessary so $\beta$ lies in $(2,w)$. Its exponent there is 2 modulo 3, and the square of this ideal is $(4,w)$ since $4\mid M$. The exponent at the selected prime over 3 is 1 modulo 3. Thus
$$
(\beta)=A_s J^3,\qquad A_s=(12,w-s),\qquad s\in\{0,4\}
$$
for an integral ideal $J$. These two choices combine $w=0\bmod 4$ with $w=0$ or $1\bmod3$ by the Chinese remainder theorem.

The class number is **493240**, coprime to three. We use the [reduced form correspondence](https://math.mit.edu/classes/18.785/2021fa/ProblemSet9.pdf#page=8). Primitive positive forms $(a,b,c)$ with $b^2-4ac=-B$, $|b|\le a\le c$, and $b\ge0$ on either equality count each class once. Then $a\le\lfloor\sqrt{B/3}\rfloor=168150$. One [count](descent_check.py) constructs the roots of $t^2-t+M$ modulo each $a$ using prime powers and CRT. The rule $b=2t-1\bmod 2a$ lists exactly the admissible residues. The [independent count](reduced_classes.py) factors $(b^2+B)/4$ for each positive odd $b$ and tries its divisors, restoring both signs off the boundary. Both counts give four boundary forms. [First output](descent-check.json) · [Second output](reduced-classes.json)

For each $s$ take $I=(m,w-r)$ and $g$ from this table.

| $s$ | $m$ | $r$ | $g$ |
|---:|---:|---:|---|
| 0 | 1209 | 0 | $w$ |
| 4 | 79630 | 2532 | $75819908+121w$ |

We have $A_s I^3=(g)$. The [integer check](descent_check.py) verifies that $r$ is a root modulo $m$, checks divisibility by $g$ of all sixteen products of the displayed generators, and verifies the common norm $12m^3$. Hence $[JI^{-1}]^3=1$ and the class count gives $J=\lambda I$ for some $\lambda\in I^{-1}$. As $I^{-1}=\bar I/m$, absorbing a unit by changing both signs gives
$$
\lambda=x+y(1-r-w)/m,\quad x,y\in\mathbb Z,\qquad \beta=g\lambda^3.
$$

## Exact recovery

For each row set $T=\operatorname{Tr}(g\lambda^3)$, $U$ equal to the coefficient of $w$ in $g\lambda^3$, and $K=2m\operatorname{N}(\lambda)$. Their coefficient vectors, in descending powers of $x$ with complementary powers of $y$, are

| $s$ | $T$ | $U$ | $K$ |
|---:|---|---|---|
| 0 | 1, 105241032, 43524, −508945630740 | 1, 0, −43524, −12 | 2418, 2, 35080344 |
| 4 | 151639937, 178877004, −1533226584, −166972084 | 121, −2868, −1032, 3220 | 159260, −10126, 532776 |

Conversely $\lambda I$ is integral for any integer pair. Thus $g\lambda^3\in O$ and
$$
T^2+B U^2=4\operatorname{N}(g\lambda^3)=6K^3 .
$$
Every solution $T(x,y)=1$ has $K>0$ and yields $h=K$, $u=\pm U$. This restores both conjugations. At $s=0$ the pair $(1,0)$ recovers $h=2418$, $u=\pm1$ and fails $b_0\mid u$. No point at $y=0$ may be dropped when solving the forms. The next step is a complete integral solution of the two equations, whose common discriminant is $3888B^3$.

Both cubics are irreducible over $\mathbb Q$. A nonzero rational pair with trace zero would give a nonzero $g\lambda^3$ whose conjugate is its negative. Its two valuations above 2 would be equal. Their difference is 2 modulo 3 by $(g)=A_s I^3$, which is impossible. The [second expansion](orientation_review.py) checks the opposite containment via inverse ideals, the polynomial norm identities with $K/2$ as its quadratic form, and a swapped-orientation adverse case. [Receipt](orientation-review.json)
