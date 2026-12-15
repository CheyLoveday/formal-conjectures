# An unconditional prime number theorem for Ramanujan primes in short intervals

This consequence is separate from the five SnakeMath submissions. It uses no abc and no statement about the prime factorization of long blocks. The idea is to estimate all future increments of an ordinary prime count based at just **one** integer. This avoids requiring every possible other endpoint to be nonexceptional in an almost-all theorem.

Use the [Ramanujan prime definition](https://cs.uwaterloo.ca/journals/JIS/VOL14/Noe/noe12.pdf#page=1). Write $D(x)=\pi(x)-\pi(x/2)$ and let $R_k$ be the least positive integer beyond which $D\ge k$, including that integer. Thus
$$
\pi_R(x)=\#\{k:R_k\le x\}=\min_{u\in\mathbb Z,\,u\ge x}D(u)
$$
at positive integer $x$. This minimum exists by the prime number theorem, and $D$ is constant between successive integers. The same minimum occurs in [Sunay Venkat's work on exponent-one primes](https://hexagonmath.org/pdf/2611.00598v1) and in the [offset version here](../proofs/e137/threshold.md).

**Claim.** Fix $\varepsilon>0$. For all large integers $x$, uniformly over integers $x^{17/30+\varepsilon}\le h\le x$,
$$
\pi_R(x+h)-\pi_R(x)=\frac{h}{2\log x}+O_\varepsilon\!\left(\frac{h}{\log^2 x}\right).
$$
For a dyadic integer $N$ the same estimate holds for **all** $x^{2/15+\varepsilon}\le h\le x$ simultaneously at each integer $x\in[N,2N)$ except at most $O_\varepsilon(N\exp(-c(\log N)^{1/4}))$ starting points for some absolute $c>0$.

## Proof

It suffices to take $0<\varepsilon<1/20$ by reducing it. Let $\alpha=17/30$ or $2/15$ respectively and set $T=\lceil N^{\alpha+\varepsilon/2}\rceil$. First we show that for the specified starting points, uniformly for integers $T\le t\le 10N$,
$$
D(x+t)-D(x)=\frac{t}{2\log x}+O_\varepsilon(t/\log^2 x). \tag{1}
$$

For $N^{0.8}\le t\le10N$ both increments of $\pi$ are estimated by [Guth and Maynard, Corollary 1.3](https://arxiv.org/pdf/2405.20552#page=2). Their starting points are $x$ and $\lfloor x/2\rfloor$, and lengths $t$ and $\lfloor(x+t)/2\rfloor-\lfloor x/2\rfloor=t/2+O(1)$. Split each into $\lceil t/N^{0.8}\rceil$ nearly equal integer pieces of length comparable with $N^{0.8}$, within the corollary's range. Replace reciprocal logarithms of starting points by $1/\log x$ at total cost $O(t/\log^2 x)$. For $T\le t<N^{0.8}$ with $\alpha=17/30$, use the corollary directly with $\varepsilon/4$.

For the remaining case $\alpha=2/15$, take the fixed grid $t_j=\lfloor T(1+1/\log N)^j\rfloor$ from $j=0$ through the first value at least $N^{0.8}$. At each grid point use [Corollary 1.4 of the same paper](https://arxiv.org/pdf/2405.20552#page=3) for length $t_j$ at scale $N$ and both $\lfloor t_j/2\rfloor,\lceil t_j/2\rceil$ at scale $N/2$. All lengths are in range with $\varepsilon/4$. The second starting point has at most two preimages. Taking the union over $O(\log^2 N)$ grid points and reducing the exponential constant gives the stated exceptional-set bound. For each $t$ between grid points use monotonicity of the **two separate prime increments** to sandwich them. The distance between adjacent grid points is $O(t/\log N)$, so the additional error per increment is $O(t/\log^2 N)$. Subtraction proves (1). No monotonicity of $D$ was assumed.

The ordinary prime number theorem gives $D(x+t)>D(x)+2N/\log N$ uniformly for $t>10N$ when $N$ is sufficiently large, since $u/\log u$ is eventually increasing and $x+t>11N$. Thus the minimum defining $\pi_R(x)$ occurs at $t<T$ by (1), so $0\le D(x)-\pi_R(x)\le T$ by the trivial bound on the decrease in that range. For $h\ge x^{\alpha+\varepsilon}$, apply (1) at $t=h$ for the upper bound on $\pi_R(x+h)$ and for **every** $t\ge h$ up to $10N$ for the lower bound. Indeed
$$
t\left(\frac1{2\log x}-\frac{C_\varepsilon}{\log^2 x}\right)
\ \ge\ h\left(\frac1{2\log x}-\frac{C_\varepsilon}{\log^2 x}\right)
$$
eventually, and the distant tail already exceeds this lower bound. Since $T=o(h/\log^2 x)$, subtracting $\pi_R(x)$ proves the claim.

## Consequences

For $g_k=R_{k+1}-R_k$, one has $g_k\ll_\varepsilon R_k^{17/30+\varepsilon}$ by starting at $R_k$. In the dyadic interval $[N,2N]$ the sum of the lengths of gaps wholly in that interval and longer than $4(2N)^{2/15+\varepsilon}$ is $O_\varepsilon(N\exp(-c(\log N)^{1/4}))$. Indeed the first half of each such gap consists of exceptional starting points. Take $h=\lceil(2N)^{2/15+\varepsilon}\rceil$ there. No Ramanujan prime is seen, contradicting the simultaneous estimate at any good starting point. The halves are disjoint.

Combining with the abc-based interval result, the minimum singleton count over positive offsets increases over these lengths by exactly the same amount, after shifting the starting length from $x$ to $x-1$. This last application imports the separate block theorem. The two prime-count statements above are ordinary deductions from the cited distribution theorems. No priority claim is made.
