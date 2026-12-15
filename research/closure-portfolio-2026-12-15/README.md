# Five proof attacks across Formal Conjectures

15 December 2026 · [Source snapshot d7374a80](https://github.com/google-deepmind/formal-conjectures/tree/d7374a80e898669310656782dac731c1739a4665) · [Frozen plan](PLAN.md) · [Replay](REPLAY.md)

**Five ordinary mathematical arguments cover eight catalogue statements.** The A113258 statement is false. The other seven are affirmative with the inputs below. Earlier work already addresses these questions. The results worth examining first are the three-site construction for odd exponents and the short-interval consequences of the Ramanujan prime description. No claim of priority, downstream Lean validation, publication or upstream acceptance is made.

## Read the results

| Target | Conclusion | What to inspect |
|---|---|---|
| [Erdős 367(i)](inputs/367.lean) | For every fixed block length, the product of powerful parts is at most $n^{2+o(1)}$. | [Proof and constructions](proofs/e367/proof.md). The upper bound uses classical abc. The lower constructions are elementary. |
| [Erdős 137, multiple_powerful_factors](inputs/137.lean) | Every fixed number of singleton primes is guaranteed eventually, uniformly over all positive offsets. | [Interval proof](proofs/e137/proof.md) and [sharp threshold](proofs/e137/threshold.md). The global statement uses classical abc. The main existence question is unresolved by this work. |
| [Erdős 936, all four variants](inputs/936.lean) | Each of $2^n+1$, $2^n-1$, $n!+1$, $n!-1$ is eventually nonpowerful. | [Distance theorem](proofs/e936/proof.md). With classical abc, the nearest other powerful integer on **each** side of $Z=2^n$ or $n!$ is at distance $Z^{1/2+o(1)}$. No last exception is calculated. |
| [A113258](inputs/113258.lean) | No nontrivial power occurs after the cube at index four. | [Two logarithms and finite exhaustion](proofs/a113258/proof.md). [All 2,170,044 residual pairs excluded](proofs/a113258/report.json). |
| [A190969, conjecture 1](inputs/190969.lean) | Sun's sum vanishes modulo $p^2$ for all odd primes. | [Proof](proofs/a190969/proof.md). Elementary inert case, direct ramified case, external split-prime theorem. At 3 the stronger all-prime congruence modulo $p^3$ fails. |

**Separate from the five submissions.** [An unconditional short-interval estimate](consequences/ramanujan.md) for the number of Ramanujan primes follows from Guth and Maynard. [Erdős 944](external/944.md) has an external finite-witness theorem. Five criticality definitions matched the current statement. The external proof uses a different Lean version. Neither supplement contributes to the SnakeMath count.

## Where the arguments add value

### A stronger construction for #367

Let $E_r(k)$ be the limsup of the logarithm of the product of $r$-full parts in a length-$k$ block divided by the logarithm of the start. If $r$ is odd, the three numbers centered at $(2x+1)^r$ inherit the full parts of $x$ on the left and $x+1$ on the right, and the centre contributes its entire size. This gives $E_r(3)\ge1+E_r(2)/r$. For odd $r\ge7$, setting $d=r^2-r+1$, the gain over the [catalogued general lower exponent](https://delphi.science/r/palomar/PALOMAR-2026-12-09-000004) is $1/(r^2d)$ for every $k\ge3$. At $r=7$ this takes $351/301$ to $2458/2107$. We do not infer an improvement at length two.

A second construction moves a whole length-$k$ block into a block of length $k^r+1$ ending in an exact $r$th power. Iteration and the abc upper bound prove that $E_r(k)$ tends to $r/(r-1)$ as the **fixed** length is then taken to infinity. Whether that exponent is attained at a particular fixed length for odd $r\ge7$ is unresolved here. The finite controls include actual lifted examples at $r=5,7,9$, including a 191,777-bit input, with divisibility checked on both sides.

### The exact offset in #137

[Sunay Venkat, Theorem 1.1 and sections 4–5](https://hexagonmath.org/pdf/2611.00598v1) already gives the Ramanujan-prime description, fixed-ratio profile and the $17/30$ localization exponent using abc for the global scope. That paper includes offset zero. The [Lean product](inputs/137.lean) has exactly $n$ terms and begins at $m+1$ with $m>0$. Thus its smallest allowed endpoint is $n+1$. This accounts for the shift in the answer. For all sufficiently large $k$, the least eventual threshold is $R_k-1$, where $R_k$ is the $k$th Ramanujan prime. The block with $m=1$ and $n=R_k-2$ is a matching failure. No effective onset is claimed.

Our proof uses a six-site polynomial identity and one fixed abc exponent $1<q<6/5$ for the minimum. It separately obtains a uniform logarithmic weight law with full abc. A simultaneous short-interval comparison localizes every minimizing offset below $n^{2/15+\varepsilon}$ for a density-one set of lengths. The [short-interval supplement](consequences/ramanujan.md) removes the block problem altogether to count Ramanujan primes in those intervals.

For Ramanujan primes themselves, [the integral refinement](consequences/refinement.md) gives a main term of $h/(2\log x)$ in $(x,x+h]$ for $x^{17/30+\varepsilon}\le h\le x$ at all sufficiently large starts. It holds simultaneously down to $x^{2/15+\varepsilon}$ at almost every integer start. [Finite controls](consequences/checks.json) compare a backward minimum with a forward walk through one million. [Laishram’s bound as recorded by Sondow, Nicholson and Noe](https://cs.uwaterloo.ca/journals/JIS/VOL14/Noe/noe12.pdf#page=1) gives $R_j<p_{3j}$, so the first 26,166 thresholds are determined within that sieve. They end at 688,067. This checks endpoint handling, with no numerical claim about when the asymptotics take effect.

The main #137 question asks whether **even one** powerful product of length at least three exists. Finiteness of all exceptional pairs leaves that question undecided. Similarly an abc finiteness reduction does not answer the existential Erdős #366 question. This campaign makes no new closure claim for #366 or A399995.

## Mathematical inputs and credit

* The three Erdős submissions use [the constant-form abc declaration](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean#L37-L52). [Andrew Sutherland's independent record](https://math.mit.edu/~drew/abc/) reports every check passing on ClassicalABC. The distinct challenge MinimalFourTermException is unused. We matched the source bytes and read the hypotheses. We did not replay those kernels.
* [Prizmic](https://zenodo.org/records/25135074) supplies the binomial cancellation method for #367. [Earlier work on #936](https://www.erdosproblemaday.com/report/936) records abc reductions. The local source research/erdos-abc-four/paper/Factorials.md, SHA-256 3a7e9d27841da374f2ec37833b9aa7f5f5cb684265b41f3a09fc713b6c9ee4b2, supplies the common shift and fixed-block arguments. They are proved within this package.
* [ASA](https://github.com/CheyLoveday/ASA/blob/ff38c5ce6245fedadb738234cbfc39ff85989d55/research/reference-reconciliation/README.md#compared-operations) supplies the prime-power occupancy perspective. [SPRoUT](https://github.com/CheyLoveday/sprout/blob/7de4718d584ef6b431543597aac6a571748bd277/maths/reconstruction-and-transfer.md#L283-L315) motivates retaining the site of each valuation. The [Ledger](https://github.com/CheyLoveday/E364_RESULTS_LEDGER/blob/23a1b5dc89ef274347cd4ddb0f6c042717d92905/docs/P0137_RESULTS_AND_USAGE.md) and [erdos-code](https://github.com/CheyLoveday/erdos-code/blob/6086e1cb42c6f9d05e3b69d493fc85def693cf18/docs/research/p0366-odd-connector-valuation-1.md) give restricted searches and valuation examples, with no universal premise imported from them. [Exact source pins](evidence/sources.json).
* [The earlier A113258 disproof](https://lefttosolve.com/p/OeisA113258.conjecture) and the [OEIS Open results](https://tadamcz.com/oeis-open/) predate this work. A190969 uses [Wiseman's split theorem](https://data.palomar-registry.org/entries/PALOMAR-2026-12-04-000075-v1.json). An open tag in a snapshot does not establish novelty.

## Evidence boundary

ODskills guided the source comparison, attack selection, reductions and audits. SnakeMath applied the reserved submissions with hash-bound reviews and produced [this packet](evidence/research.zip). Changing the selection from [all five](evidence/assess-admissions.json) to [the two OEIS submissions](evidence/assess-no-abc.json) to [no submissions](evidence/assess-none.json) gives five, two and zero supported claims. The selection is explicit. SnakeMath does not infer the abc dependency from mathematical text. [Reproduction and checks](REPLAY.md) distinguish verification of bytes from formal proof.
