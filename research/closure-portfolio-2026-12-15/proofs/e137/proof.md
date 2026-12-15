# How few primes can occur just once in a long product?

For positive integers $m,n$ set $X=m+n$ and
$$
P=\prod_{m<j\le X}j,\qquad S(m,n)=\#\{p:v_p(P)=1\},\qquad W(m,n)=\sum_{p\parallel P}\log p .
$$
Here and below $p$ ranges over primes. Using the classical abc input specified below, we prove
$$
\boxed{\min_{m\ge1} S(m,n)\sim\frac{n}{2\log n}.}
$$
Thus for each fixed natural $k$ we may eventually choose any $k$ different primes in this set, for **every** positive $m$. For $k=0$ take the empty set. This proves the exact [multiple_powerful_factors variant](../../inputs/137.lean). It also reduces the main question to finitely many pairs of start and length, without computing that finite list. It does not decide whether even one length at least three works.

We prove the minimum with just one fixed abc exponent $1<q<6/5$. Full classical abc gives a further uniform estimate for the logarithm of the product of the primes counted. The prime number theorem is only needed at ordinary scale.

## 1. A bound on losses from small primes

Write $s=v_p(P)$. The number of multiples of $p^a$ in the interval is $\lfloor X/p^a\rfloor-\lfloor m/p^a\rfloor$, either $\lfloor n/p^a\rfloor$ or one more. Summing over $a$ gives
$$
0\le s-v_p(n!)\le\lfloor\log X/\log p\rfloor.
$$
Consequently
$$
\log(n!)\le\sum_{p\le n}v_p(P)\log p\le \log(n!)+\pi(n)\log X .
$$
This is the prime-power occupancy count used by [ASA](https://github.com/CheyLoveday/ASA/blob/ff38c5ce6245fedadb738234cbfc39ff85989d55/research/reference-reconciliation/README.md#compared-operations), now summed with the logarithmic weights. When $X/n\to\infty$, the logarithm of $P$ is $n\log X+O(n^2/X)$. The total weight with multiplicities above $n$ is therefore
$$
n\log(X/n)+O(n+\pi(n)\log X).
$$
The error is $o(n\log(X/n))$ since $\pi(n)=O(n/\log n)$ and $\log X=\log n+\log(X/n)$.

If $X\le n^2$, every prime above $n$ that occurs has depth one. If $X\le n^{3-\delta}$ with fixed $0<\delta<1$, at most $X/n^2$ sites can contain a square of such a prime. Indeed a site has the form $a p^2$ with $a\le X/n^2$, and for each $a$ consecutive eligible values are more than $n$ apart. Discarding all such sites costs at most $n^{1-\delta}\log X$. In the range $X/n\to\infty$, $X\le n^{3-\delta}$ we conclude that
$$
W(m,n)\sim n\log(X/n),\qquad S(m,n)\ge W(m,n)/\log X .
$$
The contribution to $W$ below or at $n$ is at most $\pi(n)\log n=O(n)$. In particular $S/(n/\log n)\to\infty$ in this range. This last implication follows since $\log(X/n)\log n/\log X$ is half the harmonic mean of two quantities tending to infinity.

## 2. Uniform control at arbitrarily large starts

The input is [classical abc in constant form](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean#L46-L50), with [independent verification record](https://math.mit.edu/~drew/abc/). For $0<U<V$ it gives
$$
V\ll_q ((V-U)\operatorname{rad}(UV))^q.
$$
Indeed apply it to the three positive terms of $U+(V-U)=V$ divided by $g=\gcd(U,V)$. The common divisor costs $g^{1-q}\le1$ after bounding the radical of the reduced gap by $(V-U)/g$. No coprimality is required of the original inputs.

Use the polynomial identity
$$
(x+1)^2(x+6)^3(x+10)-x(x+4)^3(x+9)^2=432(x+5).
$$
Both products have degree six. Their combined prime support is that of the six translated sites $x+j$ with $j\in J=\{0,1,4,6,9,10\}$. Since the gap is linear, applying the inequality gives a lower bound $\gg_q x^{6/q-1}$ on the radical of the six-site product. Write $D(y)=\log(y/\operatorname{rad}y)$. Then
$$
\sum_{j\in J}D(x+j)\le(7-6/q)\log x+O_q(1).
$$
This uses the product of individual radicals being at least the joint radical.

Sum over **all** integers $m+1\le x\le X-10$. Each site except at most twenty boundary sites occurs six times. Each boundary loss is at most $\log X$, so
$$
\sum_{m<y\le X}D(y)\le (7/6-1/q)n\log X+O_q(n+\log X).
$$
A prime $p>n$ divides at most one site. If it occurs $a\ge2$ times, its entire weight $a\log p$ is at most $2(a-1)\log p$, charged to that site's loss. This is precisely where counting sites alone would fail for a shared small prime.

For $X>n^{3-\delta}$, combining with section 1 gives
$$
\frac{S(m,n)}n\ge \frac{W(m,n)}{n\log X}\ge
1-\frac1{3-\delta}-2(7/6-1/q)-o(1).
$$
For any fixed $1<q<6/5$ choose $\delta>0$ small enough that this is bounded away from zero. For example $q=7/6$ and $\delta=1/5$ give limiting lower bound $1/42$. Thus **every** sequence with $m/n\to\infty$ has $S/(n/\log n)\to\infty$. No threshold has been selected as a function of $m$.

## 3. The full profile for bounded starts

Put $a=m/n$. For $0\le a\le C$ fixed in range and $n$ sufficiently large in terms of $C$, a singleton must exceed $n/2$ and therefore its square exceeds $X$. There is exactly one multiple $jp$ in the interval if and only if
$$
n\,l_j(a)<p\le n\,u_j(a),\qquad
l_j(a)=\max\{a/j,(a+1)/(j+1)\},\quad
u_j(a)=\min\{(a+1)/j,a/(j-1)\}.
$$
Omit the second upper bound when $j=1$. The open and closed ends follow by requiring $jp>m$, $jp\le X$, $(j-1)p\le m$ and $(j+1)p>X$. The intervals have disjoint interiors and count no prime twice. Only $j\le 2(C+1)$ can contribute. Set
$$
F(a)=\sum_{j\ge1}(u_j(a)-l_j(a))_+ .
$$
By the [prime number theorem](https://encyclopediaofmath.org/wiki/De_la_Vall%C3%A9e-Poussin_theorem), uniformly on each compact range,
$$
S(m,n)=(F(a)+o(1))n/\log n,\qquad W(m,n)=(F(a)+o(1))n.
$$
All nonempty intervals have endpoints between $n/2$ and $(C+1)n$, so subtraction of a bounded number of prime counting estimates suffices. The first summand is $\min((1+a)/2,1)$. For $j\ge2$ the summand is successively
$$
0,\quad (2a-j+1)/(j^2-1),\quad(1+a)/(j(j+1)),\quad 1/j
$$
with breakpoints $(j-1)/2,j-1,j$. Hence every summand is nondecreasing and $F$ is continuous and strictly increasing, since on $j-1<a<j$ the $j$th summand increases. In particular $F(0)=1/2$ and $F(1)=4/3$.

For **any fixed** $\lambda\ge0$ the minimum over positive $m\ge\lambda n$ is asymptotic to $F(\lambda)n/\log n$. Take $m=\max(1,\lceil\lambda n\rceil)$ for the upper bound. Any sequence of minimizers has bounded $m/n$ by the unbounded-ratio result, and each limit point must equal $\lambda$ by strict increase. The same conclusion holds for asymptotic minimizers. This proves the claimed minimum.

For $\lambda=0$ every minimizer eventually has $m<n/2$, so its count is exactly $\pi(X)-\pi(X/2)$. In particular the minimum equals
$$
\operatorname{li}(n)-\operatorname{li}(n/2)+O(n\exp(-c\sqrt{\log n}))
$$
for some $c>0$. The cited prime number theorem with remainder applies uniformly to this range, and the main term as a function of $X$ is increasing there for large $n$. Compare with $m=1$ for the upper estimate. In fact **every** minimizing start satisfies $m\ll n\exp(-c'\sqrt{\log n})$ for some $c'>0$. On $[n,3n/2]$ the derivative of $\operatorname{li}(X)-\operatorname{li}(X/2)$ is at least $1/(3\log n)$ for large $n$. Comparing the counts at $X=n+m$ and $n+1$ bounds $m-1$ by $O(n\log n\exp(-c\sqrt{\log n}))$. This does not say the minimizing start is always one.

## 4. A stronger weighted law and the scope of finiteness

With classical abc at every exponent $q>1$, one has uniformly for **all** positive starts
$$
W(m,n)=(1+o(1))n F(m/n).
$$
For $X>n^2$ use the [fixed-block radical proof](../e367/proof.md) for each fixed length $L\ge2$. The sum of $D$ on one such block is at most $2\log X+O_L(1)$, by the radical estimate there with loss parameter one. Split into disjoint length-$L$ blocks and fewer than $L$ leftovers. Divide by $n\log X$ and take the limit superior over $n$, uniformly over $X>n^2$. The upper bound $2/L$ holds for **each** fixed $L$, hence the loss is $o(n\log X)$. Since $\log(X/n)\ge(\log X)/2$ here, section 1 and the repeated-prime charge imply $W\sim n\log(X/n)$ when $m/n\to\infty$, also covering $X\le n^2$ by section 1. From the summands above $F(a)=\log a+O(1)$ as $a\to\infty$ by comparison with the harmonic sums through $\lfloor a\rfloor$ and $2(a+1)$. The compact and divergent cases imply the uniform statement by subsequences.

Finally every sufficiently long product has a singleton. For each remaining fixed length $L\ge3$, the same block radical bound with loss less than $L/2-1$ beats the upper bound $\sqrt P$ for a powerful product at all sufficiently large starts. The finitely many remaining lengths therefore contribute at most finitely many solutions in total. The start $m=0$ allowed in the main declaration adds only finitely many lengths by the prime number theorem applied to $(n/2,n]$. Neither finiteness argument supplies an evaluated last exception.

## Evidence and context

[Finite controls](check.py) compare exact prime powers, the interval formula and the boundary cases. They also certify the polynomial identity by interpolation. The [public reductions](https://lefttosolve.com/p/Erdos137.erdos_137.variants.multiple_powerful_factors) distinguish bounded and very large starts. [Prizmic's work](https://zenodo.org/records/25135074) covers the fixed-length consequence. The [Ledger's #137 records](https://github.com/CheyLoveday/E364_RESULTS_LEDGER/blob/23a1b5dc89ef274347cd4ddb0f6c042717d92905/docs/P0137_RESULTS_AND_USAGE.md) address separate restricted searches. No finite search there supplies the universal lower bound here.
