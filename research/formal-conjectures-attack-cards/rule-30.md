# Rule 30 · Eventual periodicity of the centre column

## Run directive

**Catalogue declaration** · `Rule30.centerColumn_not_eventually_periodic` at `339eb89`.

1. **Lead.** Pin the catalogue and Prize Kit sideways theorem. Freeze the black-first phase and finite control right halves $R=\varnothing,\{1\},\{2\}$, with centre time and left depth through $7$. Give each forced test the witness key `(right-half support, phase, boundary convention, left row)`. Keep the catalogue single seed as a distinct witness in `inputs.json`.
2. **Producer.** Emit `strips.json` with the driven column, reconstruction and direct centre trace for each keyed case. The catalogue seed must give `11011100` at times $0$ through $7$. With the first seven left bits forced correctly, each reconstructed centre prefix must be `10101010`. In each forced case, flip a single left bit first at depth $1$ or $7$. The first centre mismatch must occur at that time. Keep the right half and phase fixed.
3. **Independent check.** Replay the same cases with a separate unwrapped light-cone implementation and verify the key and expected first mismatch for each perturbation. Return `review.md` with a matched finite panel or its first contradiction, and `suffix-obligation.md` with the first exact obstacle to a uniform empty/singleton theorem. Stop after that panel and obligation. A candidate finite left half requires verification of its coupled row and a separate seed reachability check.

For a local round, set `ATTACK_WORK` to the scratch directory for `rule30-period-two`. Select the reviewed finite inputs, checker and outputs in its `Mathfile.yaml` with their byte counts and digests. Run the problem-specific checker separately. The following commands preview and package the selected records.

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

Let $c_t$ be the centre bit of the bi-infinite Rule 30 evolution with a single black cell at the origin at time zero. For every $p>0$ and every transient bound $N$, exhibit some $t\ge N$ with $c_{t+p}\ne c_t$. A disproof needs an actual pair $(p,N)$ and proof of equality for every later time. The catalogue separately asks whether the black times have natural density $1/2$. Its closure needs a limit of proportions, and that question remains open in the pinned catalogue. [Lean evolution and both targets](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/Other/Rule30.lean#L46-L91) · [Prize questions](https://rule30prize.org/)

## Existing work and first gap

The prize kit records a proof excluding eventually constant columns and reductions of period two to `Q01` and `CQ01`. The Prize Kit catalogue records a width-52 bound for one `Q01` result. Via `CQ01_iff_Psi`, a sufficient step for period two is to prove that for every finite right half $R$, the left row $\Psi(R)$ forced by the alternating centre has infinitely many black cells. SPRoUT's Rule 110 work supplies finite preimage checks and an explicit example in which local consistency fails to give a compatible global witness. Its tests also include a finite Rule 30 ring. A tail of the single-seed orbit starts at a finitely supported row. Align its alternating phase to the kit's convention and retain reachability from the specified seed. [Prize Kit, section 5](https://github.com/WolframInstitute/Rule30PrizeKit/blob/3f8de1a38bee60ce7ef3998dcb3c9b7eae3f34fd/equivalents/CATALOG.md#5-weaker-statements) · [SPRoUT space-time controls](https://github.com/CheyLoveday/sprout/blob/9586b2759c872fe6549219b192b74fa389328f94/intake/consolidation-20261116/originals/sprout_consolidation/replayed/sprout_spacetime_experiments/README.md)

## First attack

Use ODskills' source and quotient checks to review the sideways reconstruction under the kit's phase and coordinate conventions. Start with the empty right half and a right half containing exactly one black cell at arbitrary positive distance from the centre. Use the kit's driven column at position 1 at odd times, whose complement supplies the free bits of $\Psi(R)$. Check whether its existing absorption implication can apply. Otherwise seek a suffix recurrence for $\Psi(R)$ that certifies an unbounded sequence of black sites for every singleton distance. Carry the full local rule at the cone boundary and the common time phase across the strip.

The first round concerns only those two right-half shapes and the exact reconstruction law used to join adjacent strips. Stop with an induction or recurrence target and its required boundary hypotheses. If the symbolic transition retains unbounded context, record the first dependence that prevents a finite-state description.

### Strategy to test

**Exploit the light cone before looking for a suffix law.** At time $t$ the centre depends only on initial positions $[-t,t]$. With centre and right half fixed, the update is bijective in its left input, so the next forced centre bit determines the next initial left bit uniquely once the earlier ones are fixed. Hence a singleton at distance $d>t$ and the empty right half must force identical left prefixes through depth $t$. Check that equality before the cone reaches the singleton, then compare the two driven strips starting at time $d$. Agreement can persist after contact. A claim that all later behaviour depends on a finite boundary state needs a transition proof valid for every allowed continuation. Return two continuations that separate a proposed state if it fails.

## Intermediate checks

1. **Established reduction in the kit.** Its no-constant-column theorem eliminates the constant tail. Any remaining period-two tail has alternating bits. Advance to a time with centre bit 1 to match `CQ01_iff_no_finite_alternating`. The radius-one update on an all-white background leaves the row at every finite seed time finitely supported. [Pinned sideways definitions and equivalence](https://github.com/WolframInstitute/Rule30PrizeKit/blob/3f8de1a38bee60ce7ef3998dcb3c9b7eae3f34fd/lean/Ruliology/CellularAutomata/Rule30PeriodTwoSideways.lean#L281-L329)
2. **Scoped candidate implication.** A suffix rule that proves infinitely many black sites in $\Psi(R)$ for the empty half and for every singleton half excludes those two right-half shapes from alternating finite rows. Verify that the invariant propagates through the same sideways recurrence at unbounded distance for every singleton position.
3. **Open coverage.** Extending the invariant to arbitrary finite right halves would supply `CQ01` and exclude eventual period two. A finite left half reconstructed from a right half challenges `CQ01`. Refuting the single-seed claim additionally needs a verified seed time with that actual row.

## Controls and decision

- **Positive.** Match the eight-bit source prefix `11011100` with an independently specified cone evaluator. Compare reconstructed finite pieces for the empty and nearest-singleton right halves against direct application of the Rule 30 update, using the same phase. Flip the first differing left bit at depth $d$ and check that the centre's first discrepancy occurs at time $d$.
- **Adverse.** Times 1 through 3 in that prefix alternate and time 4 breaks the pattern. Reject any finite-prefix criterion that accepts those three bits as an eventual period. A locally compatible strip also needs a common boundary row before it can be used as an orbit witness.
- **Decision.** A proof of infinite support for these shapes advances the `CQ01` subproblem on that domain. A finite forced left half gives a candidate finite configuration to check under the kit's equivalence and then compare with single-seed reachability. A bounded run or unconstrained strip leaves the arbitrary-transient target open.

## Using ODskills and SnakeMath

Use `derive-structural-invariants` to record the input right half, forced phase and exact sideways recursion as one source witness. Apply `attack-mathematical-claim` to a wrong phase, one flipped boundary bit and a wrapped cone. A direct forward-cone evaluator and a separate sideways-strip evaluator could emit local-rule checks, first mismatch locations and exact support bounds for declared singleton positions and time windows. Run the two evaluators through their own adapter. Use SnakeMath to bind their source, test matrix, outputs and common-witness keys and verify the selected finite packet. The proof of infinitely many black sites remains a separate argument. [ODskills methods](https://github.com/CheyLoveday/odskills-public/tree/6b9dbaa762a27e889798e5a7deefa27144c95f3d/skills) · [SnakeMath campaign guidance](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md) · [Local campaign commands](README.md#using-odskills-and-snakemath)

## Handoff

Return the reconstruction invariant or its first failing interface, with phase conventions, source revisions and control domains. Periods beyond two and the separate equal-frequency limit each need their own argument.
