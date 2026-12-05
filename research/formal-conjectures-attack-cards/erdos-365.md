# Erdős #365(ii) · Count consecutive powerful pairs

## Run directive

**Current benchmark, 4 December 2026.** erdos-code proves a full-population bound at $\rho+\varepsilon$ for every $\varepsilon>0$, with $\rho=792193/3973536$, and an unconditional fixed bound $O(X^{0.1994})$. The $(6,3)$ Taylor comparison attains $\rho$, while the eight residual bidegrees already cost at most $1993/10000+\varepsilon$. Before opening a new counting round, identify a term attaining the current exponent and explain how the proposed estimate would lower the global maximum. The graph pilot below remains a finite test of edge inclusion. [Current proof budgets](https://github.com/CheyLoveday/erdos-code/blob/de9b339396abd04fff832bfe8149146e0ec0e3c6/research/papers/p0365-counting/docs/SUB_FIFTH.md#what-closes-the-count) · [Unconditional Lean theorems](https://github.com/CheyLoveday/erdos-code/blob/de9b339396abd04fff832bfe8149146e0ec0e3c6/research/papers/p0365-counting/lean/E365Global/Unconditional.lean#L48-L55) · [Six-checker receipt](https://github.com/CheyLoveday/erdos-code/blob/de9b339396abd04fff832bfe8149146e0ec0e3c6/research/papers/p0365-counting/qualification/stewart-unconditional/six-checkers/README.md)

**Catalogue declaration** · `Erdos365.erdos_365.parts.ii` at `339eb89`.

1. **Lead.** For the finite inclusion test, freeze the pilot $(X,B,E)=(12167,23,2)$, closed source shell $[X,2X]$, ratio interval $11\le b/d\le12$, and moduli $5,7,11$. Use the literal oriented box and both product cutoffs from the pinned compact predicate. This pilot tests edge inclusion. For an asymptotic comparison, first identify the term attaining the current exponent, then select an original interval that contributes to it and state its guards and bound.
2. **Producer.** Enumerate the finite positive squarefree kernel ranges and multiplier ranges implied by the endpoint caps. Retain both orientations behind each candidate edge. Apply the selected necessary residue tests and write `edges.jsonl` and `cover.json`, keyed by the shell, ratio interval, $D=bd$ and the sorted multiplier pair.
3. **Independent checker.** Enumerate starts directly and factor $n,n+1$. The frozen pilot has one qualifying start, $12167$, with edge $(46,(1,39))$. Independently reconstruct the candidate-edge predicate and check the cover against all its edges. Return `review.md` with the cover size, inclusion check and baseline comparison. Stop the uniform argument at the first unproved interval coverage or exponent cost.

## Closure target

Let $S(X)$ count positive starts $n\le X$ for which both $n$ and $n+1$ are powerful. Prove that some constant $C>0$ and natural number $k$ satisfy $S(X)\le C(\log X)^k$ for all sufficiently large $X$. A disproof would require violations arbitrarily far out for every proposed $C,k$. Count each start once and include squares, both endpoint orientations and the start $8$. The existing power bounds leave this eventual polylogarithmic estimate open. [Lean counting target](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/365.lean#L89-L96)

## Existing work and first gap

Write $n=b^3u^2$ and $n+1=d^3v^2$ in the canonical squarefree-kernel normal form. In a dyadic source window there is at most one start per kernel product $D=bd$ from the Pell reduction and at most one per sorted multiplier pair from short-gap recovery. Thus genuine pairs of these labels form a matching. The historical $87/400$ project expressed its aggregation step via `CompactResidualBoxCount` under a Stewart premise. The subsequent erdos-code proof supplies the signed-level estimate and proves its stronger global theorem unconditionally. The compact count takes one constant for every admitted box and finite population of original starts, for each positive $\varepsilon$. [Dyadic Pell proof](https://github.com/CheyLoveday/erdos-365-counting/blob/1f71e448a09f43d5413e72d3a96f46e0c28761c8/research/e365-2175-v1/reviews/SOURCE-WINDOW-PELL.md) · [Ledger recovery](https://github.com/CheyLoveday/E364_RESULTS_LEDGER/blob/61a9540b2b05b92c6775342f6ce58cf8ce3108a6/docs/research/p0364-word-atlas-w13/ordered-spectrum/multiplier-pair-check.md) · [Compact count and coverage](https://github.com/CheyLoveday/erdos-365-counting/blob/bb63b6d02333cd3a22db8d56e34e367b1289971c/qualification/m1-87-400/lean/STATUS.md#remaining-implication)

With gap one and distinct kernels, ASA’s guarded Pell returns supply a control for reusing the same kernel product at different heights. A positive legal return preserves both kernels while raising the start, so the shell must travel with the kernel label in the injection. [ASA guarded Pell returns](https://github.com/CheyLoveday/ASA/blob/d284ad05e3aacb02edc15540ff305f98ba263fd3/maths/GUARDED_PELL_RETURN.md#statement)

## First attack

Test whether a cover by kernel and multiplier labels gives a savings on one original smooth factor interval of a compact box. Freeze the interval and its signed source rows before comparing counts. Construct a necessary-edge graph keeping $D$ and the sorted pair $(u,v)$. Use the original box and product guards and a relaxation of $(2n+1)^2=1+4D^3u^2v^2$ by residue tests. Keep the orientation and common source index available to audit the edge map. Obtain a vertex cover or a matching-size bound on this graph and compare it with the original per-interval baseline. Charge the cost of summing all intervals before proposing any bound for the box. [Exact compact predicate](https://github.com/CheyLoveday/erdos-365-counting/blob/bb63b6d02333cd3a22db8d56e34e367b1289971c/qualification/m1-87-400/lean/E365M1/Complements.lean)

### Strategy to test

**Price the graph before adding residue tests.** On the frozen pilot, compute a matching and a vertex cover in the relaxed bipartite graph. A matching of size $k$ certifies that every cover needs at least $k$ vertices. A cover of the same size certifies optimality by direct edge membership. This distinguishes a weak choice of cover from a graph whose best possible cover already costs the interval baseline. In the latter case, pick a matched false edge, retain both endpoint orientations, and seek a necessary congruence that removes it while preserving the Golomb edge. Repeat the cover comparison on the same vertex universe. An improvement confined to this pilot is a reason to study the filter's uniform cost.

## Intermediate checks

1. **Why the labels form a matching.** Canonical factorizations give $(2n+1)^2-1=4(bd)^3(uv)^2$. In a common shell $X\le n\le2X$, Pell spacing makes $bd$ injective. Gap-one recovery makes the *sorted* multiplier key injective. Both maps apply to the same start. Across shells $8$ and $288$ share $bd=2$, so keep the shell in the claim.
2. **Why a graph can bound the count.** Derive the vertex ranges from the box and the chosen interval independently of the observed starts. Test both assignments of the sorted multipliers to the oriented endpoints. Each modular square test gives a necessary condition. Show every true edge survives. The true edges form a matching in this larger graph, so every vertex cover of the larger graph bounds the number of true starts. A matching merely exhibited in the larger graph gives a lower bound on its maximum matching size.
3. **What would constitute a saving.** Check every candidate edge against the proposed cover and compare the certified cover size to the pre-existing per-interval bound. Using only labels of known starts as the vertex universe makes an exclusion circular. For a whole box, prove that the intervals cover all starts and sum their bounds, including any overlap cost. Keep the constants uniform in the box and source population after fixing $\varepsilon$. To claim improvement over the current global theorem, show the saving in every term attaining $\rho$ and recompute the maximum after summation.

## Controls and decision

- Positive controls. Use $8,9$ for canonical recovery. Golomb's pair $12167,12168$ has $(b,d,u,v)=(23,2,1,39)$. With $X=12167$, $B=23$, $E=2$, it exercises the box endpoints and both strict product cutoffs. Take $\psi=\log(46)/\log X$ for the compact profile. These are finite arithmetic controls, independent of the unknown asymptotic threshold $X_0$.
- Adverse controls. Starts 8 and 288 both have $D=2$ and lie in different dyadic shells. A check claiming global injectivity must fail. For a mixed-label test use $D=46$ from 12167 and multipliers $(1,3)$ from 8. Neither orientation with $b=23,d=2$ yields the original consecutive pair. Independently test equality at a strict product cutoff and membership at each closed shell endpoint.
- A certified cover yields a bound for the selected interval. It becomes a supplier for `CompactResidualBoxCount` only after uniform control and a complete interval cover. If the graph is too dense, identify a concrete family of surviving false edges. If a true edge was omitted, repair the inclusion before interpreting counts.

## Using ODskills and SnakeMath

- **ODskills.** Give `derive-structural-invariants` the two injectivity statements with their common shell. Use `reframe-mathematical-bottleneck` to compare the cover size after summing intervals, and `audit-computational-evidence` to test edge inclusion and cover verification on a finite box.
- **SnakeMath.** Pin the two source-recovery results and the compact predicate above. A project-specific producer supplies the full vertex ranges, interval endpoints, moduli, candidate edges and proposed cover. An independent checker reconstructs the edges and tests cover membership, alongside a direct start count on a small box. Put these inputs and both outputs in the finite claim’s Mathfile with its shell and interval identity. Follow the [campaign commands](README.md#using-odskills-and-snakemath) to inspect and package that selection.

From an isolated round directory, create the selection with `snakemath init`
if needed. Replace its example with this card’s exact claim and revision.
Include the source manifest, exact controls and checker output by byte
length and SHA-256. After the producer and checker supply the members,
run the following. Use the output directory returned by `run` for verification.

```sh
snakemath --mathfile Mathfile.yaml validate
snakemath --mathfile Mathfile.yaml plan
snakemath --mathfile Mathfile.yaml run --dry-run
snakemath --mathfile Mathfile.yaml run --directory results > packaging.json &&
  packet_dir=$(python3 -c 'import json; print(json.load(open("packaging.json"))["directory"])') &&
  snakemath --mathfile Mathfile.yaml packet verify "$packet_dir/research.zip"
```

## Handoff

Return the frozen interval, guard-to-edge inclusion, cover certificate and exact accounting of the exponent after summation. Name the affected term in the current proof and report the resulting global exponent, or record the result as a local interval estimate. The catalogue target requires a polylogarithmic bound.
