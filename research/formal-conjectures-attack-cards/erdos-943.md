# Erdős #943 · Sums of two powerful numbers

**Executed follow-up.** The full summand gcd now has a reversible tag adapter, a fixed-multiplier counting proof and two agreeing exact square-lift tests. [Proof, Lean draft and controls](erdos-943-round/README.md)

## Run directive

**Catalogue declaration** · `Erdos943.erdos_943` at `339eb89`.

1. **Lead.** Pin the catalogue statement, Chojecki's Proposition 3.1 and the original ordered positive normal form. Set the finite controls to sums $2,8,12,13,40,80$. Give each row the witness key `(n,a,b)`, in that order, and retain its own $g,d$ and cross-gcds. Freeze this scope in `inputs.json`.
2. **Producer.** Write `transfer.md` with both maps and their divisor budget. Use a local normal-form enumerator to emit `controls.json` with the actual ordered summands, reduced tuple and reconstruction. The positive-pair counts for the six sums are $1,1,2,2,4,4$. Adding zero gives three pairs at sum $8$. The rows $40=8+32$ and $80=16+64$ both reduce to $5=1+4$ with $(g,d)=(2,1)$ and $(1,4)$ respectively. Keep both source keys. At $12=8+4$, both coordinate gcds are one and the two summands have gcd four.
3. **Independent check.** Enumerate the same antidiagonals directly by prime valuations, compare each ordered row and replay both reconstruction maps. Return `review.md` with the first failed guard or a matched finite table. Stop after this table and the support–fibre implication. If the maps pass, return one unbounded support estimate to investigate. A finite pass only covers those six sums.

For a local round, set `ATTACK_WORK` to the scratch directory for `e943-transfer`. Select the reviewed finite inputs, checker and outputs in its `Mathfile.yaml` with their byte counts and digests. Run the problem-specific checker separately. The following commands preview and package the selected records.

```sh
(
  set -e
  : "${ATTACK_WORK:?Set ATTACK_WORK to the selected scratch directory}"
  selected="$ATTACK_WORK/Mathfile.yaml"
  output="$ATTACK_WORK/packet"
  snakemath --mathfile "$selected" validate
  snakemath --mathfile "$selected" plan
  snakemath --mathfile "$selected" run --dry-run --directory "$output"
  snakemath --mathfile "$selected" run --directory "$output" > "$ATTACK_WORK/packaging.json"
  packet_dir=$(python3 -c 'import json, sys; print(json.load(open(sys.argv[1]))["directory"])' "$ATTACK_WORK/packaging.json")
  snakemath --mathfile "$selected" packet verify "$packet_dir/research.zip"
)
```

Retain `plan.json`, `assessment.json` and the verified `research.zip` with the named outputs and source revision. If a source or required check is unavailable, return the exact blocker and completed coverage.

## Closure target

The catalogue asks for a real exponent function $e(n)\to0$ such that the number of ordered pairs of powerful natural numbers with sum $n$ is eventually at most $n^{e(n)}$. A sufficient affirmative result is a bound $O_\varepsilon(n^\varepsilon)$ for every $\varepsilon>0$, uniform in the integer sum $n$. A disproof needs a fixed positive exponent attained or exceeded along an unbounded sequence of sums. The Lean predicate includes zero, so retain the two ordered endpoints for a positive powerful sum when translating a count of positive pairs. [Lean statement](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/943.lean#L33-L38) · [Ordered convolution](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjecturesForMathlib/Combinatorics/Additive/Convolution.lean#L49-L63) · [Zero convention](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjecturesForMathlib/Data/Nat/Full.lean#L46-L59)

## Existing work and first gap

The Ledger works with exact square-cube normal forms of literal powerful pairs. Chojecki's Proposition 3.1 already supplies the uniform subpolynomial bound for each fixed ordered kernel pair. The paper gives a full pointwise bound of $O_\varepsilon(n^{2/5+\varepsilon})$ and a later sufficient first-moment estimate formulated for coprime summands. The missing count is the number of **realized** ordered kernel pairs at one sum, with shared primes accounted for. Local congruence admissibility can leave candidates with no exact square lift. [Ledger normal-form checks](https://github.com/CheyLoveday/E364_RESULTS_LEDGER/blob/61a9540b2b05b92c6775342f6ce58cf8ce3108a6/docs/research/p0364-word-atlas-w13/ordered-spectrum/multiplier-pair-check.md) · [Chojecki, sections 3–4 and 10](https://www.ulam.ai/research/erdos943.pdf)

## First attack

Use ODskills' source-preserving counting comparison to specify a dyadic incidence model that can accept shared primes. Start from $n=u^3x^2+v^3y^2$ with positive integers and squarefree $u,v$. Compare this original equation with the equation after removing $g=\gcd(u,v)$ from both kernels and $d=\gcd(x,y)$ from both multipliers. Keep $g,d$, the divisibility $g^3d^2\mid n$, exact reconstruction, and the cross-divisibility data between a reduced kernel and the opposite multiplier.

The round asks whether a uniform $O_\varepsilon(N^\varepsilon)$ realized-kernel support estimate in the reduced equation at $N=n/(g^3d^2)$ would pay for the full count after summing the divisor choices. Write the transfer and its required uniformity on paper. Compare its domain with the coprime dyadic model in section 10 and isolate the first class of shared-prime incidences that the coprime guards discard. Stop with that class and a precise sufficient counting statement. The first round covers the representation and its transfer.

### Strategy to test

**Read cross-divisibility from the reduced sum.** Write the reduced equation as $N=U^3X^2+V^3Y^2$. If $p\mid U$ and $p\mid Y$, then $p\nmid V X$ and $v_p(U)=1$. The summands have depths $3$ and $2v_p(Y)$, always distinct. Consequently $v_p(N)=2$ if $v_p(Y)=1$, and $v_p(N)=3$ if $v_p(Y)\ge2$. The same calculation applies with the summands reversed. Test the second depth after the original six-sum replay. The controls $12=8+4$ and $24=8+16$ give depths 2 and 3 respectively at $p=2$. A possible strategy is to sum over assignments of the primes of exact depth 2 or 3 in $N$ to either cross-gcd or neither. There are at most $3^{\omega(N)}\le\tau(N)^2$ assignments, where $\omega$ counts distinct prime factors. The remaining task is a uniform support estimate inside an assignment, including its divisibility and exact square lifts.

## Intermediate checks

1. **Established coordinate count.** `sumRep_def` supplies the ordered antidiagonal. For positive summands the square-cube form is unique. Proposition 3.1 bounds the fibre over an ordered kernel pair uniformly by $O_\varepsilon(n^\varepsilon)$. A support bound and this fibre bound suffice together. [Chojecki, Proposition 3.1](https://www.ulam.ai/research/erdos943.pdf#page=5)
2. **Check the exact inverse.** After removing $g,d$, retain coprimality within the two reduced kernel coordinates and within the two reduced multiplier coordinates. The inverse must require $g$ squarefree and coprime to both reduced kernels so the reconstructed kernels are squarefree. Cross-gcds can survive and must enter the same incidence record.
3. **Conditional summation.** There are at most $\tau(n)^2$ choices of $(g,d)$. A uniform subpower support estimate for every reduced sum, including cross-gcd cases, would combine with the fixed-kernel fibre bound and divisor estimate. The support estimate is the open step. For an upper bound, a superset of integer kernel pairs suffices if every realized pair is covered. A count of residue classes alone also needs a bound on the number of integer pairs per class. Claiming a representation from a surviving class requires an exact lift.

## Controls and decision

- **Positive.** Use $40=8+32$ to check a common squarefree kernel, $80=16+64$ to check a common multiplier divisor, and both to recover the original orientation. If the round is selected, compare exact factorization with ordered normal-form enumeration at the sums in the controls.
- **Adverse.** $12=8+4$ has coprime kernels and coprime multipliers, while the summands share a factor of four. It must survive the reduced-coordinate model. Use $13=4+9$ and its reversal to check ordered counting, and check that $(1,1)$ contributes once at sum 2.
- **Decision.** An exact transfer identifies which shared-prime case the next bound must cover. A lost witness rejects the representation or its guards. An unresolved comparison leaves the full counting target and the coprime first-moment problem as separate obligations.

## Using ODskills and SnakeMath

Use `derive-structural-invariants` on the ordered tuple to produce both maps with their guards. Apply `reframe-mathematical-bottleneck` to the support, fibre and divisor factors with an explicit exponent budget. For a finite control, a deterministic enumerator would take the declared sums and emit ordered normal forms, gcd labels, reconstructed endpoints and counts for both factorizations. Independently factor each positive summand from the ordered list $(a,n-a)$, compare the literal pairs with the enumerator, and restore any zero endpoints separately. Use SnakeMath's generic `validate`, `plan` and packet verification to check the selected inputs and deterministic packaging separately. [ODskills methods](https://github.com/CheyLoveday/odskills-public/tree/6b9dbaa762a27e889798e5a7deefa27144c95f3d/skills) · [SnakeMath campaign guidance](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md) · [Local campaign commands](README.md#using-odskills-and-snakemath)

## Handoff

Return a dyadic source-to-incidence specification, an explicit divisor-summation bound or its first gap, and the two control readbacks. The counting round can then consume the retained exact guards.
