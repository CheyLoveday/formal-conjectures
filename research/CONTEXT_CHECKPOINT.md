# A343099 current checkpoint

## Bottom line

The unconditional public theorem
`OeisA343099.israel_three_odd_squares_conjecture` is **not proved**. The public
statement is recorded at upstream commit
`89664b0555f0eaeca45611bed2d2f78c454211fa`; its placeholder proof is not
evidence. For `n ≡ 3 (mod 8)`, it asks for representation by three distinct
positive odd squares exactly outside
`{3,11,19,27,43,51,67,99,123,163,187,267,627}`.

Allowed axioms remain only `propext`, `Classical.choice`, and `Quot.sound`.
No `sorry`, custom axiom, `native_decide`, weakened statement, or substituted
hypothesis is accepted. Ordinary `decide`, `decide +kernel`, and `norm_num` are
used for bounded computations. Lean is 4.35.0 and Mathlib is commit
`56a005855ea17e0b0958f73ec801ae140b0a1679`.

See [closure-routes.md](closure-routes.md) for separated alternative routes,
[external-suppliers.md](external-suppliers.md) for source boundaries, and the
READMEs under `verification/` for per-component receipts. Chronological notes
in `workstreams/STATUS.md` are older context, not the current dependency graph.

## New verified quaternion assembly

`verification/transport/PT2Normalize.lean` is the preserved accepted m4 file
from `smx25u2fd`, not the failed `.scratch/transport-closure/PT2Complete-draft.lean`.
Its main export `A343099.PT2Lift.exists_norm_p_eigen` constructs general integral
`β,δ` with

```lean
Quaternion.normSq β = (p : ℤ) ∧
  A343099.PT22.seedZ a b * β = r • β + (p : ℤ) • δ
```

for an odd prime `p` and a nonzero residue root `r` of `-(2a²+b²)`. It also
supplies the `M6.IsDiv` version and `transport_seed_of_pt22`. No purity of `β`
is required. It uses the sharp box bound `N(B) ≤ 4⌊√p⌋²`, the norm trichotomy,
`M6.normalize_two`/`normalize_three`, and coordinatewise cancellation only for
the central scalars 2 and 3. In particular `N(B)<4p` alone would not exclude
the `3p` branch at `p=3`. Coordinator replay previously took 3.28 seconds; its
17 printed declarations all have standard axioms. The focused rerun before the
PT5 assembly also succeeded.

`verification/transport/PT5QuaternionTarget.lean` now compiles. The remaining
error was solely the scalar-action cast in its `hcong` proof. Mapping the
additive eigenline first and simplifying with `Int.cast_smul_eq_zsmul` fixes
it; no upstream PT2/PT4 statement was changed and β remains a general integral
quaternion. Its checked exports are:

```lean
A343099.QuaternionTarget.transport_at_root
A343099.QuaternionTarget.transportInt_of_squarefree_bad
A343099.QuaternionTarget.upperCount_of_squarefree_bad
A343099.QuaternionTarget.squarefreeObstructions_of_squarefree_bad
A343099.QuaternionTarget.target_of_pintz_lower
```

`target_of_pintz_lower` has exactly the form

```lean
(lower : A343099.PintzCutoff.LOneLower) : A343099.Target
```

All five `#print axioms` outputs
are `[propext, Classical.choice, Quot.sound]`. Focused lean exit 0 took 4.93
seconds; log `.scratch/PT5QuaternionTarget.second.log`.

The exact native registered consumer was added to
`verification/native/InterfaceAudit.lean`:

```lean
A343099.QuaternionTarget.registeredTarget_of_pintz_lower
  (lower : A343099.PintzCutoff.LOneLower) :
    A343099.RegisteredSpec.MainType
```

It compiled with standard axioms, exit 0 in 2.41 seconds; log
`.scratch/PT5QuaternionTarget.consumer.log`. This is a check of the native
`RegisteredSpec` statement, not an elaboration of the separately recorded public
Lean declaration. No upstream merge record was used as proof input.

## Corrected wall-equation premise correspondence

The independent review correctly identified a premise defect in the first
`PT5WallAdapter`: it identified the modular root `r` with the integral wall
coordinate, making `WallEquation 11` false at `p=3,r=7` because
`11*k²+49≥49>36≥9c`. The current `WallAdapter.WallEquation` is an abbreviation
of the already existing `WallEq.WallZ`, which has independent integral `b,k`
witnesses and `p∤k`. The native wall consumer still reaches the exact target
with that interface plus `LOneLower`. `WallPremiseAudit.lean` proves the old
counterexample and supplies `WallAtZ 11 3` with `b=5,k=1,c=4`; the repaired
adapter, native upper count, and conditional target all compile. This new
source-compatibility check does not admit the uninspected external Shallit
supplier. Also, `p∤k` does imply `k≠0`, since every integer divides zero;
notes asserting the contrary were corrected. The independent quaternion route
above never consumed this defective root-tied premise. The final expanded native/main
replay for the repair passed as `jmx28me0m`, exit 0 in 430.64 s, with all 454 native
and 123 main collected axiom reports standard. The repair is committed after
`717889d3` on the branch. See [wall-premise-repair.md](../verification/reports/wall-premise-repair.md).

## What remains on this route — one analytic premise

Following the actual final consumer `PintzCutoff.target_from_pintz`, the route
uses:

```text
SquarefreeObstructions → UpperCount → RootLower → LOneLower → native Target
```

The new quaternion assembly supplies the first two without an external wall
equation. `A343099.RootConsumerCheck.rootLower` was already proved from the
actual root cardinality equality at `X=d^4`. The remaining route input is
`LOneLower`:

```lean
∀ d, A343099.Consolidated.Cutoff.LargeBad d →
  1 / (2 * (Real.log (d : ℝ) + 16)) ≤ A343099.JacobiAbel.Lreal d 1
```

This is a substantive estimate for every large bad candidate, not a finite
check, a clean-axiom technicality, or the already-proved positivity at `1`.
`GeneralPintzLower` plus `OddIntervalSign` is one candidate route to it, not a
new required assumption of the quaternion assembly itself.

**Additional analytic replay.** The separate 640-line quantitative donor
linked in the original `PINTZ_CUTOFF.md` has now been inspected and compiled on
Lean 4.35.0 (13.92 s, `Mathlib` alone). Its exact application to native
`GeneralPintzLower` compiled too, and all three relevant axiom reports are
standard. It is distinct from the unbuilt 2,924-module near-one proof. The
pinned donor has no explicit reuse licence, so its source and adapter are kept
in `.scratch/` and are not production dependencies; a new properly attributed
formalization is required. Also, the generic theorem's nonnegativity hypothesis
on `[19/20,1)` remains a real gap. Native `OddIntervalSign`, equivalently that
interval sign, is still open, so this replay does not prove `LOneLower`.
See [pintz-generic-replay.md](../verification/reports/pintz-generic-replay.md).

In the PT2--PT4 transport derivation, `q` is an odd prime with a specified
nonzero split root, `4q²<d` is the relevant no-small-split use, and the PT4.1
nonzero-coefficient theorem supplies the needed `k≠0`. The upper-count proof
uses the genuine native converse `PrimeTransport.upper_count_of_boundary`,
not the one-direction `SquarefreeBoundary.upper_count_forces_no_interior`.
The primitive-seed hypotheses, `3<d` guards in their original results, and
arbitrary nonzero-root quantifiers must be retained. Nothing here supplies a
full Gauss correspondence or makes the analytic bound unnecessary.

## Alternative routes (not cumulative prerequisites)

1. **Classical Gauss--Tatuzawa:** full `OneSidedGauss`, including nonfundamental
   discriminants, plus an effective class/form comparison.
2. **Squarefree Gauss + Abel:** squarefree Gauss, `AbelComparison`, and a real
   candidate sign; `RootLower` is already supplied.
3. **Quaternion/Pintz:** the now compiled conditional assembly above, with
   `LOneLower` as its sole native argument.
4. **Shallit-qualified hybrid:** a source-qualified wall equation on squarefree
   bad cores, plus `LOneLower`. The conditional
   `PT5ConditionalTarget.target_of_wall_and_pintz_lower` already takes precisely
   those arguments. The reported external Shallit declaration has not been
   inspected or replayed here and is not used by the independent quaternion
   assembly.

The genuine blockers of the classical routes remain full one-sided Gauss,
`BadSquarefreeClassNumberComparison` or an equivalent effective reduced-form
lower bound, squarefree/non-squarefree structural control, and the appropriate
analytic sign or lower estimate. These must not be accumulated spuriously onto
the route actually used. `NonSquarefreeBadUpper` is a separate nonfundamental
input of its own route; badness descending to a squarefree core does not make
primitivity descend. On the squarefree bad branch used in earlier structural
audits, Gauss and the root-pair upper count have no slack; this does not prove
either input.

## Already established components

* Reduction, the finite 142-chunk core, root tracking, root-pair bounds,
  representation/form bridges, multiplier lifting, and all 13 exceptions being
  bad were previously compiled in their respective main/native environments.
* `RootPairLower.lean` and the main `OneSidedGauss` interfaces are reviewed;
  one primitive representation gives 24 distinct images but not a complete
  Gauss correspondence.
* `SquarefreeBadCase.lean`, `MinimalBadInterface.lean`,
  `CandidateGauss.lean`, and `GaussOrbitCount.lean` preserve checked structural
  or conditional results and finite candidate certificates, not a general
  nonfundamental Gauss proof.
* `PT21.lean`, `PT22.lean`, and `PT4NonzeroCentralizer.lean` supply the
  pure-seed eigenspace/box instrument and the PT4.1 nonzero coefficient,
  including the non-vacuous 187,7 control.
* `RealAbelSign.lean` proves native `Lreal` positivity at `1` and on
  `[1,∞)`, exact odd-support convergence with the factor `1+2^{-s}`,
  equivalence of `OddIntervalSign` with native interval nonnegativity, and
  reductions to a fixed-width zero-free statement. It does **not** prove that
  statement.
* `PintzAudit.lean` contains conditional regulator/class-number reductions;
  its explicit real class-number formula is not admitted as a proved supply.
* `PintzScalarBudget.lean` proves only the scalar cutoff, not the quantitative
  `L(1)` estimate.
* The native L-function bridge supplies continuity, a positive anchor at `2`,
  correspondence at `s>1` and `s=1`, and nonvanishing on `[1,2]`. The general
  sub-one continuation bridge and actual near-one zero-free interval/sign remain
  open. `GeneralPintzLower` has the newly replayed donor application described
  above, but is not yet a licensing-cleared production module; `LOneLower` and
  the actual candidate interval sign remain open.

The main and native trees both declare `A343099.Bad` with incompatible meanings
and must never share a combined import environment. Keep all main/native replay
separation enforced by `verification/build_native_additions.py`.

## Source and evidence boundaries

Upstream merges are not local replays. PR 84653 (H1) merged 2026-11-29
16:39:58 UTC, merge SHA `3c0572826088cfcf51f014fc5447dc205f229367`;
PR 84668 (H2) merged 16:40:22 UTC, SHA
`61e7810eb74e531cb1e3de722da85b93f8d91b59`. Only merge records/file inventories
were inspected; their source files have not been elaborated here.
`primitive_norm_equation_of_bad_split` in
`lefttosolve2/open-math-agents/proofs/oeis-a004432.lean`, revision
`f819bc658afbbdf8af8329decacc6335d1f13c9d`, is only a reported supplier.
`LValueContinuation.lean` and `ConcreteAbel.lean` are likewise identified but
not qualified. Do not infer their interfaces or admit them without inspection.
Earlier raw-source requests returned 404 and subsequent GitHub API access hit
429. Do not retry those requests or seek workarounds/credentials.

Negative controls to retain:

* `d=59` rejects blanket badness/boundary claims: it is squarefree, `3 mod 8`,
  not bad, and has a small split.
* A pure norm-`p` β can fail at `d=187,p=7`; only β purity is unnecessary.
  Normalized `B` or β can be general integral quaternions.
* Reverse normalized coverage fails at 35 and 51; primitive Gram shortcuts at
  171 and 219. There is no global polynomial construction family.
* `n=3` demonstrates the need for the `3<n` guard in `OneSidedGauss`.
* Landau coefficient positivity does not yield near-one sign: the `ζL` pole at
  `1` blocks the routine entire-function argument. Nonvanishing on `[1,2]` is
  not a near-one interval sign or quantitative lower bound.
* The 508/508 root-pair comparisons through 5000, including 29 interior-free
  squarefree cases, are not the original classification or a proof of equal
  difficulty. The weaker transport relation does not imply equivalence with the
  external `q∤k` restricted formulation.
* Bounded numerical controls/sparse numerical tables cannot establish a uniform
  sign or lower bound. The corrected 48-control audit has worst error
  `5.16e-10`; the supplied 24318-core table has minimum
  `L_(-163)(31/32)=0.229426733936`, scaled minimum `5.190508052482`. Six real
  unit cases (151,166,199,211,214,271) were skipped, not passed. The unblocked
  `D=10^8` probe exhausted memory, and the 2924-module donor proof was not built.

## Repository and reproduction state

Branch: `codex/a343099-completion`, connected repository
`CheyLoveday/formal-conjectures`. The reviewed packages, PT2/PT5 files, their
driver, native consumer audit, documentation, and reports were committed as
`717889d372dcbdd2fa5264554a20467fa6ba3214` and pushed to this branch after
the successful replay. A later documentation commit records this handoff state.
Unrelated `.skill/` and `verification/__pycache__/` are untracked and are not
part of the proof package. `.scratch/` and `.ultramath/` are research stores,
not durable dependencies.

`verification/build_native_additions.py` now includes PT2Normalize and
PT5QuaternionTarget, with the registered native consumer check in the existing
native `InterfaceAudit`. The failed PT2Complete draft remains excluded.
Previous full separate replays `jmx23w5j2` (221 s) and `jmx265x3w` (238.46 s)
passed before these additions. A fresh full replay of the expanded build is
was run as job `jmx27vezp` and passed: exit 0 in 368.33 s, log
`.scratch/quaternion-assembly-replay.log`. A script collected the axiom reports
from every replay log: 448 native and 123 main reports, all with only the
allowed three axioms. Earlier accepted `smx23gemu` and `smx25u2fd` scoped
components are preserved separately as documented above.

Prior accepted swarms `smx23gemu` and `smx25u2fd` are complete and have no
pending reports. They certified scoped conditional/structural artifacts, not the
conjecture. The current bounded run is `smx27oj82`, using
`deepseek/deepseek-v4.1-flash`, six members, 360 minutes and 150 model calls per
member. It is reviewing the exact assembly/analytic interfaces and investigating
the quantitative lower bound. Review each eventual submission independently;
do not call it closure merely because transport now compiles.

Next steps:

1. The expanded separate native/main replay `jmx27vezp` passed, exit 0 in
   368.33 s (log `.scratch/quaternion-assembly-replay.log`). Its 448 native and
   123 main axiom reports contain only the three allowed axioms. Commit/push the
   verified structural conditional assembly only after the file inventory is
   rechecked.
2. Judge `smx27oj82` submissions against exact declarations and fresh compilations.
3. Resolve the genuine analytic gap: a quantitative Pintz-type bound or a
   sufficient checked alternative; a fixed-width real zero-free interval plus
   the separately missing `GeneralPintzLower` suffices through that specific
   route. No finite numerical scan substitutes for these.
4. Only after `LOneLower` (or a route-equivalent analytic input) is discharged,
   replay the actual original public declaration independently. Until then,
   state exactly what is proved: conditional native quaternion/Pintz closure.
