# Originality review of Erdős #367 and the Ramanujan-prime estimates

15 December 2026 · [Portfolio as first pushed](https://github.com/CheyLoveday/formal-conjectures/tree/3da5e54d9b7dd05a15eae7b7d8e182f528e742eb/research/closure-portfolio-2026-12-15) · [Search record](SCOUT.md) · [Ramanujan implication test](implication-test.md) · [Exact comparisons](checks.json)

**I would make no priority claim for either result.** The strongest candidate for a previously unstated application is the simultaneous Ramanujan-prime count for almost every starting integer. It takes a short argument to transfer an existing prime estimate to that setting. For #367, a prior draft already gives the limiting theorem and contains both ingredients for the three-site gain. The review also improves the portfolio's numerical comparison for odd composite exponents.

| Claim in the portfolio | Closest earlier evidence | Assessment |
|---|---|---|
| #367(i) and the general upper exponent | [Shorey–Tijdeman, §8.1](https://arxiv.org/pdf/1612.05438v1#page=9) and [Andrei, introduction](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/80d43ab8ca790d471f3210017c0e520e709d9a13/rfull-consecutive.tex#L42-L56) | Known with the abc input. The precise vanishing exponent also has prior implementations. |
| Limit as block length tends to infinity | [Andrei, Theorem C](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/80d43ab8ca790d471f3210017c0e520e709d9a13/rfull-consecutive.tex#L100-L106) for odd exponents and [Theorem A](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/80d43ab8ca790d471f3210017c0e520e709d9a13/rfull-consecutive.tex#L67-L75) for even ones | Same conclusion, same order of limits. The portfolio has an alternative construction. |
| Three-site bound including $2458/2107$ at $r=7$ | [Andrei, Theorem D and Lemmas 1–2](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/80d43ab8ca790d471f3210017c0e520e709d9a13/rfull-consecutive.tex#L108-L135) | Direct corollary. No earlier explicit display of this fraction found in the sources searched. |
| Ramanujan primes, every start, exponent $17/30+\varepsilon$ | [Venkat, §5 after (5.1)](https://hexagonmath.org/pdf/2611.00598v1#page=5) and [Guth–Maynard, Corollary 1.3](https://arxiv.org/pdf/2405.20552v2#page=3) | Immediate application with error terms retained. |
| Almost every start, **all lengths together**, exponent $2/15+\varepsilon$ | [Guth–Maynard, Corollary 1.4](https://arxiv.org/pdf/2405.20552v2#page=3) and the future-minimum identity | No exact earlier statement located. A one-length estimate suffices by the [transfer below](implication-test.md). Both exponents come from ordinary primes. |
| Integral error, two-sided intervals and gaps | [Earlier use of geometric grids and integral approximation](https://zenodo.org/records/24744616), [ordinary-prime gap argument](https://arxiv.org/pdf/2505.24017v1#page=4) | Routine refinements or consequences once the local count is available. |

## Erdős #367

Use the [portfolio definitions](../closure-portfolio-2026-12-15/proofs/e367/proof.md). The full part $B_r(m)$ retains the **entire** prime power when the exponent is at least $r$. Write $P_{r,k}(x)$ for the product over $k$ sites starting at $x$, and $E_r(k)$ for the limsup of $\log P_{r,k}(x)/\log x$ as $x\to\infty$. In Andrei's notation the index is $\ell=k-1$. This shift matters even for two and three sites.

### Two results already on record

* **Upper bound.** [Shorey–Tijdeman, equation (12) and Theorem 8.1(b)](https://arxiv.org/pdf/1612.05438v1#page=9) give the binomial cancellation and the abc radical estimate for fixed $k\ge2$. For $W=\prod_{i<k}(x+i)$, prime valuations give $P_{r,k}^{r-1}\mid(W/\operatorname{rad} W)^r$. This gives the claimed upper exponent $r/(r-1)$ without identifying the full part of $W$ with the product of the sitewise full parts. The latter can be smaller. For $r=2$ the exact conversion using the positive part of $\log P/\log x-2$ also appears in [Khimba's account crediting Left to Solve](https://github.com/steven-khimba/palomar367/blob/fc7eca507e6365f073981286848dac09f1215be1/README.md#L17-L26). See also [Hughes](https://github.com/scottdhughes/erdos367/tree/6666c2f1bf7be45a2b91e70a24b1f1a2ab8b672b), [Prizmic](https://zenodo.org/records/25135074) and [CRX](https://github.com/max-otc/crx-erdos-367/blob/26af47608c3a5fde079024d6ee06e3da20d68d8b/README.md).
* **Long blocks.** [Andrei's draft of 2 December](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/80d43ab8ca790d471f3210017c0e520e709d9a13/rfull-consecutive.pdf) already gives the unconditional lower limit $r/(r-1)$ and equality using abc. For even $r$ two sites already suffice. Our transformation $k\mapsto k^r+1$ uses the sites $y^r-i^r$ with $y=x+k$. His odd-power recurrence uses alternating offsets. We found no identical presentation of the whole-block transformation. Its limiting conclusion is the same. Neither argument exchanges the two limits.

### What the three-site improvement really uses

[Gupta's original statement](https://github.com/google-deepmind/formal-conjectures/blob/74825e944506857970023fc8a412068987d38a7f/FormalConjectures/ErdosProblems/367.lean#L158-L179) in [PR 8897](https://github.com/google-deepmind/formal-conjectures/pull/8897) and [Andrei's Theorem D](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/80d43ab8ca790d471f3210017c0e520e709d9a13/rfull-consecutive.tex#L108-L112) supply the same pair input on the relevant range. See also [Gupta's registry entry](https://data.palomar-registry.org/entries/PALOMAR-2026-12-09-000004-v1.json). We credit both without deciding priority between them.

For odd $r\ge7$, set $d=r^2-r+1$ and $\beta=1+(r^2+1)/(rd)$. The earlier pair bound is $E_r(2)\ge\beta$. In [Andrei's Lemma 2(ii)](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/80d43ab8ca790d471f3210017c0e520e709d9a13/rfull-consecutive.tex#L119-L135) take $t=x+1$ and $c=-1,0$. With $y=2x+1$ these give $x\mid y^r-1$ and $x+1\mid y^r+1$. [His Lean source](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/80d43ab8ca790d471f3210017c0e520e709d9a13/lean/OddLongBlock.lean#L75-L82) even has the integer-shift identity. Lemma 1 transfers both full parts, and $B_r(y^r)=y^r$. Since $\log(y^r-1)\sim r\log x$, the resulting inequality is

$$
E_r(3)\ge 1+E_r(2)/r\ge 1+\beta/r=\beta+\frac{1}{r^2d}.
$$

At $r=7$, Andrei's explicit Theorem C with $L=2$ gives $57/49$ for three sites. The pair bound alone gives $351/301$ for every $k\ge2$. The combination gives $2458/2107$ for every $k\ge3$. The gain over the pair bound is exactly $1/2107$. It improves the displayed catalogue bound **on that smaller domain**. It leaves the two-site problem unchanged.

### Stronger input for odd composite exponents

The [5 December README update, Theorem F](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/6cfe6aa39dddbcd1bbe9e44a818a4f6c424bc8a7/README.md#L41-L95) postdates Andrei's PDF. For $a\mid r$ put $D=(r^2-a(r-1))(a(r-1)+1)$. The stated pair exponent is $r/(r-1)-1/((r-1)D)$. Inserting this in the very same transfer yields

$$
E_r(k)\ge \frac{r}{r-1}-\frac{1}{r(r-1)D},\qquad k\ge3.
$$

Indeed $D-rd=(a-1)(r-a)(r-1)^2$, positive at every proper divisor $1<a<r$. The table compares lower bounds, with no optimality claim.

| $r$ | $a$ | Portfolio three sites | Earlier pair input F | Three sites using F |
|---|---|---|---|---|
| 9 | 3 | $6652/5913$ | $1603/1425$ | $14428/12825$ |
| 15 | 5 | $50866/47475$ | $11791/11005$ | $176866/165075$ |
| 21 | 7 | $194944/185661$ | $44563/42441$ | $935824/891261$ |

We checked the [degree and divisibility argument](composite-check.md) and independently evaluated all four [published ninth-power inputs](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/6cfe6aa39dddbcd1bbe9e44a818a4f6c424bc8a7/verification/composite-r/instance_r9.txt) with exact integers. The infinite conclusion uses the arithmetic argument. The finite examples only test the implementation.

## Ramanujan primes

Let $D(u)=\pi(u)-\pi(u/2)$. The key identity is $\pi_R(x)=\min_{v\ge x}D(v)$ at integer arguments. [Venkat's paper of 18 November](https://hexagonmath.org/pdf/2611.00598v1#page=5) already controls the displacement of this minimum on the relevant range. Subtract at both endpoints and keep the error in [Guth–Maynard](https://arxiv.org/pdf/2405.20552v2#page=3). This gives the every-start assertion directly. Neither counting result needs abc. The separate application to unrestricted products of consecutive integers does use it.

The [portfolio supplement](../closure-portfolio-2026-12-15/consequences/ramanujan.md) and [integral refinement](../closure-portfolio-2026-12-15/consequences/refinement.md) have a finer quantifier in their second assertion. Outside $O_\varepsilon(N\exp(-c(\log N)^{1/4}))$ integer starts $x\in[N,2N)$, the same start works for **every** integer $x^{2/15+\varepsilon}\le h\le x$. The count in $(x,x+h]$ equals the integral of $1/\log u-1/(2\log(u/2))$ there up to $O_\varepsilon(h\exp(-c(\log N)^{1/4}))$.

A fixed-length almost-all estimate alone cannot be applied blindly at the moving endpoint $x+h$. The portfolio uses a grid. [Banazadeh, §3.4 and Corollary 6](https://zenodo.org/records/24744616) used a geometric grid and Guth–Maynard for a different prime-counting question. For this review we also [derived the simultaneous result from a single length](implication-test.md) using a covering argument at $x$ and $x/2$. This isolates a useful application of the future minimum. We found no earlier explicit version with all those quantifiers, but little basis for a claim of methodological originality.

The same test gives stronger comparisons **assuming RH**. For $\Omega\to\infty$, $\Omega\le N^{1/10}$, it gives asymptotics down to $\Omega\sqrt N\log N$ for all starts and $\Omega\log^2 N$ for almost every start using the [pointwise](https://arxiv.org/pdf/1902.05065v2#page=2) and [mean-square](https://arxiv.org/pdf/2206.00433v2#page=2) estimates of Cully-Hugill and Dudek. These are our deductions under the indicated hypothesis. We have no evidence that those authors stated the Ramanujan versions.

## What to retain

Credit the #367 limit to Andrei, cite both pair sources, and describe the three-site fractions as explicit corollaries. For a substantive next advance, the hard test is a better pair construction at $r=7$ or a proof that a fixed length attains the upper exponent for odd $r\ge7$. For Ramanujan primes the strongest short note would lead with simultaneous control and state precisely what is inherited. A genuinely different target is to exploit cancellation between the two correlated prime counts beyond a termwise transfer.

[Search limits and replay instructions](SCOUT.md) document the evidential boundary. The frozen portfolio, ZIP and SnakeMath reviews are unchanged. This audit adds no Lean verification, external refereeing, upstream acceptance or certificate of priority.
