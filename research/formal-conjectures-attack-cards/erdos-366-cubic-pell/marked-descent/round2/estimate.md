# Counting the fully marked lower predecessors

Let $W(Y)$ count the triples of positive integers $h,b,t$ with
$$
6h^3-23b^3t^2=1,\qquad 6\mid h,\qquad b\text{ squarefree},\quad 23\nmid bt,\quad h\le Y.
$$
Then, unconditionally,
$$
W(Y)\ll \frac{Y^{3/5}}{(\log(2Y))^{1/3}}.
$$
This counts the complete lower-side condition in the terminal degree-23 problem. Requiring the upper connector to be powerful can only decrease the count.

## Support and the two counts at fixed coefficient

If $p\mid bt$, then $p\nmid6$ and $6h^3=1\bmod p$. Let $\mathcal P$ be the primes $p\nmid138$ for which $6x^3-1$ has no root modulo $p$. Both $b$ and $t$ avoid these primes. In the fixed $S_3$ splitting field of $X^3-6$ this is the conjugacy class of the 3-cycles. Irreducibility follows by Eisenstein at 2 and the discriminant is negative. [Mertens' theorem for Chebotarev sets](https://arxiv.org/abs/2103.14747) and the convergent sum of reciprocal prime squares give
$$
\sum_{\substack{p\in\mathcal P\\p\le z}}\frac1p=\tfrac13\log\log z+O(1).
$$
At a fixed $t$, there is at most one positive pair $(h,b)$ by [Bennett's Theorem 1.1](https://personal.math.ubc.ca/~bennett/B-Crelle2.pdf#page=3), applied to $6h^3-23t^2 b^3=1$.

We next count at fixed $b$. Put $B=23b$ and $u=bt$, so $1+Bu^2=6h^3$. Since $6\mid h$, we have $6h^3=0\bmod24$, $u$ is prime to 6, and $u^2=1\bmod24$. Consequently $B=23\bmod24$, $b=1\bmod24$, and the field $\mathbb Q(\sqrt{-B})$ has fundamental discriminant $D=-B$. Both 2 and 3 split. In its maximal order set $\beta=(1+u\sqrt{-B})/2$. Its norm is $12(h/2)^3$ and its trace is one. Its conjugate ideals are coprime by the trace. Therefore $(\beta)=A J^3$, where $A$ is one of the four oriented ideals $P_2^2 P_3$ of norm 12. At most $|\operatorname{Cl}(D)[3]|$ possible classes of $J$ satisfy $3[J]=-[A]$.

For each allowed class choose an integral representative $I$ and a generator $g$ of $A I^3$. Then $J=\lambda I$ for $\lambda\in I^{-1}$, and $\beta=g\lambda^3$ after absorbing the sign into $\lambda$. There are only the units $\pm1$ since $B\ge23$. In an integral basis of the fractional ideal $I^{-1}$, $\operatorname{Tr}(g\lambda^3)$ is an integer binary cubic. Every $g\lambda^3$ lies in $A$, and the cross products of the two basis elements give the integral coefficients. The form has no rational projective zero. If $g\lambda^3\ne0$ had trace zero, conjugation would send it to its negative. Its valuations at $P_2$ and $\overline{P_2}$ would then agree, whereas they are $2$ and $0$ modulo three from $A I^3(\lambda)^3$. Thus the cubic is irreducible over $\mathbb Q$. [Bombieri–Schmidt's uniform Thue bound](https://personal.math.ubc.ca/~bennett/B-Cubic.pdf#page=1) gives $O(1)$ integer solutions of trace one for each such form, since the degree and right-hand side are fixed and every solution is primitive. Recovering $\beta$ recovers $h,u$, and $t=u/b$. The number of possible $h,t$ at fixed $b$ is therefore $O(|\operatorname{Cl}(D)[3]|)$, with an absolute constant.

## Sifting the class-group count

There are $(|\operatorname{Cl}(D)[3]|-1)/2$ cubic fields of discriminant $D<0$ fundamental. This is the class-field correspondence described after [Bhargava, Taniguchi and Thorne, Theorem 1.2](https://arxiv.org/pdf/2107.12819#page=1). Those fields are nowhere totally ramified. Thus it suffices to bound the number of all nowhere totally ramified cubic fields $F$ of negative discriminant with $|\operatorname{Disc}(F)|\le X$ and no primes of $\mathcal P$ dividing the discriminant. Here we drop the fixed discriminant factor 23 and the progression, so this is an upper bound.

For a squarefree product $d$ of primes of $\mathcal P$, let $\mathcal A_d$ denote the number of these nowhere totally ramified fields with $d\mid\operatorname{Disc}(F)$, before sifting out primes of $\mathcal P$. In [Bhargava, Taniguchi and Thorne, Theorem 1.3 and Table 1](https://arxiv.org/pdf/2107.12819#page=2) use local type $A'_p$ at $p\nmid d$, and partial ramification at $p\mid d$. The ratio of the leading constants at those primes is
$$
g(p)=\frac{C_p(121)}{C_p(A'_p)}=\frac{1}{p+1}.
$$
The secondary local constants are nonnegative and at most one, so the entire secondary term is $O(X^{5/6})$ uniformly in $d$. The error factor is $d^{2/3}$ by the table. Hence, for a fixed $C>0$,
$$
\mathcal A_d=C X\prod_{p\mid d}g(p)+O_\epsilon(X^{5/6}+d^{2/3}X^{2/3+\epsilon}).
$$

For clarity, sift only up to a Selberg level $z=X^{1/40}$. The [standard upper-bound Selberg weights](https://ford126.web.illinois.edu/sieve2023.pdf#page=43) $\lambda_d$, supported on squarefree $d\le z$ with primes in $\mathcal P$, have $\lambda_1=1$, $|\lambda_d|\le1$, and minimize the main term to $CX/G(z)$, with
$$
G(z)=\sum_{\substack{n\le z,\ n\text{ squarefree}\\p\mid n\Rightarrow p\in\mathcal P}}
\prod_{p\mid n}\frac{g(p)}{1-g(p)} .
$$
The sifted indicator is bounded by the square of the sum of the weights on divisors. The entire error is bounded by summing over at most $z^2$ pairs of weights and using $\operatorname{lcm}(d,e)\le z^2$. This gives
$$
O_\epsilon(z^2 X^{5/6}+z^{10/3}X^{2/3+\epsilon})=O(X^{9/10})
$$
on fixing, for instance, $\epsilon=1/100$. To bound $G$, use primes of $\mathcal P$ up to $w=z^\eta$, with a small absolute fixed $\eta>0$. The unrestricted product has total mass $\asymp(\log w)^{1/3}$ by the harmonic sum, using $g(p)=1/p+O(p^{-2})$. Under the normalized product measure, the primes are included independently with probabilities $g(p)$. The expected logarithm of the product is at most $\sum_{p\le w}\log(p)/p\ll\log w$. Choose $\eta$ so this is at most $(\log z)/2$. At least half the mass is then supported on integers at most $z$ by Markov's inequality, proving $G(z)\gg(\log X)^{1/3}$. The same Selberg calculation for ordinary integers uses $g(p)=1/p$ and the error $O(1)$ in each divisibility count. It bounds integers $\le X$ supported away from $\mathcal P$ by $O(X/(\log(2X))^{1/3})$.

With $X=23U$, the cubic-field bound and ordinary integer bound therefore give
$$
\sum_{\substack{b\le U,\ b\ {\rm squarefree}\\ b\equiv1\bmod24,\ 23\nmid b\\p\mid b\Rightarrow p\notin\mathcal P}}
|\operatorname{Cl}(-23b)[3]|
\ll \frac{U}{(\log(2U))^{1/3}}.
$$
The integer bound accounts for the summand $1$ in the class-field correspondence. Each discriminant here determines its $b$ uniquely.

Finally $b^3t^2=(6h^3-1)/23\le(6/23)Y^3$, so $b\le Y^{3/5}$ or $t\le Y^{3/5}$. In the first range use the class-group sum and the trace-cubic bound at fixed $b$. In the second use the ordinary integer sieve for $t$ and Bennett's uniqueness. Both lead to the asserted estimate. The argument supplies no upper cutoff on $h$ and leaves the exponent-one condition for the actual upper connector unresolved.
