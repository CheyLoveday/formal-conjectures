# How long can a prime look Ramanujan?

15 December 2026 · [Plan](PLAN.md) · [Six exact targets](inputs/targets.json) · [Originality review](ORIGINALITY.md) · [Erdős #367](#erdős-367) · [Replay](#replay)

**Any fixed look-ahead of $C\log p$ gives false positives on a positive proportion of ordinary primes.** We also obtain a positive proportion of adjacent prime pairs that are both Ramanujan, and runs of at least $c\log\log X$ consecutive non-Ramanujan primes in every sufficiently large dyadic interval. These are unconditional mathematical arguments, reviewed by separate agents. The estimates use earlier sieve results. External review, priority and Lean verification remain outstanding.

## Start here

Write $D(t)=\pi(t)-\pi(t/2)$. At a prime $p$, this counts the primes in $(p/2,p]$. The prime $p$ is Ramanujan precisely when $D(u)\ge D(p)$ for **every** $u\ge p$. Call such primes $R$ and all other primes $B$.

* **[Delayed failure](proofs/ram3/delay.md).** Fix $C>0$ and a positive integer $M$. In every sufficiently large $[X,2X)$, at least $\delta(C,M)X/\log X$ primes pass the test through $p+C\log p$ but later fall at least $M$ levels below $D(p)$. Here $\delta(C,M)>0$ can be very small. The [shorter proof](proofs/ram3/proof.md#5-additional-arguments-and-finite-controls) uses only a trailing portion of the [long interval construction](proofs/ram3/long-void.md).
* **[Runs among ordinary primes](proofs/ram3/proof.md).** For every fixed $m\ge1$ and $\varepsilon>0$, every sufficiently large interval $[X,X+Y)$ with $X^{7/12+\varepsilon}\le Y\le X$ has $\gg_{m,\varepsilon}Y/\log X$ starts of $m$ successive $B$ labels and $\gg_\varepsilon Y/\log X$ starts of $RR$. The primes in each window lie inside that interval. The proofs also cover ratio $1/d$ with $d\ge2$ integral, giving $d$ successive $R$ labels.
* **[Growing runs](proofs/ram3/proof.md#3-growing-runs-on-a-dyadic-interval).** For $1\le m\le c\log\log X$, the number of $B$ starts of length $m$ inside $[X,2X)$ is at least $(X/\log X)\exp(-\exp(C_1m))$. With $c$ sufficiently small, even the top length gives $X^{1-o(1)}$ starts. Starts may overlap.
* **[Distinct gaps and A194184](proofs/ram3/distinct.md).** Write $R_i^+$ for the next ordinary prime after $R_i$. The term $A_{i+1}=R_{i+1}-R_i^+$ measures the distance still to travel to the next Ramanujan prime. For arbitrary fixed $C>0,M\ge1$, at least $\gg_{C,M,\varepsilon}X^{13/15-\varepsilon}$ distinct Ramanujan gaps inside $[X,2X]$ have $A_{i+1}>C\log X$ and at least $M$ intervening ordinary primes. The sum of these terms is $\gg_{C,M}X$. The improvements at the end of that note explicitly assume RH.

**Open here.** The proofs give positive lower density for *zeros* of [A194184](https://oeis.org/A194184), where two Ramanujan primes are adjacent. They leave positive lower density of the *nonzero* terms unresolved. For the classical ratio, the unconditional argument for adjacent pairs does not establish arbitrarily long runs of $R$ or even a positive proportion of triple starts.

## Why the matching helps

Read a rise at each prime and a fall at twice each prime. Each fall cancels the most recent uncancelled rise. The cancelling fall is exactly the **first** drop below the level of that rise. A rise that survives forever is an $R$.

To obtain many long delays, suppress ordinary primes across a long interval and detect doubled primes in its later portion. The first detected fall cancels a rise from before the interval. That prime had to survive the entire initial portion. The remaining falls give the depth, and distinct matching falls give distinct primes. The key estimate is that a positive fraction of integer origins have this configuration. Counting origins alone would overcount by a factor of order $\log X$.

For runs, a string of $m$ falls cancels $m$ rises. Earlier falls may have removed other rises in between them. Starting at the prime removed by the last fall, every intervening prime has already been cancelled. This supplies $m$ consecutive $B$ labels. In a long interval the two labels occur in asymptotically equal numbers. The difference between the counts of $BB$ and $RR$ is therefore negligible compared with the number of primes. A positive proportion of $BB$ implies a positive proportion of $RR$.

The [conditional analysis](proofs/ram1/proof.md) gives a complementary picture. If the two types of local event converge jointly to the specified independent Poisson processes, one can pass to the permanent marks by taking the limit at each fixed horizon **before** sending the horizon to infinity. Under the [averaged mixed tuple hypothesis](proofs/ram2/proof.md), the normalized A194184 distances have a limiting atom of mass $2/3$ at zero and a mixture of gamma laws elsewhere. In particular $\sum_{j\le N}A_j\sim(4/3)N\log N$ under that hypothesis. The unconditional delay theorem explains why any one fixed horizon remains insufficient.

## Erdős 367

**The fixed-length $7/6$ target remains open.** Let $B_7(n)$ retain every entire prime power whose exponent in $n$ is at least seven. The goal is one fixed $k$ with
$$
\limsup_{n\to\infty}
\frac{\log\prod_{i=0}^{k-1}B_7(n+i)}{\log n}\ \ge\ \frac76 .
$$
The letter $B$ here denotes an arithmetic function. The labels in the preceding sections play no role in this problem. The [source statement](inputs/367.lean) and [previous comparison](https://github.com/CheyLoveday/formal-conjectures/tree/45f36c4b6835a20643c86d18bd93b157ead99589/research/closure-portfolio-2026-12-15-originality) distinguish this sharpened target from other versions of #367. The combined three-site lower exponent $2458/2107$ is still short by $1/12642$. The matching upper exponent imports abc.

1. The [two-pole criterion](proofs/full1/proof.md) would suffice. Rational critical values place the contributions at fixed integer offsets. Grouping all critical points over one value before specialization prevents counting a factor twice. The zero middle coefficient rules out pole orders three and six.
2. The [order-nine proof](proofs/full2/proof.md) treats equal and distinct critical values separately. The latter forces a nonsquare which the simultaneous local tests make square.
3. The [order-twelve proof](proofs/full3/proof.md) closes every partition of four critical points within this construction. [Small fibres](proofs/full3/split.md) fail a 3-adic test on 729 reductions. A triple fibre requires a rational trace satisfying a polynomial with no root modulo 13. A [separate symmetry test](proofs/full3/symmetric.md) gives a second obstruction at 5.

The next eligible pole order is 15, or degree 30 as a rational map. The repeated reduction $(T-1)^5$ already survives the order-twelve method's modulo-nine test. A useful next check is to impose equality of critical values **before** lifting the surviving residues, including coincident reductions. No proof excludes higher orders or constructions outside this criterion.

## What ran

The [plan](PLAN.md) preceded reservations. ODskills guided the bounded rounds, structural invariants, dependence tests and adverse examples. The controller assigned work to three specialist agents and changed the next attack after review. SnakeMath ran its round and campaign workflows with six predeclared cards. There were no automatically generated child cards. Independent reviewers checked the submitted bytes, with separate arithmetic or source comparisons. The [reviews](records/reviews) are agent assessments.

| Round | Ramanujan result | Seventh-full result |
|---|---|---|
| [1](evidence/workflow1.json) | The permanent marks transfer under a local process hypothesis. This left an arithmetic input. | A sufficient criterion and the first two exclusions. |
| [2](evidence/workflow2.json) | A [conditional distance law](proofs/ram2/proof.md) and a separate [unconditional sieve](proofs/ram2/maynard.md). The latter justified changing the main approach. | The order-nine exclusion forced the search to four critical points. |
| [3](evidence/workflow3.json) | Uniform sieve parameters, delayed failures and distinct-gap counts. | All order-twelve cases excluded. No fixed-length witness. |

The [final assessment](evidence/assessment.json) selects the two conditional implications, the sufficient criterion and the unconditional local theorem. Only the conditional second implication uses the first as a SnakeMath premise. The [isolated unconditional selection](evidence/assess-ram3.json) needs neither conditional implication. The fixed-block attempts remain OPEN, with no derivation submitted. SnakeMath checks evidence and dependencies under an explicit local admission policy. No Lean build, native proof assurance, external acceptance or release was requested by the campaign.

## Replay

The [downloadable bundle](../ramanujan-367-2026-12-15.zip) includes the proofs, inputs, checkpoints, [source hashes](evidence/sources.json), [native packet](evidence/research.zip) and [verifier](verify.py). From the extracted campaign directory run either command.

~~~sh
python3 -E -B verify.py --checks-only
python3 -E -B verify.py
~~~

The first uses Python 3.10 or later and the standard library. It checks hashes, the event history, reviewed returns, packet contents and five mathematical programs. The second also requires SnakeMath 0.1.0a5 on PATH. It regenerates all three archives, compares plans, assessments and six frontiers and tests policy, checkpoint and target changes. This uses frozen checkpoints without the live journal. Execution used Snakemake 9.20.0. The installed SnakeMath release lacks the newer workflows --check flag. Workflow discovery, dry runs and real workflow execution succeeded.

The [finite panel](proofs/ram3/checks.json) contains 17,984 primes through 200,000, including 8,392 Ramanujan primes. The 363 good origins for length 40 belong to just 51 distinct Ramanujan gaps. The [arithmetic checker](proofs/ram3/check.py) also keeps the length-80 comparison. These examples illustrate the counting issue. None estimates the constants in the asymptotic proofs.

Files under inputs are frozen copies or the local target list. Historical relative links in those copies resolve at their [original repository locations](https://github.com/CheyLoveday/formal-conjectures/tree/45f36c4b6835a20643c86d18bd93b157ead99589/research). The [source map](evidence/sources.json) gives their exact paths. The extracted package uses the local copies for all checks.
