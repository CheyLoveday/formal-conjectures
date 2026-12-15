# From local prime events to permanent Ramanujan marks

This is a conditional limit theorem. [Hegarty, §§1–3](https://arxiv.org/pdf/1201.3847v1#page=6) already proposed the two Poisson processes and biased walk as a heuristic for Ramanujan runs. We address the passage from a local hypothesis on the ordinary primes to the actual infinite-future marks. The hypothesis itself remains unproved here.

## Statement

Let $n$ be a uniform integer in $[N,2N)$ and $L=\log N$. Put an up point at $(p-n)/L$ and a down point at $(2p-n)/L$ for every prime $p$. Assume that the joint point process in every bounded window converges in distribution to independent homogeneous Poisson processes on the real line with rates $1$ and $1/2$ respectively. Equivalently one can assume joint convergence of counts of both types on every finite partition into bounded intervals, with the indicated independent Poisson laws.

Mark an up point if its prime is a Ramanujan prime. Then the joint process **including the marks** converges locally to the following process. In the limiting two-colour process, mark an up point $u$ if for every $v>u$ there are at least as many ups as downs in $(u,v]$. This includes drops arbitrarily far outside the observation window. The corresponding convergence seen from a uniformly chosen prime or Ramanujan prime in $[N,2N)$ also holds, with the limiting origin sampled from the appropriate type as described below.

## The permanent count fixes the truncation error

Write $D(x)=\pi(x)-\pi(x/2)$. For positive integers $x$ the [definition of the thresholds](https://arxiv.org/pdf/1105.2249v2#page=1) gives
$$
\pi_R(x)=\min_{j\ge x}D(j).
$$
Indeed $R_m\le x$ exactly when this minimum is at least $m$. Between integer arguments $D$ is constant. It jumps up by one at primes and down by one at doubled primes. Thus the minimum jumps at a prime $p$ exactly when $D(j)\ge D(p)$ for all $j\ge p$. This proves the common-walk description, including the weak inequality. The prime number theorem gives $D(x)\sim x/(2\log x)$ and hence the same asymptotic for $\pi_R(x)$, by the eventual increase of $x/\log x$ and a uniform lower comparison over $j\ge x$.

Fix a bounded half-open interval $I$. Write $U_N(I)$ and $M_N(I)$ for the counts of ups and permanently marked ups in it. Averaging over the integer origin gives
$$
\mathbb E U_N(I)\longrightarrow |I|,\qquad
\mathbb E M_N(I)\longrightarrow |I|/2.
$$
Each eligible prime away from the two ends of the dyadic range contributes $L|I|+O(1)$ origins. The two boundary strips contribute an error $O_I(L^2/N)$ after division by $N$. Apply the prime number theorem and the threshold asymptotic to the respective counts of eligible primes. In particular $U_N(I)$ converges in distribution **and in mean** to a Poisson variable of mean $|I|$. This implies uniform integrability by truncating at a fixed count and then letting that count grow.

For fixed $T>0$, provisionally mark each up $u$ by testing the walk only through $u+T$. Write $M_{N,T}(I)$ for this count. It dominates $M_N(I)$. The provisional marked configuration in $I$ is a local function of the events on the enlarged interval ending $T$ further right. It is almost surely continuous at the limiting process, since there are no ties, points on fixed endpoints, or pairs exactly $T$ apart. Thus the finite-horizon marked law converges. Uniform integrability from $U_N(I)$ gives convergence of the expected provisional count as well.

In the Poisson limit, given a typical up point, subsequent events have independent signs with up probability $a=2/3$ and down probability $b=1/3$. This use of a typical point follows by the Poisson insertion formula. For a bounded window, condition on its up count $m$, average the sum over the $m$ independent uniform points there, and use $m\Pr(M=m)=\mathbb E M\Pr(M=m-1)$ for a Poisson variable $M$. The result inserts a point at the integrated position in an otherwise unchanged process. The independent down process is unaffected. First use a window containing the whole test, then take limits for infinite-horizon tests.

Let $s_T$ be the probability that the walk started at zero stays nonnegative through time $T$. Then $s_T\downarrow 1-b/a=1/2$. Indeed, solving the two-barrier recurrence with boundary values one at $-1$ and zero at $m$ gives probability $((b/a)-(b/a)^{m+1})/(1-(b/a)^{m+1})$ of hitting $-1$ first from zero. Let $m\to\infty$. Consequently
$$
\lim_{N\to\infty}\mathbb E\big[M_{N,T}(I)-M_N(I)\big]
= |I|(s_T-1/2) \xrightarrow[T\to\infty]{}0.
$$
The probability of **any** erroneous mark in $I$ is bounded by the same expectation before taking limits. In the limiting process the analogous expectation is also $|I|(s_T-1/2)$. Comparing bounded continuous local tests through these two approximations proves the claimed convergence. No rate for growing windows, or independence of labels on ordinary primes, is assumed.

## Sampling the origin from a prime

Use a bounded continuous local test $f$ on configurations viewed from an up point. Sum $f$ shifted to each up in $(0,1]$, retaining only marked ups if sampling a Ramanujan prime. The sums converge in expectation by the marked convergence just proved, continuity at simple configurations off boundary events and domination by $\|f\|_\infty U_N((0,1])$. On the arithmetic side averaging over $n$ weights each eligible interior anchor by $(L+O(1))/N$, with the same negligible boundary error. Dividing by the expected anchor count gives the uniform empirical average over the requested primes. On the limit side the insertion formula places an up at zero, and for a Ramanujan anchor conditions on that up surviving. This is the corresponding Palm law, meaning the law seen from a typical point of the specified type.

## The entire intervening block

Under the limiting Ramanujan Palm law, let $K$ be the number of ordinary primes strictly between the anchor and the next Ramanujan prime. Let $W$ be their endpoint separation in the scaled real coordinate. Consecutive pairs $(K,W)$ to the right are independent and identically distributed with
$$
\Pr(K=k)=a C_k(ab)^k,\qquad
C_k=\frac1{k+1}\binom{2k}{k},\qquad
W\mid K=k\ \sim\ \operatorname{Gamma}(2k+1,\text{rate }3/2).
$$

To prove this, follow the future signs from level zero immediately after a surviving up. The walk tends to infinity almost surely by positive drift. The next surviving up leaves zero at its last visit there. All previous steps form a nonnegative balanced word of length $2k$, necessarily with $k$ ups. None of those ups survives since the word ends at zero. Conversely every such word followed by an up and an independent surviving future gives exactly this block. There are $C_k$ words by reflecting the initial segment up to the first negative level in the excluded words. Each contributes $(ab)^k a$ after cancellation of the common survival probability $1/2$ at the two anchors. Concatenating any prescribed finite sequence of such words cancels only the initial and final survival probabilities and yields the product law. Event waiting times remain independent exponentials of rate $3/2$, independent of the signs, giving the stated conditional gamma law.

The empirical joint limits at any fixed number of successive gaps follow from the anchored convergence by first restricting to a bounded window and then enlarging it. Each requested endpoint exists at a finite location almost surely in the limiting process, so the limiting truncation probability tends to zero. In particular a uniform ordinary prime starts at least $r$ consecutive Ramanujan primes with limiting probability $(1/2)(2/3)^{r-1}$ for each fixed $r\ge1$. This counts overlapping starting positions. No longest-run asymptotic follows from this fixed-window theorem.

## Controls

* At $p=7$, $D(7)=D(8)=D(9)=2$ but $D(10)=1$. A provisional mark can disappear. In contrast, after $11$ the rise at $13$ and drop at $14$ return to $D(11)$, a permissible tie.
* The first three probabilities for $K=0,1,2$ are $2/3,4/27,16/243$. At $k=2$ both up-up-down-down and up-down-up-down are legal. Counting only a primitive excursion misses the second word.
* The generating function $G(z)=\mathbb E z^K$ satisfies $G=a+bzG^2$ by first-return decomposition. It gives $G(1)=1$ and $G'(1)=1$, consistent with one intervening non-Ramanujan prime on average in the limiting process. Independent fair labels would give $\Pr(K=0)=1/2$, contradicting the derived conditional law.
