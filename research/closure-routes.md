# A343099: closure targets and separated sufficient routes (historical detail)

> Read this with the [current scope-corrected proof map](a343099/PROOF_MAP.md).
> This file is retained for per-route replay details. Its older target/source
> annotations, uninspected Shallit-supplier note and local-versus-upstream R1
> usage are not the current dependency authority.

## Status vocabulary

**Merged upstream is not local replay.** The following GitHub records were
verified through the API: PR
[84653](https://github.com/lefttosolve2/open-math-agents/pull/84653),
`oeis-a343099.R1.H1`, merged at 2026-11-29 16:39:58 UTC (merge commit
`3c0572826088cfcf51f014fc5447dc205f229367`); and PR
[84668](https://github.com/lefttosolve2/open-math-agents/pull/84668),
`oeis-a343099.R1.H2`, merged at 2026-11-29 16:40:22 UTC (merge commit
`61e7810eb74e531cb1e3de722da85b93f8d91b59`). Their files exist as
`proofs/oeis-a343099.R1.H1.lean` and `.H2.lean` respectively. This is confirmed
merge evidence, not a fresh local elaboration of the classified theorem.

**Supplier identified is not proof checked or admitted.** The historical
Shallit file and archived analytic files still need exact interface inspection,
source-qualified adapters and authenticated replay. Earlier blanket statements
that no such sources exist were too strong. This environment's raw archive URLs
returned 404, and GitHub API access was subsequently rate-limited. The available
local repository does not yet contain the named declarations. No missing
artifact is inferred to be unproved merely because the public/raw request was
not usable here.

**Native implementation is conditional.** It has completed and independently
replayed structural infrastructure and the exact root-density supplier, but not
all the analytic inputs needed by any unconditional route. The latest validated
root-equality replay uses only `propext`, `Classical.choice`, and `Quot.sound`.
Conditional final assemblies must not be conflated with the original upstream
classification or any of its independent reconstruction routes.

## Independent quaternion update — structural assembly checked

`verification/transport/PT2Normalize.lean` now proves the general integral normalized norm-p eigenline lift and its PT3 transport. `verification/transport/PT5QuaternionTarget.lean` has been focused-compiled after a local quotient scalar-cast correction. Together with the already proved `RootLower`, it supplies all three structural arguments of `PintzCutoff.target_from_pintz`: squarefree obstructions, the exact native upper count, and the root lower bound. No Shallit premise is used. Its five new declarations and the exact native consumer `A343099.QuaternionTarget.registeredTarget_of_pintz_lower : A343099.RegisteredSpec.MainType` have only the three permitted axioms. Focused compile receipts are in `.scratch/PT5QuaternionTarget.second.log` and `.scratch/PT5QuaternionTarget.consumer.log`; the expanded full replay `jmx27vezp` passed, exit 0 in 368.33 s, with only standard-axiom reports.

The quaternion/Pintz route therefore now has one remaining argument, not a new structural correspondence or a hidden wall equation:

```lean
A343099.PintzCutoff.LOneLower =
  ∀ d, LargeBad d →
    1 / (2 * (Real.log (d : ℝ) + 16)) ≤ JacobiAbel.Lreal d 1
```

This is still open; the unconditional public conjecture is not proved.

**Analytic production update.** Accepted m3's `PintzCore.lean` and
`PintzExport.lean` now prove `GeneralPintzLower` from its six stated hypotheses,
so `OddIntervalSign` suffices for `LOneLower`. Accepted m5's
`SubOneContinuation.lean` proves `Lreal` agrees with the continued `LFunction`
for every positive real argument and gives its strip premise in exact Mathlib
form. Registered native consumers from the odd-support interval sign and from
`StripZeroFreeLFunction (19/20)` use the existing structural suppliers and now
that proved generic bound. All have the three allowed foundational axioms only.
The final replay was exit 0 in 294.76 s, with log
`.scratch/analytic-production-replay.log`. All 465 native and 123 main reports
have only those axioms. The actual interval sign/zero-free strip is **not**
discharged by those sources. `LOneLower` and the public classification remain
open. See `verification/reports/analytic-production-sources.md`.

The original unlicensed donor replay is not a production dependency; the
2,924-module near-one development remains unbuilt. The earlier text below names
`GeneralPintzLower` as a prospect because it describes the position before the
accepted m3 reimplementation.

The earlier table and route notes remain useful for alternatives. Statements below that PT2 normalization or its full transport assembly are pending describe their historical state, superseded by this update and the explicit historical closure notes below. The failed `.scratch/transport-closure/PT2Complete-draft.lean` is still excluded.

## Separated sufficient routes

The table describes alternative, not cumulative, ways to supply the final
classification. All routes additionally reuse the already checked finite sieve,
reduction, lifting and exception handling.

| Obligation | A: Gauss–Tatuzawa | B: Squarefree Gauss + real Abel | C: Quaternion + Pintz |
|---|---|---|---|
| Full `OneSidedGauss`, all relevant `n` | Required | Not required | Not required |
| Squarefree structural upper count | Derived from Gauss and the bad-orbit counts | Prove/source `SquarefreeGauss` and its consumers | Prove/source boundary count using prime transport or the hybrid supplier |
| Classical class-number formula | Required by this route | Not separately required when using concrete root-density and real Abel | Not separately required for the native density bound |
| Root density / `RootLower` | Not required for its primary formulation | **Proved** | **Proved** |
| `AbelComparison` | — | Required | — |
| Point sign at `31/32` | — | Sufficient for the archived sign consumer | — |
| `GeneralPintzLower` | — | — | One sufficient Pintz route |
| `OddIntervalSign` | — | — | Required with that supplier |
| Direct quantitative $L(1)$ bound | Required | Not required by the alternate Abel assembly | Required by the selected supplier |
| Sub-one continuation bridge | Only if the analytic sign is transported through a complex `LFunction` | Not needed for a direct native real-Abel proof | Only if that route is used instead of direct native `Lreal` work |

The final classical route remains **A1 + effective Tatuzawa comparison** with
its precise character, ideal-class and reduced-form conventions. Alternate
reduced-form bounds replace that analytic comparison only if proved with a
valid constant $0<C\le14$; they do not remove Gauss.

B and C each retain genuine independent structural and analytic obligations.
The root-density result shortens a component of both but is not a substitute
for Gauss, the sign, the Pintz estimate, or direct native structural control.
OneTrack B needs the archive's squarefree Gauss and actual restricted sign;
Track C needs squarefree obstructions/upper count, `RootLower` (now proved),
and a quantitative Pintz-type lower bound.

## Shallit-qualified structural hybrid (ATK-02)

The reported `primitive_norm_equation_of_bad_split` gives
$dk^2+b^2=cp^2$ for $c\in\{1,2,4\}$ with $p\nmid k$. A source-qualified Lean
supplier and exact arbitrary-root bridge remain required. A conditional adapter
has now been checked (update below). Its reduction is:

* $c=2$ is impossible for $d\equiv3\pmod8$. Modulo four, $dk^2+b^2$ is
  $0,1$ or $3$, while $2p^2$ is $2$ modulo four for an odd prime $p$.
* $c=1$: replace $k,b$ by $2k,2b$, obtaining $d(2k)^2+(2b)^2=4p^2$.
* $c=4$: the desired relation $dk^2+b^2=4p^2$ already holds, with $k\ne0$.

The existing local PT5 arithmetic (`.ultramath/smx1yknwj/m5/PT5Arith.lean`)
already proves the remaining reduced-form boundary argument from such a
relation. If supplied through the Shallit wall equation, this can bypass
PT2–PT4. It should reduce the structural target to the norm relation and then
use the compiled boundary/factor-pair application. **This is a hybrid route,
not a completion of independent quaternion transport** and not evidence that
OneSidedGauss or a final analytic comparison is redundant.

## ATK-02 focused implementation update

`verification/transport/PT5Arith.lean` preserves the original arithmetic module
byte-for-byte and was independently replayed in 9.12 s, with standard axioms.
`PT5WallAdapter.lean` proves the three scalar cases and the literal native
no-small-split, no-interior and `Canonical` consumers. Its `WallEquation` now
**abbreviates the existing independent-witness `WallEq.WallZ`**, rather than
incorrectly tying its coordinate to the modular root. The repaired adapter,
native consumers, and `WallPremiseAudit` regression all compile with only
standard axioms. The audit certifies that the old root-tied premise fails at
`d=11,p=3,r=7`, and supplies the valid replacement `b=5,k=1,c=4`.

Contrary to the earlier note, `p ∤ k` does imply `k ≠ 0`, since every integer
divides zero. The older `p ∤ b` argument remains valid only for a genuinely
root-tied equation; it is not the new interface argument. As before, the actual
external Shallit supplier is not admitted without inspecting its exact statement.

The native source tree already supplied the needed converse, previously absent
from the replay list: `TransportBoundaryCount.lean` proves
`PrimeTransport.upper_count_of_boundary`. That source was independently compiled.
Combined in `PT5NativeUpper.lean` with the wall adapter and the separately checked
`PrimeTransport.support_of_bad`, it now proves the exact native upper count,
native `UpperCount`, no-small-split, and bad-core `SquarefreeObstructions`.
A direct `h_upper_of_wall` does not use Gauss.

`PT5ConditionalTarget.lean` additionally uses the proved `RootLower`. Its
`target_of_wall_and_pintz_lower` proves `A343099.Target` from exactly a
wall-equation supplier on squarefree bad cores and `PintzCutoff.LOneLower`.
It compiled with standard axioms. **These two arguments remain missing**;
`GeneralPintzLower` plus `OddIntervalSign` is merely one candidate route toward
the second. The literal Shallit theorem must still be inspected and shown to
supply every nonzero split root required by `WallEquation`. The first clean PT5
replay ended in 177 s; updated full replay `jmx23w5j2` exited 0 in 221 s. This remains
a conditional hybrid, not independent quaternion closure.
See [wall-adapter.md](wall-adapter.md).

## Analytic source qualification (ATK-01)

The historical sources reported by the earlier authenticated review are
`LValueContinuation.lean` and `ConcreteAbel.lean` under
`var/intake/2026-11-29-a343099-formal-conjectures-discovery/proof/A343099/`
on the `odskills` commit cited by that review. They are marked **supplier
identified, qualification pending**, not mathematics to be rediscovered from
zero. An exact consumer bridge must be compiled and replayed before calling
them available inputs. If that bridge remains inaccessible, its first concrete
incompatibility should be reported, not hidden by a similar new premise.

A direct native real-Abel sign proof could bypass the complex sub-one
continuation bridge. The present completed `s>1` and `s=1` correspondence
lemmas do not themselves provide the missing interval sign or Pintz bound.

## Remaining bounded work, in dependency order

1. **ATK-01 — Replay the source-qualified analytic suppliers.** Stop when the
   exact bridge and target type check, or when the first true incompatibility
   is found.
2. **ATK-02 — Qualify the Shallit wall equation.** The elementary residue,
   rescaling, upper count and two-premise target assembly now compile. The
   remaining source-qualified input is `∀ d, Squarefree d → Bad d →
   WallEquation d` (every nonzero split root); do not infer it from the
   reported theorem without inspecting its exact statement. The second
   remaining hybrid input is `PintzCutoff.LOneLower`.
3. **ATK-03 — Complete expanded quaternion replay.** PT2.1, normalized general
   PT2/PT3, PT4.1, and the exact native upper-count/obstruction assembly are all
   now proved in focused checks. `PT5QuaternionTarget.lean` has standard-axiom
   exports and needs no wall equation; its remaining native argument is only
   `PintzCutoff.LOneLower`. See the current update at the top of this file.
4. **ATK-04 — Establish squarefree Gauss.** Prove the exact
   class/representation correspondence or an equally precise sufficient
   supplier.
5. **ATK-05 — Establish the restricted real-Abel sign on the actual candidate
   population.** Numerical evidence alone does not meet this stopping condition.
6. **ATK-06 — Supply the remaining native Pintz sign.** `GeneralPintzLower`
   is now a proved production theorem. The full interval sign / equivalent
   real-zero strip on `[19/20,1)` remains necessary for `LOneLower`; a checked
   alternative effective bound is another possible route to the target.
7. **ATK-07 — Establish the full classical route.** All-order Gauss plus the
   effective form/ideal-class analytic bound and exact final admission.

The analytic sign or lower estimate for the actual candidate characters remains
the main unresolved mathematical bottleneck. Further generic Jacobi numerical
experiments are not required unless they discharge a named source/consumer
obligation.

Source map: [status notes](workstreams/STATUS.md), [original gap
record](GAPS.md), and the issue packet's separated tracks in the attached
`a343099_issue_packet.zip`.

## Reviewed scoped interfaces after `smx23gemu`

The routes above still describe alternative sufficient arguments. The following
checked reductions refine some tuples but do not change the open analytic or
class-count inputs; none is a completed classification.

- **ATK-03 independent quaternion transport.** The pure-seed eigenspace,
  boxed integral lift, PT4.1 nonzero coefficient, normalized general-integral
  norm-p representative, PT3 transport, and exact native upper-count assembly
  are now proved and focused-replayed. `PT2Normalize.lean` replaces the failed
  draft; `PT5QuaternionTarget.lean` supplies the exact transport/count
  consumers without a wall equation. The expanded full replay `jmx27vezp`
  passed in 368.33 s, and `LOneLower` remains a genuine analytic input.
- **ATK-04 structural counting.** `A343099.SqAudit` and `A343099Min` show the
  classification can use the bad-case count plus appropriate primitive/solution
  and analytic inputs rather than full Gauss at non-bad arguments. Their
  `SquarefreeBadUpper ↔ SquarefreeBadUpperN`/`BadBoundaryUpper ↔ Interior...`
  figures remain conditional. `NonSquarefreeBadUpper` is an independent
  nonfundamental-discriminant input, not supplied by squarefree badness.
- **ATK-04 finite candidate control.** All twelve bad-list candidates above 3,
  including 27 and 99, have exact disjoint-family certificates. General
  one-sided Gauss and its ideal/Picard/optimal-embedding correspondences remain
  open. `r3prim = 24 * #orbits` and `GaussFormSelection ↔ OneSidedGauss` make the
  remaining structural content explicit, not computational.
- **ATK-05 Abel sign and Pintz arithmetic.** `RealAbelSign.lean` supplies the
  positive anchor at 1 and exact odd-series convergence. `OddIntervalSign` is
  equivalent to native interval nonnegativity. The actual near-one fixed-width
  zero-free region is still an input, as is quantitative `LOneLower`.
  `PintzAudit.lean` supplies several elementary reductions; it does not prove
  GeneralPintzLower or the class-number formula used by its regulator variant.

Sources and coordinator caveats are in
[`verification/reports/smx23gemu-review.md`](../verification/reports/smx23gemu-review.md).
The failed PT2 normalization draft is not an accepted component. Focused run
`smx25u2fd` is complete; its accepted normalized lift is preserved and used in
`PT2Normalize.lean` and the PT5 assembly. Its scope does not include the
analytic lower bound or a proof of the public conjecture.
