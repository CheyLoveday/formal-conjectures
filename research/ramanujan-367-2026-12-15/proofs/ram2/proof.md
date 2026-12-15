# A mixed prime-tuple hypothesis and the distances between thresholds

**Scope.** This is a conditional result for fixed patterns. [Hegarty](https://arxiv.org/pdf/1201.3847v1#page=6) proposed the two-process model. The earlier [A194184 note, especially (4)](https://github.com/accorneroluca/open-math-agents/blob/5a3dac246dec84b9c5030bbcf5e3e5deb01fde9b/research/oeis-a194184/RamanujanRuns.md) already uses a finite-horizon comparison and derives the Catalan law for the number of intervening primes under a mixed-slope hypothesis. We retain the **distances**, give a sufficient averaged hypothesis and obtain a continuous mixture and a mean asymptotic for [A194184](https://oeis.org/A194184). The separate [sieve argument](maynard.md) does not need this hypothesis.

## One sufficient assumption

Put $L=\log N$, take $n$ uniform on the integers in $[N,2N)$, and condition on $n=2t+e$ for fixed $e\in\{0,1\}$. Write $T_e$ for the corresponding set of integers $t$. Choose any fixed number $u$ of up slots and $v$ of down slots with $s=u+v>0$. Assign a fixed bounded interval of positive length $I_i$ or $J_j$ to each slot, allowing repetitions. Independently range over shifts
$$
a_i\text{ odd},\quad (a_i-e)/L\in I_i,\qquad
b_j\in\mathbb Z,\quad (2b_j-e)/L\in J_j.
$$
Keep ordered lists with distinct $a_i$ and distinct $b_j$. Write $\mathcal H$ for such a list and use forms $2t+a_i$ and $t+b_j$. Define
$$
S(\mathcal H)=\prod_\ell (1-\nu_\ell/\ell)(1-1/\ell)^{-s},
$$
over primes $\ell$, with $\nu_\ell$ the number of residues of $t$ killing at least one form modulo $\ell$. The distinctness conditions and oddness exclude proportional forms.

**Mixed tuple assumption.** For each such fixed choice of intervals, slot numbers and parity, assume
$$
\sum_{\mathcal H}\left(
\frac{\#\{t\in T_e:\text{all forms in }\mathcal H\text{ are prime}\}}{|T_e|}
-\frac{S(\mathcal H)}{L^s}\right)=o(1).
$$
The errors may cancel. A uniform absolute error $o(L^{-s})$ per list for bounded multiples of $L$ would suffice. A conjecture for each fixed tuple with unspecified error as the shifts vary does not directly give this assumption.

## Averaging the singular series

We show that $S$ has mean $2^u+o(1)$ over the lists. First truncate to primes $\ell\le Y$ fixed. By the Chinese remainder theorem the shifts are asymptotically uniform in the available residue classes independently, since removing duplicates discards an $O(1/L)$ fraction. For odd primes each form hits zero with probability $1/\ell$ independently for fixed $t$. The average local factor is one. At two the up slots are never zero and the down slots each vanish with probability $1/2$, so the average factor is $2^u$. Consistently, the number of lists is asymptotic to
$$
(L/2)^s\prod_i |I_i|\prod_j |J_j|.
$$
Ignoring parity would lose this compensation.

Here are uniform tail details. Let $\Delta$ be the product of all absolute differences $|a_i-a_{i'}|$, $|b_j-b_{j'}|$ over unordered pairs within types, and $|a_i-2b_j|$ over cross pairs. All factors are nonzero. For $\ell>2s+2$, off $\Delta$ the local factor is $1+O_s(\ell^{-2})$. On $\Delta$ its ratio to this generic factor lies between one and $1+C_s/\ell$. Consequently the product of any initial segment is bounded by a constant times
$$
\prod_{d\text{ a factor listed in }\Delta} F(d),\qquad
F(d)=\prod_{\ell\mid d}(1+C_s/\ell).
$$
Here repeated factors may be included. For every fixed integer $j\ge1$,
$$
\sum_{d\le X} F(d)^j\le X\prod_\ell\left(1+\frac{(1+C_s/\ell)^j-1}{\ell}\right)\ll_{s,j} X
$$
by expanding over squarefree divisors. Each individual difference has size $O(L)$ and each positive value occurs with probability $O(1/L)$, by fixing all but one variable. Thus Hölder gives bounded moments of every fixed order of the displayed product. The same argument with primes restricted to $\ell>Y$ gives mean $O_s(1/Y)$ for $F_{>Y}(d)^j-1$ (with constants also depending on the slots and $j$), by omitting the constant term in the divisor expansion. Hölder implies that the mean square of $\prod_d F_{>Y}(d)-1$ tends to zero, using $(z-1)^2\le z^2-1$ for $z\ge1$. The generic tail is $1+O_s(1/Y)$. Cauchy–Schwarz now bounds the mean absolute truncation error by $o_{Y\to\infty}(1)$ uniformly for large $N$. Empty products require no estimate. This proves the asserted mean.

## From counts to marks

Use disjoint cells for each type and repeat a cell once per required factorial order. The sum of the first terms in the assumption is exactly the joint factorial moment of the up and down counts. At large $N$ there is no even prime in the up window. Combining the two displays gives the limiting factorial moments
$$
\prod_i|I_i|\prod_j(|J_j|/2).
$$
These determine the independent Poisson count vector since it has finite exponential moments. More explicitly, first moments give tightness, higher moments ensure convergence of each moment along subsequential limits, and the resulting nonnegative factorial expansions recover the exponential generating function near zero. Both parities yield the same limit. The [first-round theorem](../ram1/proof.md) now applies to the actual infinite-future labels. Thus each fixed $r\ge1$ has limiting overlapping start frequency $(1/2)(2/3)^{r-1}$ for a run of $r$ Ramanujan primes among ordinary primes in the dyadic range. The frequency is the same up to a growing cutoff by dyadic summation and the prime number theorem.

## A distance law for A194184

Write $p^+$ for the next ordinary prime after $p$. If $S_n$ tests the permanent threshold $n$ only at primes, then $S_{i+1}=R_i^+$. Indeed $D(R_i)=i$ and immediately before every later prime $D\ge i$, so upon its rise the level is at least $i+1$. This is the [earlier threshold identity](https://github.com/accorneroluca/open-math-agents/blob/5a3dac246dec84b9c5030bbcf5e3e5deb01fde9b/research/oeis-a194184/RamanujanRuns.md). Put
$$
K_i=\pi(R_{i+1})-\pi(R_i)-1,\quad
A_{i+1}=R_{i+1}-S_{i+1},\quad H_i=R_i^+-R_i.
$$
For a uniform $i$ with $R_i\in[N,2N)$ the vectors $(K_i,H_i/L,A_{i+1}/L)$ converge, jointly at any fixed number of successive indices, to independent copies of $(K,H,A)$ where
$$
\Pr(K=k)=\frac23 C_k(2/9)^k,\quad H\sim\mathrm{Exp}(3/2),\quad
A\mid K=k\sim\mathrm{Gamma}(2k,\text{rate }3/2).
$$
Here shape zero means a point mass at zero, and $H$ is independent of $(K,A)$. To verify this, the first event after a surviving up must be another up. It consumes one of the $2k+1$ independent exponential times from the first-round block law. The remaining $2k$ times sum to $A$ in the limit. In particular $A$ has an atom $2/3$ at zero. This reasoning counts ordinary prime indices and Ramanujan indices under their respective sampling laws.

The limit also determines the first moment without a prime-gap tail hypothesis. The empirical mean of $(H_i+A_{i+1})/L$ tends to $2$, since successive full gaps telescope over the dyadic range, the first and last boundaries cost $o(N)$ by $R_i\sim 2i\log i$, and the anchor count is asymptotic to $N/(2L)$. The limit has mean $(2\mathbb E K+1)/(3/2)=2$. Hence these nonnegative total lengths are uniformly integrable, as are both pieces. In particular the empirical mean of $A_{i+1}/L$ tends to $4/3$. Therefore
$$
\sum_{i:R_i\in[N,2N)} A_{i+1}\sim 2N/3,\qquad
\sum_{n\le M} A_n\sim (4/3)M\log M.
$$
For the second formula, sum dyadic shells below $R_M$ with $R_i<R_M$. The part below a fixed small fraction of $R_M$ is bounded by telescoping the full gaps, then let the fraction decrease to zero. Integer rounding of shell endpoints affects only boundedly many gaps per fixed set of shells, each $o(R_M)$. Finally use $R_M\sim 2M\log M$. This step requires first-moment convergence. Distributional convergence alone would allow a vanishing fraction of gaps to dominate the sum.
