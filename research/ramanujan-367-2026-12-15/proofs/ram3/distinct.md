# Large terms of A194184 in distinct gaps

Let $R_i$ be the $i$th classical Ramanujan prime, $S_{i+1}=R_i^+$ the next ordinary prime after it, $A_{i+1}=R_{i+1}-S_{i+1}$ the term of [A194184](https://oeis.org/A194184), and $K_i$ the number of ordinary primes strictly between $R_i$ and $R_{i+1}$. Recall the [threshold identity](../ram2/proof.md). Each nonempty group of those $K_i$ primes is a maximal run of non-Ramanujan primes.

**Theorem.** Fix any $C>0$, integer $M\ge1$ and $\varepsilon>0$. In every sufficiently large $[X,2X]$, take the **distinct indices** $i$ for which both $R_i,R_{i+1}$ are inside the interval and
$$
A_{i+1}>C\log X,\qquad K_i\ge M .
$$
Their contributions to $\sum A_{i+1}$ total $\gg_{C,M}X$, and their number is $\gg_{C,M,\varepsilon}X^{13/15-\varepsilon}$. Each of these lower bounds still holds when we require an ordinary prime gap of length greater than $C\log X$ containing at least $M$ doubled primes within $[S_{i+1},R_{i+1}]$.

In addition, for some absolute $c>0$ at least $X^{13/15-o(1)}$ distinct such **Ramanujan gaps** have $K_i\ge c\log\log X$ if we drop the requirements on $A_{i+1}$ and the length of the ordinary gap. Neither assertion assumes a prime-tuple conjecture.

## Where the mass goes

Take $\lambda>\max(C,2M)$ and $h=\lfloor\lambda\log X\rfloor$. By the [suppression argument](long-void.md) there are $\gg_{C,M}X$ integers $t$ with no ordinary primes in $(t,t+h]$ but at least $M$ doubled primes there. Fix e.g. $\lambda=C+2M+1$. Let $p$ be the last ordinary prime at or before $t$. The first fall in this interval pops a rise at or before $p$. Since there are no ordinary primes after $p$ through $t+h$, at least one fall after $p$ has occurred by that time. The first fall after $p$ necessarily pops $p$ itself, so $p$ is non-Ramanujan. It need not be the prime popped by the first fall **after** $t$.

Let $R_i$ be the last Ramanujan prime at or before $t$. Each of the $M$ falls pops a distinct rise strictly after $R_i$, since $R_i$ is permanent. Consequently $K_i\ge M$ and
$$
R_i<S_{i+1}\le p\le t<t+h<p^+\le R_{i+1}.
$$
All the good origins in one Ramanujan gap therefore belong to the integer interval $[S_{i+1},R_{i+1})$, of size $A_{i+1}$. This proves the claimed mass bound once the endpoints are handled. The same argument prevents double counting even if one large ordinary gap accommodates many choices of $t$.

## Limiting the number of times a gap can be used

Use $0<\varepsilon<1/30$, weakening it first if necessary, and $Y=\lceil X^{2/15+\varepsilon}\rceil$. The [earlier almost-all theorem](../../inputs/ramanujan.md) gives a Ramanujan prime in each of $(t-Y,t]$ and $(t,t+Y]$ except for $O_\varepsilon(X\exp(-c_0(\log X)^{1/4}))$ integers $t\in[X,2X]$ for some $c_0>0$. Apply it with slack $\varepsilon/2$ on the boundedly many dyadic ranges covering both starting points. Translation by the fixed $Y$ costs no multiplicity. The exponent here comes from [Guth and Maynard, Corollary 1.4](https://arxiv.org/pdf/2405.20552v2#page=3).

Discard these exceptions and the $O(Y+1)$ positions within $Y$ of the outer endpoints. The two bounding Ramanujan primes are now inside $[X,2X]$. Each following Ramanujan prime $R_{i+1}$ fixes at most $Y$ remaining origins since $t<R_{i+1}\le t+Y$. This gives the two asserted bounds simultaneously. Integer rounding at the outer endpoints costs only a bounded number of origins if one first applies the interval construction at $\lfloor X\rfloor$.

For the growing assertion use the [dyadic sieve construction, §3](proof.md) with $d=2$, $m=\lfloor c_1\log\log X\rfloor$, and choose $c_1$ small enough that $k\le(\log x)^{1/30}$ there. It supplies at least
$$
X\exp(-O((\log X)^{1/6}))
$$
distinct origins $t=2n$ after endpoint trimming, with no rises and at least $m$ falls in $(t,t+2H]$. This is larger in order than the exceptional set above. The same argument gives $K_i\ge m$ and at least $X^{13/15-\varepsilon-o(1)}$ distinct gaps. The choice of $c_1$ was independent of $\varepsilon$. Taking arbitrary fixed positive $\varepsilon$ proves the stated exponent in the sense that the liminf of the logarithmic count exponent is at least $13/15$. Reduce $c_1$ by half to absorb the floor.

## Comparison and a conditional scale

The [earlier project note](https://github.com/accorneroluca/open-math-agents/blob/5a3dac246dec84b9c5030bbcf5e3e5deb01fde9b/research/oeis-a194184/RamanujanRuns.md) gives a stronger exponent $19/20-\varepsilon$ for counting **all** nonzero terms, using Jia's theorem. Our lower bound here requires an arbitrarily large prescribed multiple of the mean spacing, many intervening primes and a particular gap inside the same excursion. The mass conclusion says that every such fixed tail carries a positive share. It does not give positive index density.

**Assuming RH**, the first, fixed-threshold count above improves to $\gg_{C,M}X/\log^2 X$. Indeed the [one-length argument, §3](../../inputs/implication-test.md) using [Cully-Hugill and Dudek, Theorem 1](https://arxiv.org/pdf/2206.00433v2#page=2) permits $Y=\lceil\Omega(X)\log^2 X\rceil$ for any $\Omega\to\infty$ bounded by $X^{1/20}$, with $o(X)$ exceptions. On each comparable dyadic scale take a sufficiently small fixed multiple of this same $\Omega(X)$, so that $Y$ exceeds the required lower scale. This gives the lower bound with an extra divisor $\Omega(X)$. To remove it, if the actual count times $\log^2 X/X$ approached zero on a subsequence, choose $\Omega$ diverging slowly enough there that its product with that ratio still approaches zero, a contradiction. This conditional deduction does not apply to the growing threshold by the same argument, since its input proportion can tend to zero.

There is nevertheless a weaker growing-threshold improvement under RH. Choose $\Omega=\exp((\log X)^{1/5})$. The explicit $O(X\Omega^{-1/4})$ exceptions from the same argument are negligible compared with the growing set of origins above. Thus under RH there are $X^{1-o(1)}$ distinct gaps with $K_i\ge c\log\log X$.
