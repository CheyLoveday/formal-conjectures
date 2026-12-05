# A343099 prime-mass proof review and plan

1 December 2026. **The native norm equation gives a paper derivation of the prime-mass cutoff at $2^{34}=17{,}179{,}869{,}184$.** On the complementary interval $10^8\le d<2^{34}$, two exact computations agree that the necessary-condition sieve is empty at prime 131. This gives a route to the target with a smaller finite certificate. The new packing and density lemmas, the finite coverage theorem, and the qualification of the determinant argument are open in the native Lean development.

*Note (later completion): For the completed Lean formalization, six-checker Modal replay, and publication manuscript following this plan, see [verification/prime-mass/README.md](../../verification/prime-mass/README.md) and [paper/A343099.md](../../paper/A343099.md).*

## The exact target and the point of entry

For every natural $n\equiv3\pmod8$, the target asserts that $n$ is the sum of three distinct positive odd squares exactly when it lies outside
$\{3,11,19,27,43,51,67,99,123,163,187,267,627\}$.
The registered statement indexes the odd roots by $a<b<c$ and uses $2a+1,2b+1,2c+1$. The frozen statement blob is `6dfed3675af86c6d6841a2676fbc66831d2e4665`. [Registered statement][target]

Write `Bad d` for $d\equiv3\pmod8$ together with failure of this representation. The native `SquarefreeObstructions` gives both of the following for every squarefree bad $d$.

- Every prime divisor is $1$ or $3\bmod 8$.
- For an odd prime $p$ with $4p^2<d$, there is no nonzero root of $r^2+d\bmod p$.

The remaining native cutoff `H2` says $d<10^8$ for a squarefree bad $d$ with this prime support. To prove it, assume $10^8\le d$ and exclude the two ranges on either side of $2^{34}$. The existing `registered_after_direct_lifting` consumes exactly `SquarefreeObstructions` and this `H2`. It already uses the below-$10^8$ classification and odd-multiplier lifting. Here `H2` refers to the native four-obligation reduction. The merged upstream reduction uses the same name for a mod-16 existence statement. [Native definitions][defs] · [Native cutoff][h2] · [Quaternion obstructions][obstructions] · [Final caller][caller]

## 1. A single norm equation improves the split-prime bound

Fix a squarefree bad $d>4$. Write $h=\omega(d)$ and $M=2^h$. A split prime in the prime-mass theorem is an **odd prime** $p$ admitting a **nonzero** root of $r^2+d=0$ in $\mathbb Z/p\mathbb Z$. Native `Split d p` stores a natural-number witness and its two divisibilities. For prime $p$, reduction of the natural witness and lifting a residue to its least representative give both translations. A nonzero root implies $p\nmid d$, so $p$ is a unit modulo $d$. [Native split predicate][defs] · [Donor split predicate][massdefs]

1. **Normalize one witness per prime.** Native `transport_at_root` supplies integers $t,k$ with $k\ne0$ and $t^2+dk^2=4p^2$. Take $b_p=|t|$ and $k_p=|k|$. Then $0<k_p<p$, since $k_p\ge p$ would give $dk_p^2>4p^2$. In particular, $k_p$ is nonzero modulo $p$. The coefficient is always **4**. Set $u_p=b_p/p\bmod d$. The norm equation gives $u_p^2=4\bmod d$. The squarefree Chinese remainder theorem gives at most $M$ labels. For odd squarefree $d$, erasing 2 from `d.primeFactors` preserves its cardinality. [Native transport][transport] · [Residue labels][label] · [Root cardinality][roots]
2. **Pack each label.** For two distinct primes $p,q$ with the same label, $k_pq\ne k_qp$ by reduction modulo $p$. Put $D=4pq-b_pb_q-dk_pk_q$. The label gives $d\mid D$, and expansion of the two norm equations gives

   $$
   (b_pq-b_qp)^2+d(k_pq-k_qp)^2=2pqD>0.
   $$

   Hence $D\ge d$. The points $(b_p/p,\sqrt d\,k_p/p)$ lie on the radius-two circle in the first quadrant. For $p,q\le X$, their distance is at least $\sqrt{2d}/X$. Along this quadrant the two coordinates move in opposite directions, so the difference of their coordinates separates two points by at least their Euclidean distance. This projection ranges over an interval of length 4. Each label therefore contains at most $1+4X/\sqrt{2d}$ primes. The donor lemma `primes_per_root` gives precisely the corresponding integer-floor bound at $c=4$. [Chord identity and divisibility][chord] · [Packing lemma][packing]
3. **Supply the actual weighted consumer.** For an integer $X\ge1$, let $N_d(X)$ count the odd split primes up to $X$. Then

   $$
   N_d(X)\le M\left(1+\frac{2\sqrt2\,X}{\sqrt d}\right)
          \le 2m+\frac{5mX}{\sqrt d},\qquad m=\frac35 M.
   $$

   Indeed $2m=6M/5\ge M$ and $5m=3M\ge2\sqrt2\,M$. The `m` argument of `exclude_of_multiplicity` is real. Use `affine_weight_bound` with the split indicator, $A=2m$ and $B=5m/\sqrt d$. Apply the counting inequality at $\lfloor t\rfloor$ and use $\lfloor t\rfloor\le t$ for each real $a\le t\le b$, where $e\le a$. This produces the exact weighted sum over $(\lfloor a\rfloor,\lfloor b\rfloor]$ and the consumer's term $\log a+((\log b)^2-(\log a)^2)/2$. The published `split_weight_interval` has already combined the $c=2$ and $c=4$ families and fixed its own multiplicity. The new proof must feed the generic consumer through its `hcount` argument. [Affine partial summation][abel] · [Existing two-family bound][oldcount] · [Generic consumer][consumer]

**Controls.** For $d=11$, the split primes 3 and 5 give $(k_p,b_p)=(1,5)$ and $(3,1)$, both with label $9\bmod11$. The integer chord numerator is $660\ge330$. For $d=3$, $p=7$ has split root 2 and $(k,t)=(7,7)$ satisfies the equation. This witness fails $p\nmid k$ if the lower bound on $d$ is dropped.

## 2. The density inequality holds for every eligible $d\ge 2^{34}$

The generic consumer needs $64m\log(4d)\le\sqrt d$. With the preceding choice of $m$, it is enough to prove

$$
\frac{192}{5}\,2^h\log(4d)\le\sqrt d.
$$

**A product inequality.** The eligible primes below 64 are $S=\{3,11,17,19,41,43,59\}$. Their exact product satisfies $64^7=4{,}398{,}046{,}511{,}104\le4096\prod_{p\in S}p=4{,}541{,}305{,}663{,}488$. In the product of $64/p$ over the distinct prime divisors of $d$, factors from primes at least 64 are at most one. The other factors form a subproduct of factors greater than one from $S$. Since the product of the distinct prime divisors divides $d$, we obtain $64^h\le4096d$. This is also the `f=true` specialization of the donor's `family_product`. [Product lemma][product]

**Check the lower endpoints.** For $d\ge D\ge 2^{34}$ put $s=\sqrt{d/D}\ge1$. Then $\log(4d)=\log(4D)+2\log s\le s\log(4D)$ by $\log s\le s-1$ and $\log(4D)\ge2$. Thus $\log(4d)/\sqrt d\le\log(4D)/\sqrt D$. Use the rational bound $\log2<7/10$.

| Prime count | Lower endpoint | Exact comparison at the endpoint |
| --- | --- | --- |
| $h\le7$ | $D=2^{34}$ | $(192/5)2^7(36)(7/10)=3{,}096{,}576/25<2^{17}$. The margin is $180{,}224/25$. |
| $h=8+j$, $j\ge0$ | $D=2^{36+6j}$ from $64^h\le4096d$ | At $j=0$, $(192/5)2^8(38)(7/10)=6{,}537{,}216/25<2^{18}$. The margin is $16{,}384/25$. For general $j$, use $38+6j\le38\cdot4^j$. The left side grows by at most $2^j4^j=8^j$ and $\sqrt D$ grows by exactly $8^j$. |

This proves the density premise on the stated range. The endpoint comparison for eight primes has little room if the constants are rounded. An adverse control for the parameter substitution is $d=80{,}936{,}355{,}819=3\cdot11\cdot17\cdot19\cdot41\cdot43\cdot59\cdot73$. It is squarefree, has the required support and is $3\bmod8$. Here $\lfloor\sqrt d\rfloor=284{,}493$, while $64M\log(4d)>64\cdot256\cdot22=360{,}448$. This checks the numerical premise alone. Badness is unnecessary for the test.

The original $0.0072$ budget survives a separate arithmetic check. For $d\ge10^{12}$ and $h\le8$, monotonicity gives $2^h\log d/\sqrt d<256\cdot28/10^6<0.0072$. For $h=9+j$, the first nine eligible primes have product $5{,}422{,}735{,}839{,}873$, so $d\ge5\cdot10^{12}\,64^j$. At that endpoint the logarithm is less than $30+5j\le30\cdot4^j$ and its square root exceeds $2{,}200{,}000\cdot8^j$. The ratio is therefore below $512\cdot30/2{,}200{,}000<0.0072$. These comparisons use $\log10<7/3$ and $\log5<2$. This supplies a fallback at the original cutoff.

## 3. The determinant argument and its remaining proof obligation

Use `exclude_of_multiplicity` with $n=d$ and $m=3M/5$. The bound $d\ge2^{34}$ supplies its $2^{30}$ floor, and $d\equiv3\bmod8$ gives $4\nmid d$. Native `NoSmallSplit` supplies `hsmall`. Sections 1 and 2 above supply `hcount` and `hdensity` at paper level. Two source components carry the analytic estimates.

- `A004432Det.Primes.lemmaTwoA` bounds the total weight $T(x)=\sum_{p\le x}(\log p)/p$ by $\log x-7/3<T(x)<\log x+3/2$ for integers $x\ge2$. The consumer uses the interval $((4d)^4,(4d)^5]$ to force an inert auxiliary prime $R$. A prime in this interval exceeds $d$. [Total-mass estimates][totalmass] · [Consumer][consumer]
- `A004432Det.inert_weight_bound` takes $d\ge8192$, $R$ prime and inert, and $(4d)^4<R\le(4d)^5$. Its proof obtains a nonzero minor modulo the inert prime, applies the divisibility lower bound and the archimedean upper bound to the **same minor**, and compares them. At the adapter, `cq (4*d) = d`, so `Iinert (4*d) R` is the consumer's `inertMass d R`. The width `Sof R` is **natural-number** `R / 12` before coercion. Preserve both interval endpoints and the contributions from primes dividing $d$ and from 2. [Three determinant statements][dettypes] · [Inert bound][inert] · [Source adapter][detjoin]

Writing $I$ for the inert weight through $R$, the source estimate to qualify is

$$
I-\frac{I}{2\lfloor R/12\rfloor}-\frac{79}{18}
\le \frac9{16}\log R+\frac{25}{96}\log(4d)+\frac{25}{24}\log 2+\frac{6\log R}{R}.
$$

As a check on the final scalar argument, put $t=\log(4d)$ and $y=\log R$. The pinned consumer has $t\ge22$, $y\ge4t$, split weight at most $25y/128+9/128$, remaining weight at most $t/4+1$, and combined determinant errors at most 1. After eliminating total and inert weight, the lower bound on the contradiction margin is

$$
\frac{11}{24}\,22-
\left(\frac73+2+\frac9{128}+\frac{25}{24}\frac7{10}+\frac{79}{18}\right)
=\frac{647}{1152}>0.
$$

The separate auxiliary-prime inequality has margin at least $1751/192$ at $t=22$. These exact substitutions test the consumer's arithmetic. Its transitive Lean proof and the native adapters still need replay. The adjacent Guo paper uses a primitive quadratic character and a different inert-sum estimate. Applying its Proposition 3.1 directly would require a separate comparison of constants and prime conventions. [Prime-mass arithmetic][massarith] · [Guo, Proposition 3.1][guo]

## 4. The finite certificate for the revised cutoff

**Claim to formalize.** If $10^8\le d<2^{34}$, $d\equiv3\bmod8$, and every prime divisor is $1$ or $3\bmod8$, then some odd prime $p\le131$ admits $0<r<p$ with $p\mid r^2+d$. Every such $p$ satisfies $4p^2\le68{,}644<10^8$. This contradicts native `NoSmallSplit d`. The finite claim holds for a superset of the required squarefree cores.

Assume a counterexample to the finite claim, so it has the stated congruence and support and avoids every tested split prime. For each tested prime, keep residues that are not negatives of nonzero squares. Keep zero precisely when the prime is eligible to divide $d$. Start at $3\bmod8$ and build the wheel through 19 by extending every retained residue modulo $W$ to all $a+jW$ for $0\le j<p$. This gives **38,880** residues modulo **38,798,760**. Each hypothetical counterexample belongs to one such residue class $a$. Within a class, the integers in the interval have the form $a+tW$ with **at most 443 possible indices** $t$. Clip the lower endpoint inclusively and the upper endpoint exclusively. Intersect the surviving index bits with the periodic masks for primes 23 through 131. Completeness requires a proof that a counterexample retains its bit at every filter. The computed last mask is zero in every row.

| Last prime tested | Retained integers in the interval |
| --- | ---: |
| 19 | 17,115,632 |
| 23 | 8,185,687 |
| 97 | 90 |
| 113 | 3 |
| 127 | 2 |
| 131 | 0 |

The two survivors at 127 are $1{,}867{,}051{,}803$ and $16{,}803{,}466{,}227$. Roots 26 and 53, respectively, eliminate them at 131. The first and last integers congruent to 3 modulo 8 in this interval are $100{,}000{,}003$ and $17{,}179{,}869{,}179$.

**Checks performed.** I independently implemented this progression-mask calculation and compared its prime-by-prime counts with the archived direct-square C++ program compiled in a temporary directory with only its upper endpoint changed. They agree from prime 23 through 131. On the original $10^{12}$ run, both archived enumerators were reproduced in the first pass. The 38 recorded witnesses split as 0 below $2^{30}$, 16 from $2^{30}$ up to $2^{39}$ and 22 above that boundary. The smallest is $18{,}936{,}628{,}027$, already above $2^{34}$. Preserving the stronger standalone $10^{12}$ enumeration as a kernel theorem would require its own coverage proof. [Original audit bundle][bundle] · [Native CRT induction][nativewheel] · [Donor bit-preservation argument][bits]

On a disposable copy of the bundle, changing a valid root to its negative modulo $p$ passed and changing it by one failed. Corrupting the reported interval and wheel count in a log header still passed `verify_receipts.py` with the roster intact. The archive manifest binds the original bytes. The receipt script checks the roster and witnesses. Execution scope and universal CRT coverage require their own evidence.

## 5. Implementation order and acceptance

| Work | Input and owned output | Check that settles the task |
| --- | --- | --- |
| **1. Native packing** | Extend the native transport lane with the unit and label lemmas, the count for $c=4$, and the weighted estimate for $m=3M/5$. Use `primes_per_root` and `affine_weight_bound` as the interfaces. | The result type supplies `hcount` of the generic consumer for all real endpoints $e\le a\le b$. Replay the $d=11$ same-label case and the $d=3$ guard. Stop at the first mismatched premise before introducing additional hypotheses. |
| **2. Density** | Independently prove the $64^h\le4096d$ product estimate for the native support and the two endpoint lemmas in section 2. This can proceed alongside packing. | A closed Lean term yields `hdensity` with $m=3M/5$ at $d\ge2^{34}$. Check the $h=7,8$ transition, the discrete $h=8+j$ induction and the unscaled adverse control. |
| **3. Finite coverage** | Reuse the native CRT coverage induction. Prove interval clipping, periodic-mask soundness and that each hypothetical counterexample indexes a checked row. Use the appendix as a reference evaluator. | Replay a representative chunk, then all chunks tied to the exact wheel and prime list. Retain both survivors at 127, reject them at 131, and prove the universal claim of section 4 by kernel computation and the coverage theorem. |
| **4. Qualify the sources** | Trace the actual dependencies of the generic mass consumer, `lemmaTwoA` and `inert_weight_bound` through nonvanishing, divisibility and size. Pin the source and attribution for each reused block. This work can start immediately. | Elaborate the selected dependencies on the native pin and run transitive axiom and named-dependency checks. Verify the same-minor quantifier, the $4d$ substitution, integer width and endpoints. Inspect the named constant closure for use of either upstream classification or the registered statement's placeholder. Record the first failing module if a port is needed. |
| **5. Assemble and assure** | Tasks 1, 2 and 4 give `LargeBad d → 2^34 ≤ d → False`. Task 3 handles the complementary interval. Use the two results to supply the exact native `H2`, then call `registered_after_direct_lifting` with the banked quaternion obstructions. | Replay the native caller against the independently pinned registered statement and its definitions. Query the final transitive axioms and proof dependencies. The existing project assurance profile governs independent checking of the frozen result. [Assurance profile][assurance] |

**Fallbacks.** If the native packing port stalls, the pinned donor already contains `high_coverage` for $131{,}072\le d<2^{30}$, `coverage_of_trees` with `complete_tree_checks` for $2^{30}\le d<2^{39}$, and `multiplicity_large` with `family_product` above that. The middle theorem gives a **disjunction** of a density-sufficient power bound and a split prime up to 131. The first branch needs the small-density inequality and the mass contradiction. `high_coverage` and `small_density` are private declarations at the pin. A source-qualified route can expose the needed conclusions in a permitted source slice or reconstruct their proofs. Reusing donor proof terms yields a hybrid. Record which mathematical arguments and which Lean terms were reconstructed. [Lower interval][highcover] · [Tree theorem][tree] · [Checked trees][checkedtree] · [Large density][largedens] · [Small-density conversion][smalldens]

The separate Pintz programme has a compiled conditional allowance of $-0.008502/\log X$ at the selected point. The $0.47/\log X$ proposal has scalar slack. Its formal adaptation and the uniform bound on the actual character value remain open. The prime-mass plan uses neither estimate. [Pintz receipt][pintz]

## Evidence and provenance

The reviewed research branch is `codex/a343099-completion@177f0f9b26554526ea2d5ddfee21f6393fcf6cef`. The working checkout is its parent `b3726e7de6594ac11662a3d9eea1d0ae673d80c1`. Their diff touches neither the native candidate sources nor the quaternion transport file cited here. The newer commit records 813 axiom reports with zero nonstandard reports for the previous analytic and native work. This review is a second pass by the same reviewer. It includes exact arithmetic and finite computation. The proposed Lean lemmas and donor replay have not been run. [Branch comparison][compare] · [Existing axiom receipt][receipt]

The pinned A004432 proof is Git blob `3c39e67dc1be5ade6c10896080af914bffe113d0`, SHA-256 `06bef3c9cdbe956f4e1f6e138eec6f04f11bbfe3a6ff83bf0ed2e61e6766c22a`. At the donor pin the OMA checker points to a Formal Conjectures checkout on **Lean 4.33.1**, Mathlib `0df444a3`. The original ELEM determinant project uses **Lean 4.34.1**, Mathlib `d13f23b7`, and explicitly licenses its Lean mathematics under Apache-2.0. The Shallit file credits its specialization to the order $\mathbb Z[\sqrt{-d}]$. The native proof map pins **Lean 4.35.0**, Mathlib `56a00585`. These three snapshots need distinct evidence. The finite ZIP is an untracked local input with SHA-256 `9ee5fcc678b9cf6e0675e2b16c1e26198d6c485f2ff2cf8260d8a03e5af5a659`. [OMA checker][omacheck] · [OMA catalogue][catalog] · [OMA environment][omapins] · [ELEM source credit][credit] · [ELEM licensing][license] · [ELEM environment][elempins] · [Native proof map][nativepin]

ODskills guided the choices at each step. The mathematical audit and Lamport-Plus supplied the claim and proof structure. The bottleneck review tested the available packing bound against the actual real parameter in the consumer. The computational-evidence and Lean-correspondence audits checked the finite predicate, declaration domains and evidence limits. The development-planning skill supplied the dependency order and acceptance criteria.

## Appendix. Reproduce the shortened finite check

Run the following as Python 3.10 or later. It uses only the standard library. Each precomputed bit mask corresponds to the indices in one progression, and the assertion at the end of mask construction checks every prime phase against direct quadratic-residue tests.

```python
from math import isqrt

def prime(n):
    return n >= 2 and all(n % j for j in range(2, isqrt(n) + 1))

def allowed(p, a):
    return (a != 0 or p % 8 in (1, 3)) and all(
        (a + r*r) % p for r in range(1, p)
    )

L, U = 10**8, 2**34
primes = [p for p in range(3, 132) if prime(p)]
keep = {p: [allowed(p, a) for a in range(p)] for p in primes}
W, residues = 8, [3]
for p in (p for p in primes if p <= 19):
    residues = [
        a + W*j for a in residues for j in range(p)
        if keep[p][(a + W*j) % p]
    ]
    W *= p

width = (U - 1) // W + 1
assert (W, len(residues), width) == (38_798_760, 38_880, 443)
assert len(set(residues)) == len(residues)
tail = [p for p in primes if p > 19]
masks = {}
for p in tail:
    inv = pow(W, -1, p)
    period = sum(1 << t for t in range(p) if keep[p][W*t % p])
    repeats = (width + 2*p - 2) // p
    tiled = period * (((1 << (repeats*p)) - 1) // ((1 << p) - 1))
    masks[p] = [
        (tiled >> (a*inv % p)) & ((1 << width) - 1) for a in range(p)
    ]
    assert all(
        ((masks[p][a] >> j) & 1) == keep[p][(a + W*j) % p]
        for a in range(p) for j in range(width)
    )

counts = [0] * (len(tail) + 1)
last_two = []
for a in residues:
    lo = max(0, (L - a + W - 1) // W)
    hi = max(0, (U - 1 - a) // W + 1)
    bits = (1 << hi) - (1 << lo) if lo < hi else 0
    counts[0] += bits.bit_count()
    for i, p in enumerate(tail, 1):
        bits &= masks[p][a % p]
        counts[i] += bits.bit_count()
        if not bits:
            break
        if p == 127:
            last_two.extend(a + W*j for j in range(lo, hi) if (bits >> j) & 1)

assert sorted(last_two) == [1_867_051_803, 16_803_466_227]
assert counts[-1] == 0
assert keep[11][0] and not keep[5][0]
for d, r in zip(sorted(last_two), [26, 53]):
    assert 0 < r < 131 and (r*r + d) % 131 == 0 and 4*131**2 < d
print(list(zip([19] + tail, counts)))
```

[target]: https://github.com/lefttosolve2/open-math-agents/blob/67bdb5b869f286a4459acd597ccc87ab04a6f6de/statements/oeis-a343099.lean
[defs]: ../../erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/A343099/Target.lean
[h2]: ../../erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/A343099/IssueReduction.lean#L62
[obstructions]: ../../verification/transport/PT5QuaternionTarget.lean#L134
[caller]: ../../erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/Closure.lean#L19
[transport]: ../../verification/transport/PT5QuaternionTarget.lean#L45
[massdefs]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L9773
[label]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L7170
[roots]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L7358
[chord]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L7044
[packing]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L7238
[abel]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L7483
[oldcount]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L7385
[consumer]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L9958
[product]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L458
[totalmass]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L9558
[dettypes]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L7879
[inert]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L9572
[detjoin]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L10074
[massarith]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L9747
[guo]: https://arxiv.org/html/2610.30476v1#S3
[bundle]: ../../A343099_finite_complement_audit_2026-12-01.zip
[nativewheel]: ../../A343099/CrtSieveSmallWheel.lean#L11
[bits]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L6747
[assurance]: ../../erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/assurance/ACCEPTANCE_CRITERIA.md
[highcover]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L6780
[tree]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L540
[checkedtree]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L5373
[largedens]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L500
[smalldens]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L10092
[pintz]: https://github.com/CheyLoveday/formal-conjectures/blob/177f0f9b26554526ea2d5ddfee21f6393fcf6cef/research/a343099-point-sign/README.md
[compare]: https://github.com/CheyLoveday/formal-conjectures/compare/b3726e7de6594ac11662a3d9eea1d0ae673d80c1...177f0f9b26554526ea2d5ddfee21f6393fcf6cef
[receipt]: https://github.com/CheyLoveday/formal-conjectures/blob/177f0f9b26554526ea2d5ddfee21f6393fcf6cef/research/a343099-point-sign/checks/expanded-axioms.log
[omacheck]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/tools/check.sh
[catalog]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/data/catalog.json
[omapins]: https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/lean-toolchain
[credit]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L7591
[license]: https://github.com/DrMurphyIsIn/boundaries-of-class/blob/d7d82c3656586778391f224a82ab222b1530b106/LICENSING.md
[elempins]: https://github.com/DrMurphyIsIn/boundaries-of-class/blob/d7d82c3656586778391f224a82ab222b1530b106/determinant/formalization/lean-toolchain
[nativepin]: PROOF_MAP.md
