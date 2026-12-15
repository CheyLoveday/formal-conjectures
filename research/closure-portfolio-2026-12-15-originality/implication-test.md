# Ramanujan primes · what is already implied?

This is an originality test, written on 15 December 2026 after freezing the [submitted argument](../closure-portfolio-2026-12-15/consequences/ramanujan.md) and its [integral refinement](../closure-portfolio-2026-12-15/consequences/refinement.md). The comparisons below are our deductions. They are outside the SnakeMath submissions. Neither the Guth–Maynard argument nor the Ramanujan counting identity uses abc or RH.

Write $D(u)=\pi(u)-\pi(u/2)$ and $F(u)=\operatorname{li}(u)-\operatorname{li}(u/2)$ at large positive arguments. Put $J(x,t)=F(x+t)-F(x)$. At integral $x$, the number of Ramanujan primes at most $x$ is
$$
\pi_R(x)=\min_{v\in\mathbb Z,\ v\ge x}D(v).
$$
Indeed $R_j\le x$ exactly when every subsequent count is at least $j$, including the count at $x$. The function $D$ is constant on $[n,n+1)$.

## 1. The all-start estimate is close to a stated result

[Venkat, 18 November 2026, Lemma 2.1, Corollary 4.2 and §5 after (5.1)](https://hexagonmath.org/pdf/2611.00598v1#page=5) already identifies the relevant minimum and shows that all minimizers occur at offsets below $x^{17/30+\delta}$ for each $\delta>0$. The restriction to his finite-height range is sufficient and unconditional here. In fact the prime number theorem alone puts the entire future minimum of $D$ below $3x/2$ for large $x$, since $D(v)\sim v/(2\log v)$, and $D(x+s)$ on this first range is the block count in his lemma. His increment estimate is positive for $x^{17/30+\delta}\le s\le x/2$. Hence
$$
0\le D(x)-\pi_R(x)\le x^{17/30+\delta}.
$$
Subtract at $x+h$ and $x$ with $\delta=\varepsilon/2$. This costs $O_\varepsilon(h x^{-\varepsilon/2})$ for $h\ge x^{17/30+\varepsilon}$ and $h\le x$. The integral main term for the increment of $D$ follows from [Guth–Maynard, Corollary 1.3](https://arxiv.org/pdf/2405.20552v2#page=3) at $x$ and $x/2$. Use $\varepsilon/4$ and split increments longer than $x^{0.8}$ into nearly equal pieces of length comparable to $x^{0.8}$. On a piece of length $w$ beginning at $v\asymp x$, integrating $1/\log u$ in place of $1/\log v$ costs $O(w^2/(x\log^2 x))$. This is smaller than the available exponential error. Integer rounding changes each prime count by at most a constant per endpoint. The resulting error is $O_\varepsilon(h\exp(-c(\log x)^{1/4}))$ with room for $c=1/10$.

This also gives a Ramanujan prime in every such interval eventually. Venkat does not state this local Ramanujan theorem in those words. The deduction requires no further prime-distribution estimate.

## 2. Even the simultaneous result follows from one input length

Here is an alternative test of how much additional mathematics the almost-all result requires. It avoids the grid used in the submitted argument. It turns one ordinary mean estimate into simultaneous control of all future lengths at a given start.

Let $N$ be dyadic, $x\in[N,2N)$ integral, $H\to\infty$ with $H=o(N)$ and $\eta=o(1)$ positive. Let $\vartheta$ be Chebyshev's sum of $\log p$ over primes $p$ up to the argument. On $I=[N/4,16N]$ use either of the following functions.

* For fixed length take $A(u)=(\vartheta(u+H)-\vartheta(u))/H$.
* For relative length with $\delta=H/N$, use $A(u)=(\vartheta((1+\delta)u)-\vartheta(u))/(\delta u)$.

Suppose $\int_I |A-1|^2\le NV$. Then, outside $O(NV/\eta^2)$ integer starting points, simultaneously for **every integer** $0\le h\le x$,
$$
\pi_R(x+h)-\pi_R(x)=J(x,h)+O((\eta h+H)/\log N). \tag{1}
$$

**Exceptional starts.** Call $a=x$ or $x/2$ bad if some interval of length at least one contained in $I$ and containing $a$ has average of $|A-1|^2$ above $\eta^2$. The number of bad starts is $O(NV/\eta^2)$. To see this select one offending interval per bad point, then repeatedly take a longest interval and discard those intersecting it. All discarded intervals lie in the threefold dilates of the disjoint selected intervals. The sum of selected lengths is at most $NV/\eta^2$. The integer or half-integer lattice contributes only a constant times each dilated length. At a good point Cauchy–Schwarz bounds the integral of $A$ over every tested interval of length $w$ by $w+O(\eta w)$.

**From averages to counts.** For $a=x$ or $x/2$ and $0\le s\le10N$, positivity gives
$$
\vartheta(a+s)-\vartheta(a)=s+O(\eta s+H).
$$
For fixed length, integrate $A$ over $[a-H,a+s]$ for an upper bound. Each prime in $(a,a+s]$ is counted with full weight. Integrating on $[a,a+s-H]$ for the lower bound counts only primes in that range, each with weight at most one times its log. For relative length, the two intervals are $[a/(1+\delta),a+s]$ and $[a,(a+s)/(1+\delta)]$. A prime of full weight now receives the common multiplier $\log(1+\delta)/\delta=1+O(\delta)$, by integrating $1/(\delta u)$ over $[p/(1+\delta),p)$. Divide by this multiplier. Each integration length differs from $s$ by $O(H)$ and $\delta s=O(H)$. All intervals are inside $I$ eventually. If the lower interval has length below one or is empty, $s=O(H)$ and zero suffices for the lower bound.

Partial summation against $1/\log u$ gives an error $O((\eta s+H)/\log N)$ for the corresponding prime increment, relative to the integral. This uses the bound just obtained at every intermediate length. Subtract at $(a,s)=(x,t)$ and $(x/2,t/2)$ to obtain
$$
D(x+t)-D(x)=J(x,t)+O((\eta t+H)/\log N),\quad 0\le t\le10N.
$$
On $[N,12N]$, $F'(u)\ge 1/(3\log N)$ eventually. Thus $J(x,t)-C(\eta t+H)/\log N$ increases with $t$ for each fixed error constant $C$ and large $N$. Take the minimum over $t\ge h$, using $t=h$ for the upper bound. The prime number theorem excludes $t>10N$ since there $D(x+t)$ exceeds all $D(x+h)$ with $0\le h\le x$ for large $N$. Also take the minimum at $h=0$ and subtract. This proves (1). All the input restrictions concern $x$ and $x/2$. No goodness assumption on the variable endpoint $x+h$ is needed.

**Recovering the portfolio.** Take $L=(\log N)^{1/4}$ and $H=\lceil N^{2/15+\varepsilon/2}\rceil$ with $0<\varepsilon<1/20$. [Guth–Maynard, Corollary 1.4](https://arxiv.org/pdf/2405.20552v2#page=3) applies with this **single** length on each of the boundedly many dyadic scales covering $I$, using $\varepsilon/4$. Passing from integer to real starts costs at most two endpoint primes. Each prime log on the short interval differs from the starting log by $O(H/N)$. At good points this gives $A=1+O_\varepsilon(e^{-L/2})$. On exceptional unit intervals use $A\ll\log N$. Their total length is $O_\varepsilon(N\exp(-(1+o(1))L))$, so $V\ll_\varepsilon e^{-3L/4}$. With $\eta=e^{-L/5}$, (1) gives the claimed integral error and exceptional count with $c=1/10$ throughout $x^{2/15+\varepsilon}\le h\le x$. Thus even the simultaneous assertion needs only a standard covering argument and one existing input length.

## 3. A stronger external benchmark

The following comparison explicitly **assumes RH** in using the cited estimates. [Sutherland's verification page](https://math.mit.edu/~drew/grh/) records checks of a Lean proof of RH. We have not rerun those checks. Keeping RH explicit distinguishes the assumptions in this comparison from those in the submitted argument.

* **Every start.** The classical RH error $\pi(v)=\operatorname{li}(v)+O(\sqrt v\log v)$ follows, for example, by partial summation from [Schoenfeld's estimate quoted in Cully-Hugill–Dudek, Theorem 2](https://arxiv.org/pdf/1902.05065v2#page=2) after removing higher prime powers. Those contribute $O(\sqrt v)$ to $\psi(v)$ by Chebyshev's bound. Restricting the minimum to $[x,3x/2]$ as above and using that $F$ increases gives $\pi_R(x)=F(x)+O(\sqrt x\log x)$. Subtraction gives the integral estimate with this absolute error for all $h\le x$. This implies an asymptotic as soon as $h/(\sqrt x\log^2 x)\to\infty$.
* **Sharper all-start scale.** Set $H=\sqrt{\Omega}\sqrt N\log N$ in the fixed-length version, with $\Omega\to\infty$ and $\Omega\le N^{1/10}$. [Cully-Hugill–Dudek, Theorem 1](https://arxiv.org/pdf/1902.05065v2#page=2) applies on $I$ since $\sqrt u\log u\le H\le u^{3/4}$ eventually. It bounds the $\psi$ increment error by $O(\sqrt N\log N\log(2\Omega))$ uniformly there. Removing $O(\sqrt N)$ of higher prime powers gives $|A-1|\ll\log(2\Omega)/\sqrt\Omega$. Thus **every** starting point is good for $\eta=C\log(2\Omega)/\sqrt\Omega$ with sufficiently large $C$. The same argument yields relative error $O(\log(2\Omega)/\sqrt\Omega)$ simultaneously for $\Omega\sqrt N\log N\le h\le x$.
* **Almost every start.** For any $\Omega=\Omega(N)\to\infty$ with $\Omega\le N^{1/10}$ put $H=\Omega^{3/4}\log^2 N$ and $\eta=\Omega^{-1/4}$. Apply [Cully-Hugill–Dudek, Theorem 1](https://arxiv.org/pdf/2206.00433v2#page=2) at $16N$ with relative length $\delta=H/N\le10^{-8}$ eventually. The integral of the squared unnormalized error is $O(HN\log^2 N)$. Divide by $(\delta u)^2\ge H^2/16$ on $I$, giving $V\ll\Omega^{-3/4}$. Formula (1) gives error $O(\Omega^{-1/4}h/\log N)$ simultaneously for $\Omega\log^2 N\le h\le x$ outside $O(N\Omega^{-1/4})$ starts. For instance $\Omega=\exp(4L)$ already beats both the length and error scales in the submitted almost-all assertion.

The Ramanujan-prime implications here are our deductions from the cited ordinary-prime estimates. The first error is absolute. The sharper pointwise comparison covers all starts. The mean-square comparison is simultaneous outside an exceptional set.
