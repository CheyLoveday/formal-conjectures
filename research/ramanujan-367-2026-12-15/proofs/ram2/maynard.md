# An unconditional sieve argument for consecutive runs

For fixed integers $d\ge2$ and $m\ge1$, label the ordinary primes by $R$ if they are [generalized Ramanujan primes of parameter $1/d$](https://arxiv.org/abs/1108.0475), and $B$ otherwise. In every sufficiently large dyadic interval $[X,2X)$, among the ordinary primes there are

* $\gg_{d,m} X/\log X$ starting positions of $m$ consecutive $B$ labels,
* $\gg_d X/\log X$ starting positions of $d$ consecutive $R$ labels.

All the indicated primes can be required to lie inside the interval. The positions may overlap. In particular **a positive proportion of adjacent ordinary prime pairs are both Ramanujan** for $d=2$. The first assertion at $d=2$ strengthens the infinitude conclusion of [Venkat, Corollary 5.2](https://hexagonmath.org/pdf/2611.00598v1#page=5) to a lower bound of the right order. The second assertion at $d=2$ leaves longer all-Ramanujan runs unresolved. Neither proof uses the mixed tuple assumption.

## Many starts with a prime cluster and an empty dilated interval

Fix $d,m$. We show that for a sufficiently small fixed $\lambda>0$, $H=\lfloor\lambda\log x\rfloor$, there are $\gg_{d,m}x$ integers $n\in[x,2x)$ for which
$$
\pi(n+H)-\pi(n)\ge m,\qquad \pi(dn+dH)-\pi(dn)=0. \tag{1}
$$
Take integer $x$ tending to infinity. We use [Maynard, *Dense clusters of primes in subsets*, v2, Proposition 6.1, pp. 6–7](https://arxiv.org/pdf/1405.2593v2#page=6) and adapt the penalties and uniqueness argument of [equation (6.20)](https://arxiv.org/pdf/1405.2593v2#page=10) to a second slope.

Choose a sufficiently large fixed $k$ and any set of $k$ distinct shifts $h_i\in[1,H]$ divisible by $\prod_{p\le k}p$. Then the forms $L_i(n)=n+h_i$ are admissible. Use all integers and all primes in Maynard's notation, $B=1$, $\alpha=1$, $\theta=1/3$, and sieve level $R=x^{\theta/4}$. His [Hypothesis 1](https://arxiv.org/pdf/1405.2593v2#page=2) holds uniformly. Integer counts in residue classes differ from $x/q$ by at most one. For each $L_i$ the prime counts use translated classes modulo $q$ with the ordinary totient. The [Bombieri–Vinogradov theorem](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) at level $1/3$ gives the required summed maximum with any fixed logarithmic saving. In the prime-count form, use partial summation and remove prime powers, at cost $O(x^{1/3+1/2}\log^2 x)$ for the latter. Replacing an integral main term by the total prime count divided by $\varphi(q)$ costs an arbitrarily small logarithmic error by the prime number theorem and $\sum_{q\le x}1/\varphi(q)\ll\log x$. Translating endpoints by $h_i$ costs a further $O(x^{1/3}(H+1))$ in the sum. Thus the saving $100k^2$ relative to the total number of primes is available for every fixed $k$. There is no uniformity requirement as $k\to\infty$.

Let $w_n$ be the proposition's nonnegative weights, $W=\sum_{x\le n<2x}w_n$, and $\mathbb E_w$ expectation with weights $w_n/W$. For fixed $0<\xi=\rho/2<\rho\le\theta/10$ the proposition's lower restrictions $k(\log\log x)^2/\log x\le \xi,\rho$ hold eventually. Its parts (1) and (2), lower bounds for $\mathfrak S_1(\mathcal L), I_k$ and $J_k/I_k\gg (\log k)/k$, and the prime number theorem give
$$
W\gg_k x(\log x)^k,\qquad
\mathbb E_w\sum_i 1_{\mathbb P}(L_i(n))
\ \ge\ (1+o(1))\frac{\log R}{\log x}\frac{kJ_k}{I_k}-o(1).
$$
All $L_i$ exceed $R$ throughout. Choose $k$ so the expectation is at least $m+3$ for large $x$. The parameters $\rho,\xi,\lambda$ are fixed afterwards, with $\lambda\le1$.

Let $U$ count pairs $(i,p)$ with prime $p<x^\rho$ dividing $L_i(n)$. Part (4) gives $\mathbb E_w(kU)\ll \rho^2k^6(\log k)^2$, so fix $\rho$ small enough to make this less than one. Let $V$ count values with no prime divisor $\le x^\xi$ in the following two lists, with the indicated exclusions.

* $n+j$ for $1\le j\le H$ outside the selected shifts.
* $dn+j$ for $1\le j\le dH$ with $\gcd(j,d)=1$. Omitted forms cannot be prime at these sizes.

For a listed form $an+j$ with $a=1$ or $d$, the nonzero determinant product is $\Delta=a\prod_i|ah_i-j|$. Part (3) with $D=1$ bounds the weighted probability of roughness by
$$
\ll\frac{\Delta}{\varphi(\Delta)}\frac{1}{\xi\log R}.
$$
For each of the two slopes the sum over listed $j$ of $\Delta/\varphi(\Delta)$ is $O_{d,k}(H)$ uniformly in the chosen tuple. In fact bound each term by $a/\varphi(a)$ times the product of $F(|ah_i-j|)$ with $F(t)=t/\varphi(t)$. Each positive difference occurs at most twice per $i$. Hölder applies since
$$
\sum_{t\le dH} F(t)^k\le dH\prod_p\left(1+\frac{(1-1/p)^{-k}-1}{p}\right)\ll_k dH
$$
by expanding over squarefree divisors. Thus $\mathbb E_w(kV)\ll_{d,k}\lambda/\xi$. Choose $\lambda$ sufficiently small to make this less than one.

Now $\sum_i1_{\mathbb P}(L_i(n))-m-kU-kV$ has weighted expectation at least one. Wherever positive, $U=V=0$, and (1) holds. The expression is at most $k$. On its positive set every selected value has at most $O(1/\rho)$ prime factors, so the pointwise weight bound of Proposition 6.1 gives $w_n\ll_{k,\rho}(\log x)^{2k}$. There are therefore $\gg_{d,k,\rho}x/(\log x)^k$ positive origins per tuple. Each such origin determines its tuple uniquely as the shifts in $[1,H]$ with no prime divisor $\le x^\xi$, since $x^\xi<x^\rho$. There are $\gg_k H^k$ unordered choices of admissible shifts used above for sufficiently large $x$. Summation proves (1). Keeping a single tuple would lose the positive proportion.

## Matching the drops

The walk $D_d(t)=\pi(t)-\pi(t/d)$ rises at primes and falls at $dq$ for primes $q$. There are no simultaneous events. It stays nonnegative and tends to infinity. Match each fall to the most recent unmatched rise, which exists by nonnegativity. A rise at $p$ is matched precisely when the walk subsequently falls below $D_d(p)$, so unmatched forever means $R$. Equivalently the number of $R$ labels through $t$ is $M_d(t)=\min_{v\ge t}D_d(v)$. The prime number theorem gives
$$
M_d(t)\sim D_d(t)\sim (1-1/d)t/\log t
$$
by eventual increase of $t/\log t$. In particular there are only $D_d(t)-M_d(t)=o(t/\log t)$ rises through $t$ matched after $t$.

For each origin in (1), take the last fall in $(dn,dn+dH]$. It ends at least $m$ consecutive falls in the merged event order. It determines at most $H$ origins since its location $dq$ fixes $q-H\le n<q$. Hence there are $\gg_{d,m} x/\log x$ distinct such falls. Those beyond or at $2dx$ cost $O_d(H+1)$ and those matched to a rise at or before $dx$ cost $o_d(x/\log x)$ by the preceding estimate.

For each remaining last fall, the rise matched to it starts at least $m$ consecutive $B$ labels. The preceding $m-1$ falls popped later rises, and **every** rise between this matched rise and the last fall has already been popped by that time. Distinct last falls have distinct matched rises. This proves the first assertion with $X=dx$. Taking $x=\lfloor X/d\rfloor$ changes only boundedly many boundary indices for general $X$.

## The complementary gain

Let $P$ count ordinary primes in $[X,2X)$, let $b$ count $B$ labels and let $b_2$ count adjacent $BB$ starts within the block. Then $b=P/d+o(P)$ and $b_2\gg_d P$ by the first assertion at $m=2$. A maximal string of $\ell$ labels $B$ spoils at most $\ell+d-1$ windows of length $d$. There are $b-b_2$ such strings. Thus the number of all-$R$ windows is at least
$$
P-d+1-db+(d-1)b_2\gg_d P.
$$
At $d=2$ this is also the elementary balance between $RR$ and $BB$ pairs up to the total imbalance and endpoint errors. Both kinds of runs in the theorem retain positive lower proportions with span at most $C_{d,m}\log X$ for some finite constant. Indeed each ordinary prime gap occurs in at most $m-1$ of the length-$m$ spans, or $d-1$ of the length-$d$ spans. Their total lengths are $O_{d,m}(X)$. This does not give arbitrarily small constants or bounded numerical gaps.

A check on the matching rule is the event word up, up, down, up, down, down. The final two drops pop rises four and one. Rise two was already matched. It is necessary to use the first rise of the entire covered segment as the run start, even when the popped rises have intervening prime indices. A positive proportion of overlapping starts of fixed $B$ strings alone does not supply a positive proportion of **maximal** runs.
