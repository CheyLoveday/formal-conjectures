### 1) Keywords / theorem families

* Erdős #367, #935, consecutive integers, powerful parts, full prime powers, $r$-full parts, fixed blocks, radical of a product, finite differences, Davenport–Zannier, Shabat, Schur–Hensel, $351/301$, $2458/2107$, $1603/1425$.
* Ramanujan and generalized Ramanujan primes, Labos primes, stability thresholds, future minimum, exponent-one primes, short intervals, consecutive gaps, exceptional intervals, $17/30$, $2/15$, Selberg integral, maximal function.
* Search date 15 December 2026. The [assessment](README.md) separates a stated theorem, a direct implication, a related method and a search miss. The question is what earlier sources already supplied, irrespective of their peer-review status.

### 2) Candidate approaches

* Compare definitions and inequalities in both directions before comparing words. Count sites, check that exponents are retained in full, translate $k$ to $\ell+1$, then fix $k$ before taking the limsup.
* Apply the strongest relevant earlier inputs to the proposed deductions. Test whether a change of variables or retaining a published error term already produces the claim. In the almost-all problem compare the order of the quantifiers over $x$ and $h$.
* Search neighbouring problems and independent repositories. Check both the body of a preprint and later repository changes. Here a README added a stronger theorem absent from the PDF.

### 3) Hinge lemmas (L1..Ln) with dependencies

* **L1 · REUSED.** [Shorey–Tijdeman, Theorem 8.1(b)](https://arxiv.org/pdf/1612.05438v1#page=10) gives the radical lower bound for fixed $k\ge2$ using abc.
* **L2 · REUSED.** L1 and the prime valuation inequality give the full-part upper exponent. [Andrei's introduction](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/80d43ab8ca790d471f3210017c0e520e709d9a13/rfull-consecutive.tex#L42-L56) makes the implication explicit. At $k=1$ use $B_r(x)\le x$.
* **L3 · REUSED.** [Andrei, Theorems A and C](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/80d43ab8ca790d471f3210017c0e520e709d9a13/rfull-consecutive.pdf) give the lower limit for every $r\ge2$. Add L2 for equality.
* **L4 · REUSED.** [Gupta](https://data.palomar-registry.org/entries/PALOMAR-2026-12-09-000004-v1.json) and [Andrei, Theorem D](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/80d43ab8ca790d471f3210017c0e520e709d9a13/rfull-consecutive.tex#L108-L112) give the odd pair input in the common range. [Theorem F](https://github.com/IulianRobert94/erdos367-rfull-consecutive/blob/6cfe6aa39dddbcd1bbe9e44a818a4f6c424bc8a7/README.md#L41-L95) improves it for odd composite exponents. See the [independent derivation check](composite-check.md).
* **L5 · PROVED as a corollary.** L4 and Andrei's Lemmas 1 and 2(ii) imply the [three-site bounds](README.md). No abc input.
* **L6 · REUSED.** [Venkat, §§2, 4 and 5](https://hexagonmath.org/pdf/2611.00598v1#page=5) gives the future-minimum identity and localization argument. The finite-height statement suffices for the Ramanujan count.
* **L7 · PROVED as a corollary.** L6 with [Guth–Maynard, Corollary 1.3](https://arxiv.org/pdf/2405.20552v2#page=3) gives the all-start estimate, retaining the integral error.
* **L8 · PROVED as a corollary.** The identity from L6 with [Corollary 1.4](https://arxiv.org/pdf/2405.20552v2#page=3) gives the simultaneous almost-all estimate by the [one-length argument](implication-test.md). L7 is unnecessary for that alternative argument.
* **L9 · REFUTED.** Monotonicity of $D(x)$ fails at $5,6$. Use the minimum or the two monotone prime counts separately.
* **L10 · OPEN in this review.** Exact attainment of $r/(r-1)$ at a fixed length for odd $r\ge7$ does not follow from L3 or L5. Priority for the precise simultaneous local Ramanujan statement is undetermined.

### 4) High-risk lemmas

* **L1–L3.** A bound for a power-free part has different content from a sitewise full-part bound. Check the radical formulation. [Henriksson's result](https://zenodo.org/records/24749108) uses the integer-base Lang–Waldschmidt conjecture, a different premise. All uses of abc in this assessment are explicit.
* **L4–L5.** An iteration using an ever wider interval gives no fixed-length sharpness. Fractions derived from the stronger pair require the later update to the source. Neither source's existence alone certifies a Lean build here.
* **L6–L8.** All offsets in a product problem and all future dyadic counts have different hypotheses. A separate exceptional set at every length cannot simply be summed over all lengths. For the single-length method check the two starts, the positivity bounds, uniformity in the length and the remote tail. The stronger benchmarks in the [implication test](implication-test.md) explicitly assume RH.
* **Near matches.** [Sondow, Nicholson and Noe](https://arxiv.org/pdf/1105.2249v2) study bounds, runs and gaps. [Paksoy, Theorem 2](https://arxiv.org/pdf/1210.6991v2#page=4) concerns proportional intervals. [Axler, Proposition 5.1 and Theorem 5.3](https://arxiv.org/pdf/1401.7179v2#page=17) give global estimates with a resulting $O(x/\log^2 x)$ error, too large for direct subtraction at power-short lengths. [Danesh's abstract](https://www.cambridge.org/engage/coe/article-details/6a61ffd6d1922e37d5bd73d1) addresses stability and computation. [Ma and Zhang](https://zenodo.org/records/24638000) study $R_n-L_n$ for Labos primes $L_n$, a different gap. [The 2020 question](https://math.stackexchange.com/questions/3578667/ramanujan-primes-in-short-intervals) supplies motivation.

### 5) Counterexample targets

* **L2.** Try $8,9,10$. The powerful part of their product is 144, while the product of powerful parts is 72. Only divisibility is needed.
* **L5.** With $x=3$ and $y=7$, reversing the sign at $r=7$ fails modulo 3. Keeping the plus sign but using $r=8$ fails modulo 4. Check the lift on both complete guaranteed powers, including the largest supplied ninth-power example.
* **L6–L9.** Test $D(5)=2$ and $D(6)=1$. At a good $x$, permit a bad $x+h$ in the almost-all argument. The proof needs every future increment from $x$ and its half-scale counterpart. Check half-integer starts and lengths shorter than the auxiliary averaging length separately.
* **Originality.** An earlier theorem with the same exceptional set for all lengths, even for a more general family containing the dyadic ratio, would change the remaining assessment. A lower bound at three sites exceeding the transferred exponent would also change the comparison. Neither is excluded by this search.

### 6) Handoff bundle update

* **Statement.** Use the [original portfolio](https://github.com/CheyLoveday/formal-conjectures/tree/3da5e54d9b7dd05a15eae7b7d8e182f528e742eb/research/closure-portfolio-2026-12-15), [#367 proof](../closure-portfolio-2026-12-15/proofs/e367/proof.md), [Ramanujan supplement](../closure-portfolio-2026-12-15/consequences/ramanujan.md) and [refinement](../closure-portfolio-2026-12-15/consequences/refinement.md). The [upstream #367 file](https://github.com/google-deepmind/formal-conjectures/blob/0b3f236e5a2c4f02e0759dcfd338bbdb151af4cf/FormalConjectures/ErdosProblems/367.lean) matches the portfolio input byte for byte.
* **Assumptions and order.** L1 → L2, then L2 + L3 for equality. L4 → L5 independently. L6 → L7 or L8 with the respective prime estimates. Treat L9 as an adverse control, L10 as unresolved. Mathematical deductions in the review have no new Lean or SnakeMath receipt.
* **Chronology.** Compare [Hughes's June post](https://www.erdosproblems.com/forum/thread/367#post-6910), [Gupta's PR opened 1 December and merged 13 December](https://github.com/google-deepmind/formal-conjectures/pull/8897), Andrei's 2 December draft and 5 December update, and the [9 December registry record](https://data.palomar-registry.org/entries/PALOMAR-2026-12-09-000004-v1.json). Dates describe the public records checked. They do not establish private discovery dates.
* **Search scope.** Web and academic searches, GitHub repositories and upstream PRs, problem discussions, Palomar, arXiv, OpenAlex, Crossref, zbMATH Open, DataCite and Zenodo. Searched repository terms included erdos-367, erdos367, “r-full parts” and “Ramanujan primes”. The search included the numerical exponent, short-interval and moving-minimum terminology and references within the closest matches. Two research agents searched the two topics separately. Two agents reviewed the Ramanujan transfer. These were internal checks.
* **Search counts.** OpenAlex works search through 15 December 2026 returned 137 records for “Ramanujan primes”, 8 for “Ramanujan prime” AND “short interval”, 6 for “powerful parts” AND “consecutive integers”, and 0 for “r-full parts” AND “consecutive”. The last miss despite Andrei's repository shows an indexing gap. Crossref title searches returned 80 records each at the requested cap for “Ramanujan primes” and “r-full parts of consecutive integers”. These are discovery counts with overlap and false positives. We inspected selected primary results and did not read every returned paper.
* **Limits.** Hughes's public [repository](https://github.com/scottdhughes/erdos367/tree/6666c2f1bf7be45a2b91e70a24b1f1a2ab8b672b) and forum post were accessible. We did not locate his complete accompanying paper. Some records were available only as abstracts or metadata. Cambridge Open Engage and Math Stack Exchange returned HTTP 403 to curl. Both were readable through web search, and neither is a proof input. Recent drafts, unindexed material, differently worded results and unpublished work may be missing. No author contact or external peer review was undertaken.
* **Replay and adverse tests.** Run the commands below from this directory. The offline run checks the three portfolio document hashes against their manifest, the catalogue hash, exact table, input divisibilities, parity and sign failures, and L9. The second run downloads the [21 pinned sources](source-pins.json) and checks lengths, SHA-256 digests and the four input pairs. It executes no downloaded code. A hash confirms file identity only.

~~~sh
python3 -E -B check.py | diff -u checks.json -
python3 -E -B check.py --sources
~~~
