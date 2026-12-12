# Consequences for Erdős #366

A positive $N$ is powerful when every prime divisor has exponent at least two. Its successor must have all exponents at least three. We have an all-height restriction on every possible solution, a stronger restriction on a particular degree-23 family, and a density theorem on the possible starting values for Pell lifting. The [catalogue question](../inputs/366.lean) remains open.

## Restrictions with no exceptional set

By [round four](../round4/argument.md), a solution requires a prime at least 23 occurring to odd exponent in $N$ or to exponent nonzero modulo three in $N+1$. This includes a solution already present at fundamental index one.

For a starting pair $(H-1,H)$, $H>1$, put $S=2H-1$. At any odd degree $m$ the two endpoints are
$$
H_m-1=(H-1)Q_m(-S)^2,\qquad
H_m=H Q_m(S)^2=c_m h_m^3,
$$
with $Q_m=U_{(m-1)/2}-U_{(m-3)/2}$, $U_{-1}=0$ and $c_m$ cube-free. Here $U$ denotes Chebyshev polynomials of the second kind. We have $2H_m-1=T_m(S)$ with $T$ of the first kind. This treats any trace degree after applying its power of two first.

* If $a=v_{23}(m)>0$, $23\mid H_m-1$ and $3\mid H_m$ with $H_m$ cube-full, then each of the $a$ final 23-steps needs a separate prime outside $Hm$ in $c_m$. In particular $H_m>10^{42a}\prod_{i=1}^a(2\cdot23^i-1)^4$. This includes the left defect at $H=6h^3$. [Proof and congruence classes](degree23.md)
* For $H=1+Bu^2$, a noncube ideal class at a prime of $H$ can force a distinct final coefficient prime for every power of that prime dividing $m$. The [proof](propagation.md) follows the contribution through subsequent repairs. It also treats primes first seen at composite degrees. [Repetition and 3-adic controls](propagation-review.json)
* There are progressions with $H=1+u^2$ on which every small-prime mark through any fixed cutoff passes precisely at multiples of a prescribed product of primes, yet at least one more than that number of primes beyond the cutoff is then needed in $c_m$. Almost all traces in each progression are fundamental. [Construction and depth bounds](gaussian.md) · [Explicit failures beyond the cutoff](gaussian.json)

## A density theorem uniform in the odd degree

For an absolute $b>0$ and large $X$ set
$$
J=\left\lfloor\exp\left(\frac{b\log X}{(\log\log\log X)^3}\right)\right\rfloor .
$$
In **each** of the following populations, the exceptional proportion tends to zero.

| Population of starts | Exceptional count |
|---|---:|
| Powerful $H-1\le X$ | $o(\sqrt X)$ |
| Cube-full $H\le X$, $H>1$ | $o(X^{1/3})$ |
| All $1<H\le X$ | $o(X)$ |

Outside the exceptional set there are at least $J$ primes dividing **every** odd degree giving the two required marks. At each such degree there must be at least $2^J-1$ distinct primes outside $Hm$ in $c_m$. Each has depth at least four in $H_m$. Both the forced degree primes and these coefficient primes can be required to exceed $X^{1/50}$.

The [subset theorem](subsets.md) proves this for the fixed parametrisations in the table below. The last step counts every nonempty subset of the $J$ primes, forcing a different final prime for each. This uses the version with the extra fixed congruence at $\ell$. [Exact cancellation and replacement on an integer start](subsets.json)

| Population | Unique expression | Variable range |
|---|---|---|
| Powerful lower | $H-1=B^3 v^2$ with $B$ squarefree | $v\le\sqrt{X/B^3}$ |
| Cube-full upper | $H=s^4 a^5 v^3$ with $s,a$ coprime squarefree | $v\le(X/(s^4a^5))^{1/3}$ |
| All upper | $H=v$ | $1<v\le X$ |

For the lower row set $u=Bv$, so $H=1+Bu^2$ in a fixed progression. The upper row takes the fixed cubic multiplier $s^4a^5$. Uniqueness follows prime by prime from the parity or the residue modulo three of the exponent. For fixed coefficients the logarithm of the variable bound is at least $(1/3+o(1))\log X$, enough for the stated prime threshold and a smaller absolute $b$. For a fixed truncation of the coefficients sum the finitely many exceptional counts. The omitted tails after dividing by $\sqrt X$ or $X^{1/3}$ are bounded by the tails of $\sum_B B^{-3/2}$ or $\sum_{s,a}s^{-4/3}a^{-5/3}$ respectively. Both converge. Let the truncation tend to infinity. The populations have the indicated orders of magnitude by counting squares and cubes for the lower bounds.

The proof uses three separate ideas.

1. Without any endpoint restriction, for fixed $B$ the minimum of $\omega(c_m)$ over **all** odd $m$ has normal order $\log\log Y$ as $u$ varies up to $Y$. [Two proofs](normal-order.md)
2. With the marks imposed, an inherited defect forces an index prime. Several such primes jointly force further primes through exact orders. A [four-band count](forcing.md) keeps track of which subsets actually occur. An [ideal sieve](sieve.md) or [a residue test modulo seven](cube-side.md) prevents losing the resulting contribution under repeated degrees.
3. A second auxiliary prime of first index $p$ makes the cubic character of a product depend on the parity of the selected subset. The [subset argument](subsets.md) uses the counting part of step 2 with a different last progression. It works independently of the ideal sieve and the test modulo seven. The output primes remain distinct even if earlier ones disappear into cubes.

## Exact remaining problem

At an individual odd starting trace the following test is necessary and sufficient. A defect at 2 persists. Otherwise begin with every odd prime of depth one on the lower side and every odd prime of depth one or two on the upper side. Whenever a squarefree product $d>1$ of distinct primes already required is available, add each prime of first upper index $d$ occurring exactly once in $Q_d(S)$. A first index means the least positive odd degree with that prime dividing the upper half. This is an implication for the same input $S$ throughout.

Every prime added must divide a successful odd $m$. Indeed the inherited defect cannot change without its own prime in the degree, and at a new prime the upper depth is two when it first appears. Conversely if this increasing set has finite union, take $m$ equal to the product of that union, with empty product one. All inherited deficient primes gain at least two by the connector gcd. Newly introduced lower primes already have depth at least two. A new upper prime has first index $d\mid m$ by the trace order. It either arrives with sufficient depth or was added by the rule and is repaired because $q>d$ and $q\mid m/d$. The prime 3 cannot be new. These facts follow from the [connector and rank calculations](propagation.md) and [endpoint gcds](../../../round3/pell-and-local.md).

Thus the least successful odd degree on this base, if it exists, divides every successful odd degree. One still has to show that the implications never stop on a viable source, **or** exhibit a finite closed set there. A fully marked initial pair would already succeed with the empty set. The growth estimates control neither every exceptional input nor arbitrarily large degrees on typical inputs. In particular a noncube label can come from a connector prime of depth two, which gives a permitted upper depth of four. This is why the results stop short of deciding existence.
