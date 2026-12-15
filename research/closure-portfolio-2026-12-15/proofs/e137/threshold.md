# The eventual threshold is a Ramanujan prime minus one

Use the definitions and hypotheses of [the interval proof](proof.md). This is an exact consequence of the localization of the minimum. Let
$$
 f(x)=\pi(x)-\pi(x/2),\qquad R_k=\min\{t\ge1:f(x)\ge k\text{ for all }x\ge t\}
$$
for $k\ge1$, taking integer $t$. These are the [Ramanujan primes](https://oeis.org/A104272). The minimum exists by the prime number theorem. Testing integer $x$ suffices since $f$ is constant on each $[j,j+1)$. The upward jumps are at most one, so $f(R_k-1)=k-1$, $f(R_k)=k$, and the $R_k$ strictly increase.

## Exact minimum, last minimizer and least threshold

Write $s(n)=\min_{m\ge1}S(m,n)$. For all sufficiently large $n$,
$$
s(n)=\min_{x\ge n+1} f(x)=\#\{k\ge1:R_k\le n+1\}.
$$
Indeed every minimizing $m$ has $m<n/2$ by the interval proof. Throughout this range the singleton primes are precisely those in $(X/2,X]$ for large $n$, with $X=m+n$. To see this directly, a singleton must have $p>n/2>m$, so the first multiple already belongs and the second must exceed $X$. Conversely such a prime exceeds $m$ and has just one multiple, itself. Meanwhile the minimum of $f$ on the right also occurs entirely below $3n/2$. For $x\ge3n/2$ the prime number theorem gives $f(x)\ge(1/2-o(1))x/\log x\ge(3/4-o(1))n/\log n$ uniformly, strictly above $f(n+1)$ eventually. Thus both minimizations reduce to exactly the same range. The final equality is the definition of $R_k$.

For $j=s(n)$ the **last** minimizing start is $R_{j+1}-1-n$. This follows since the last integer $x\ge n+1$ with $f(x)=j$ is $R_{j+1}-1$. In particular the minimum is eventually nondecreasing even though individual counts can decrease.

Define $N(k)$ as the least natural number such that every length $n\ge N(k)$ works for every positive start in the pinned variant. For **all sufficiently large** $k$,
$$
\boxed{N(k)=R_k-1.}
$$
Indeed the formula for $s(n)$ applies throughout $n\ge R_k-2$ once $k$ is large enough. At $n=R_k-2$ the start $m=1$ has exactly $k-1$ singletons. Every length from $R_k-1$ onwards has at least $k$ for every start. This gives a matching witness on the failing side. It supplies no numerical onset for the formula.

## Smaller sets of possible minimizers

With [Guth and Maynard, Corollaries 1.3 and 1.4](https://arxiv.org/pdf/2405.20552#page=2), every minimizing $m$ satisfies
$$
m<n^{17/30+\varepsilon}\ \text{eventually},\qquad
m<n^{2/15+\varepsilon}\ \text{for a density-one set of lengths}
$$
for each fixed $\varepsilon>0$. We can suppose $0<\varepsilon<1/20$. For $m<n/2$ compare $f(n+m)$ with $f(n+1)\le f(n)+1$. The increase over $f(n)$ is the prime increment at $n$ of length $m$ less that at $n/2$ of length $m/2$. For $m\ge n^{17/30+\varepsilon}$ these increments are uniformly asymptotic to $m/\log n$ and $m/(2\log n)$ by Corollary 1.3 with $\varepsilon/2$. Round endpoints at cost $O(1)$. If $m>n^{0.98}$ split each interval into $\lceil m/n^{0.98}\rceil$ nearly equal pieces. All lengths are then comparable to $n^{0.98}$ and all starting points comparable to $n$, within the stated range. The difference exceeds one eventually.

For the second claim take dyadic $N\le n<2N$. Use $y_j=(3/2)^j N^{2/15+\varepsilon}$ for $j\ge0$ through the last $y_j\le N^{0.7}$. Corollary 1.4 applies to the increment at $n$ of length $\lfloor y_j\rfloor$ and the one at $\lfloor n/2\rfloor$ of length $\lceil3y_j/4\rceil+1$, at scales $N$ and $N/2$ with $\varepsilon/2$. Each lower starting point has at most two preimages. The union over $O(\log N)$ lengths still has $o(N)$ exceptions by the exponential error in that corollary. Outside these exceptions, for $y_j\le m<3y_j/2$ the difference is at least $(1/4+o(1))y_j/\log n>1$ by containment. Larger $m$ have been excluded by the first bound. Summing over dyadic ranges gives density one.

The [controls](check.py) use truncated prime counts for the endpoint conventions. The proof of the all-start and all-future assertions is analytic.
