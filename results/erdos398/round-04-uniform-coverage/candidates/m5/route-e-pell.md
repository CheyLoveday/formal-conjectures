# Erdős 398 Round 4, Route E: factorial kernels and Pell/Lucas indices

## Status and exact result

This note does **not** solve Brocard's problem, does not prove uniform fixed-$k$ or fixed-$r$ cofactor coverage, and does not claim the requested new bound on $n$. It proves two new scoped invariants for every positive integer solution of

$$
 n!+1=x^2,\qquad n\ge4,\quad x>0. \tag{B}
$$

Write uniquely

$$
 n!=D y^2,\qquad D\hbox{ squarefree},\quad y>0. \tag{K}
$$

Let $\eta=u+v\sqrt D$ be the fundamental positive solution of $U^2-DV^2=1$, with $u,v>0$. The positive Pell solutions form the powers of $\eta$, so (B) determines a positive integer $j$ by

$$
 x+y\sqrt D=\eta^j. \tag{I}
$$

The two results are as follows.

**Theorem 1 (a factorial refinement of the primitive-divisor bound).** If $j>12$, there is a prime $p$ such that

$$
 p\mid y/v,\qquad p\nmid 2Dv,\qquad p\equiv\pm1\pmod j,
$$

and, additionally,

$$
 v_p(n!)=2v_p(y)\ge2,\qquad 2p\le n,\qquad j\le p+1\le\frac n2+1.
$$

Consequently, for every solution,

$$
 j\le\max\{12,\lfloor n/2\rfloor+1\},
$$

and for $n\ge22$, $j\le\lfloor n/2\rfloor+1$. The important point beyond the usual smooth-$x^2-1$ argument is that a primitive divisor cannot divide $D$; hence its factorial valuation is **even**, not merely positive. This improves the generic smoothness conclusion $p\le n$ to $p\le n/2$.

**Theorem 2 (a uniform logarithmic bound on the Pell index).** Independently of Theorem 1, the squarefree kernels in (K) satisfy

$$
 \log D=n\log2+o(n). \tag{D-asymp}
$$

Every solution obeys the exact identities

$$
 j\log\eta=\log(x+\sqrt{n!}),
$$

$$
 a:=\frac{x-1}{2}=\frac{\eta^j+\eta^{-j}-2}{4},\qquad
 b:=\frac{x+1}{2}=\frac{\eta^j+\eta^{-j}+2}{4}, \tag{AB-eta}
$$

and the uniform asymptotic bound

$$
 j\le\left(\frac1{\log2}+o(1)\right)\log n. \tag{J-asymp}
$$

The $o(1)$ depends only on $n$, not on which solution with that $n$ is considered. In particular there is an absolute $N_0$ such that every solution with $n>N_0$ has $j\le2\log n$. There is no assumption that solutions with arbitrarily large $n$ exist: the assertion is universally quantified over actual solutions.

Equation (AB-eta) also preserves the original consecutive-coprime representation: $b-a=1$, $ab=n!/4$, and $\gcd(a,b)=1$. It is an exact Archimedean parametrization coupled to (J-asymp), not an upper bound on $n$.

## Dependencies and hypotheses

* **[M]** The algebra, factorial-valuation arguments, kernel asymptotic derivation, and transports back to $a,b$ below are self-contained.
* **[C: Carmichael]** Let $\alpha,\beta$ be real algebraic integers for which $\alpha+\beta$ and $\alpha\beta$ are nonzero coprime integers and $\alpha/\beta$ is not a root of unity. Put $U_m=(\alpha^m-\beta^m)/(\alpha-\beta)$. A primitive prime divisor of $U_j$ is a prime $p\mid U_j$ with
  $$p\nmid(\alpha-\beta)^2U_1U_2\cdots U_{j-1}.$$
  Carmichael's real-Lucas theorem says that $U_j$ has such a divisor whenever $j>12$, and it satisfies $p\equiv\pm1\pmod j$. Primary reference: R. D. Carmichael, *On the numerical factors of the arithmetic forms $\alpha^n\pm\beta^n$*, Annals of Mathematics (2) **15** (1913), 30--70. A modern statement with exactly these hypotheses and this discriminant exclusion appears in H. Hong, *On big primitive divisors of Fibonacci numbers*, arXiv:2312.04354v2, Introduction, and in F. Luca and F. Najman, *On the largest prime factor of $x^2-1$*, Mathematics of Computation **80** (2011), 429--435, Section 2 ([author record and paper link](https://web.math.pmf.unizg.hr/~fnajman/publications.html), [arXiv text](https://arxiv.org/html/1005.1533)). Only the primitive-divisor statement is imported, not their computational classification or its later errata.
* **[PNT]** The Chebyshev function $\theta(z)=\sum_{p\le z}\log p$ satisfies $\theta(z)\sim z$ as $z\to\infty$. Original locator: C. J. de la Vallée Poussin, *Recherches analytiques sur la théorie des nombres premiers*, Annales de la Société scientifique de Bruxelles **20** (1896), 183--256, 281--362, 363--397. It is applied only at the fixed arguments $z=n/k$ and $z=n/(k+1)$, first with $K$ fixed and then $n\to\infty$. No variable prime set, ineffective finiteness assertion, ABC hypothesis, or fixed-$S$ theorem is used.

No rejected Round-3 algebra is used.

## Proof of Theorem 1

From (K),

$$
 x^2-Dy^2=x^2-n!=1.
$$

The standard elementary minimal-unit proof of the Pell power formula applies: if $\xi>1$ has norm $1$, choose $j$ with $\eta^j\le\xi<\eta^{j+1}$; then $\xi\eta^{-j}$ is a norm-one integer unit in $[1,\eta)$, hence equals $1$. This gives (I). Define

$$
 \alpha=\eta=u+v\sqrt D,\qquad \beta=\eta^{-1}=u-v\sqrt D,
$$

$$
 U_m=\frac{\alpha^m-\beta^m}{\alpha-\beta}=\frac{y_m}{v},
 \qquad \eta^m=x_m+y_m\sqrt D.
$$

Here $\alpha+\beta=2u$ and $\alpha\beta=1$ are nonzero coprime integers, and $\alpha/\beta=\eta^2>1$ is not a root of unity. Moreover

$$
 (\alpha-\beta)^2=4Dv^2.
$$

Thus [C] applies without any restriction on the growing set of prime divisors of $n!$. At $(x_j,y_j)=(x,y)$, let $p$ be a primitive divisor supplied for $U_j=y/v$. Then

$$
 p\mid U_j,\qquad p\nmid4Dv^2,
$$

so $p\mid y$, $p\nmid D$, and $p\equiv\pm1\pmod j$. Since $D$ is squarefree and $n!=Dy^2$,

$$
 v_p(n!)=v_p(D)+2v_p(y)=2v_p(y)\ge2.
$$

If $2p>n$, then $p^2\ge2p>n$ and Legendre's formula would give $v_p(n!)=\lfloor n/p\rfloor\le1$, a contradiction. Therefore $2p\le n$. Finally $p\equiv\pm1\pmod j$ gives $p\ge j-1$, so $j\le p+1\le n/2+1$.

If $n\ge22$, the alternative $j\le12$ also gives $j\le\lfloor n/2\rfloor+1$; if $j>12$, the displayed primitive-divisor bound applies. The maximum form for all $n$ follows in the same way. $\square$

### Why the discriminant guard matters

Dropping $p\nmid(\alpha-\beta)^2$ makes both the congruence and the even-valuation step false. For $D=5$, $(u,v)=(9,4)$, the sequence is

$$
 U_1,\ldots,U_5=1,18,323,5796,104005,
 \qquad 104005=5\cdot11\cdot31\cdot61.
$$

No earlier term is divisible by $5$, but $5\mid D$ and $5\mid4Dv^2=320$, and $5\not\equiv\pm1\pmod5$. Also $D( vU_5)^2=865363202000$ has $5$-adic valuation $3$, not an even positive valuation. This is a Pell/Lucas adverse model, **not** a Brocard counterexample.

## Proof of Theorem 2

### 1. The factorial squarefree-kernel asymptotic

For each $n$, $D=D_n$ is the product of the primes $p\le n$ for which $v_p(n!)$ is odd. Fix an odd positive integer $K$, and take $n>(K+1)^2$. If $p>n/(K+1)$, then $p>\sqrt n$, so

$$
 v_p(n!)=\left\lfloor\frac np\right\rfloor.
$$

For odd $k\leK$,

$$
 \frac n{k+1}<p\le\frac nk
 \quad\Longleftrightarrow\quad
 \left\lfloor\frac np\right\rfloor=k.
$$

Consequently,

$$
 \log D_n=
 \sum_{\substack{k\leK\\k\ \mathrm{odd}}}
 \left(\theta(n/k)-\theta(n/(k+1))\right)+R_{n,K},
 \tag{fixed-K}
$$

where $R_{n,K}$ is the contribution of the odd-valuation primes at most $n/(K+1)$, and hence

$$
 0\le R_{n,K}\le\theta(n/(K+1)).
$$

Define

$$
 S_K=\sum_{\substack{k\leK\\k\ \mathrm{odd}}}
 \left(\frac1k-\frac1{k+1}\right)
 =1-\frac12+\frac13-\frac14+\cdots+\frac1K-\frac1{K+1}.
$$

For fixed $K$, [PNT] in (fixed-K) gives

$$
 \log D_n=nS_K+o_K(n)+R_{n,K},
 \qquad 0\le\frac{R_{n,K}}n\le\frac1{K+1}+o_K(1).
$$

First let $n\to\infty$ with $K$ fixed, and then let $K\to\infty$ through odd integers. Since $S_K\to\log2$, this proves (D-asymp). The order of limits is essential; no growing prime set is inserted into a fixed-$S$ conclusion.

### 2. Pell size comparison

Because $u^2=Dv^2+1$ and $v\ge1$,

$$
 u>\sqrt D,\qquad \eta=u+\sqrt{u^2-1}>2u-1>2\sqrt D-1.
$$

Thus, uniformly in $n$,

$$
 \log\eta\ge\frac12\log D+O(1)
 =\frac{\log2}{2}\,n+o(n). \tag{eta-lower}
$$

On the other hand, (I), $x=\sqrt{n!+1}$, and $y\sqrt D=\sqrt{n!}$ give

$$
 j\log\eta=\log(\sqrt{n!+1}+\sqrt{n!})
 =\frac12\log n!+O(1)
 \le\frac12 n\log n+O(1). \tag{size}
$$

The last step is just $\log n!\le n\log n$; no factorial lower bound or altered $e^n$ factor is involved. Dividing (size) by (eta-lower) yields (J-asymp). It also yields the absolute eventual bound $j\le2\log n$, because $1/\log2<2$.

Finally $x=(\eta^j+\eta^{-j})/2$ immediately gives (AB-eta). Substitution into $x=2a+1$ recovers (B), so no solution population or existential cofactor sign has been changed. $\square$

## Quantifier and coverage accounting

The Pell data $(D,y,\eta,j)$ are constructed from the **same** original solution. No sign $\varepsilon$ is selected, no prime-wise sign is promoted to a composite-modulus sign, and no complementary subset is introduced. Theorem 1 covers every solution with $j>12$ and handles $j\le12$ separately. Theorem 2 covers every sufficiently large solution without a primitive-divisor exception.

This does not pay the Round-4 fixed-$k$ or fixed-$r$ alternative. In particular, the even valuation $v_p(n!)=2v_p(y)$ can still grow with the solution, and Theorem 1 supplies only one primitive prime for the actual index $j$. It gives neither an absolute upper bound for $K(x-\varepsilon)$ nor one for $\omega(x-\varepsilon)$. Nor does (J-asymp) bound $n$: it constrains how far the fixed Pell sequence must be iterated to reach $x$.

For clarity, the corrected Round-3 conditional statement remains exactly conditional: for each fixed $k\ge2$, a solution having some sign with $K(x-\varepsilon)<k$ has $n\le2^{1/4}e^{3k-2}$. The present theorems do not establish that hypothesis for all large solutions, so this bound cannot be applied to the whole population. No altered factorial bound is used in this note.

## Quantitative obstruction and first missing global statement

The two index bounds use independent mechanisms. The primitive-divisor statement spends a prime congruence and gains only $j=O(n)$. The kernel asymptotic spends all odd-valuation prime intervals and gains $j\le(1/\log2+o(1))\log n$. Their combination still gives no lower bound on $j$ beyond $j\ge1$; hence there is no contradictory scale.

A precise sufficient missing statement for this route is:

$$
 \exists A>\frac1{\log2},\ N_1\ \text{such that every solution with }n>N_1
 \text{ has }j\ge A\log n. \tag{MISSING-J}
$$

This would contradict (J-asymp) for all sufficiently large $n$ and leave a finite residual range. Neither Carmichael primitivity nor the regulator lower bound supplies such a lower bound on the power index. Proving only that $j$ is bounded, or choosing an index after seeing a solution, would not close this gap. This is a named new global obligation, not a claim that (MISSING-J) is likely or has been proved.

The residual fixed-$k$/fixed-$r$ obligation is also unchanged: one must prove some-sign complexity coverage for all sufficiently large solutions. The Pell invariants above do not imply it.

## Executed controls and their exact domains

The retained script is `pell_control.py`; output is in `pell-control.stdout`, standard error in `pell-control.stderr`, and status in `pell-control.exitcode`. It was run with

```sh
PYTHONDONTWRITEBYTECODE=1 python3 pell_control.py \
  > pell-control.stdout 2> pell-control.stderr
```

under Python 3.12.14 and SymPy 1.14.0. Exit status was 0 and stderr was empty. All algebraic assertions use exact integers; SymPy was used for exact factorization and prime enumeration.

* Exhaustive integer-square test for $1\le n\le6531$: exactly $(4,5),(5,11),(7,71)$.
* Exact identities $D y^2=n!$ for every $4\le n\le50$ (47 values).
* Continued-fraction fundamental Pell solutions and power indices for all three known hits:

  | $n,x$ | $D,y$ | fundamental $(u,v)$ | $j$ |
  |---|---|---|---|
  | $4,5$ | $6,2$ | $(5,2)$ | $1$ |
  | $5,11$ | $30,2$ | $(11,2)$ | $1$ |
  | $7,71$ | $35,12$ | $(6,1)$ | $2$ |

* Exact good-reduction primitive-divisor checks for $D\in\{2,3,5,6,30,35\}$ at $j=13,14$: every reported primitive $p$ was checked against all earlier terms and against $p\equiv\pm1\pmod j$.
* The bad-reduction $D=5,j=5$ model above was checked exactly, including $v_5(D(vU_5)^2)=3$.
* Sign controls: at $(5,11)$, $x-1=10$ is squarefree while $x+1=12$ is not; at $(4,5)$, $\omega(x-1)=1$ but $\omega(x+1)=2$; at $(7,71)$, $71\bmod15=11$, neither $\pm1$. The congruence/product adverse control $(n,x)=(6,5)$ has $(x-1)(x+1)=24\ne720$.

The script also prints $\log D_n/n$ for $n=10,100,1000,10000,100000$ and exact rational partial sums $S_K$ for $K=1,3,5,9,19$. These logarithmic tables are **diagnostics only** and are not used to prove (D-asymp), any cutoff, or any infinite-domain claim.

No Lean proof was authored or compiled. No literature computation was replayed. No new Brocard search beyond $n=6531$ is claimed, and that finite search is not used as an asymptotic argument.
