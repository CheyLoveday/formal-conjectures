# Accepted scoped reports

These reports document independently reviewed components of the A343099
workstreams. They do not establish the unconditional conjecture.

| Report | Scoped result | Coordinator verification |
|---|---|---|
| `scalar-budget.md` | sharper scalar budget and sign/interval transfer | both Lean files compiled; exact native cutoff application compiled |
| `donor-admission.md`, `donor-remaining.md` | donor import/admission audit and threshold interface | statement/threshold/Supremum Lean files compiled; 2924-file closure and external imports counted locally; full 2923-module proof **not** built |
| `jacobi-character.md` | Dirichlet character from Jacobi coefficients | submitted 14-theorem file compiled, standard axioms; near-one reality/primitivity/sign not supplied |
| `zero-free-audit.md` | classical-region coverage, exceptional-zero and sign-premise audit | all 23 audited declarations compiled with standard axioms; no zero-free region is proved |
| `bad-core-seed.md` | primitive squarefree bad-core seed and prime support | submitted Lean file compiled with standard axioms, against native `Bad` and Legendre; no PT2–PT6 |

| `squarefree-gauss-assessment.md` | exact prime-support root-pair count and literal archive/main Gauss bridges | the 29-declaration bridge compiled; Gauss itself remains open |

The Python files accompany the seed and squarefree-Gauss reports. Their finite computations are
numerical evidence only and are not used as unbounded mathematical proofs.
The seed report's advertised 10-million-point run was not rerun. The Gauss
calculation through 50000 was rerun by the coordinator in 7.34 s and matched
the stored JSON exactly, including the excluded `d=3` stabiliser exception.

The preserved modules and `InterfaceAudit.lean` are in
`verification/native/`. The replay command is

```sh
python3 verification/build_native_additions.py
```

The coordinator also checked the OpenAI 30 September 2026 QRH release as the
reported source of the donor's `Re s > 7/8` statement. This establishes its
provenance, not admission of its full proof into this project.

`squarefree_gauss_numeric.json` is the member-generated finite numerical
cross-check through 50000; it is not a Lean proof of Gauss.

## Additional accepted components

| Report | Scope | Verification boundary |
|---|---|---|
| `root-local-counts.md` | odd-modulus counts, Hensel/CRT and multiplicative local-root substrate | six modules rebuilt in an isolated chain; not the final root/Jacobi identity |
| `root-reindex.md` | square-divisor reindexing, CRT and Jacobi positivity/multiplicativity | full chi/reindex chain compiled; final comparison/assembly still open despite the prose "complete proof" heading |
| `root-consumer-bridge.md` | exact `partialCoeff` namespace and conditional RootLower/density/H2 consumers | bridge compiles against the full native closure; `RootCountStatement` remains a hypothesis |
| `quaternion-transport.md` | PT3 exact transport and PT4 sandwich | compiled with standard axioms; no PT2.1 or final boundary proof |
| `quaternion-pure-norm.md` | pure lift refutation, norm bounds, PT2.2 box/interface | both files compiled; PT2.1, normalization and PT5/6 open |
| `soundness-audit.md` | axiom/hypothesis tooling and statement controls | planted sorry/custom/native axioms detected; repository scan, pure-lift obstruction and $n=3$ guard compiled |

`verification/build_native_additions.py` completed its corrected full replay
(job `jmx20i71v`, exit 0, about 156 seconds). The independent local-substrate,
reindex, quaternion, and audit compilations above were separate runs. Do not
merge their colliding root-density environments into a single unchecked audit.

## Quaternion normalization and the Landau dead end

`quaternion-api.md` documents integral PT3 transport and PT2.3 norm-2/norm-3
rescaling. `verification/transport/QuatAPI.lean` compiled in 2.04 seconds with
standard axioms; this completes the scoped report but not PT2.1/PT5/PT6.

`landau-coefficients.md` documents nonnegativity of the coefficient system
`jacobiSym d n`, not the native `chi d n = jacobiSym n d`. The compiled file is
`verification/analytic/LandauCoeffs.lean`. The 485-value sweep at 31/32 was
reproduced, but the simple numerical check returned `nan` at 1 and cannot
support an L-one estimate. No coefficient-only proof of near-one sign is
claimed. The original grid sweep was not rerun.

## Completed root supplier and convergence bridge

`root-equality.md` is a completed proof: the native root count equals the
Jacobi divisor coefficient sum for every squarefree `d ≡ 3 (mod 8)`, and the
actual `PintzCutoff.RootLower` follows. The five-file proof and consumer bridge
both have standard axioms. It is not a conditional supplier anymore.

`analytic-lfunction-bridge.md` proves continuity, the `Lreal`/`LFunction`
identification on `s > 1` and `s = 1`, and sign/nonvanishing transfer lemmas.
`analytic-controls-corrected.md` is accepted after withdrawing the incorrect
Jacobi-convention/χ4d bridge. Neither proves the sub-one continued-function
bridge, near-one signs, GeneralPintzLower, or Gauss/UpperCount.

The final full replay, `.scratch/root-and-analytic-replay-final.log`, exited 0
in about 164 s and includes the root equality and both separate interface
audits. This is a completed component, not the unconditional theorem.

## Corrected semantic/numerical evidence bundle

`numerical-semantic-audit.md` is the member's report;
`numerical-semantic-review.md` records independent verification.
`JacobiSemantics.lean` compiles with standard axioms. After replacing the
probe's hardcoded odd denominator with the actual `J_mathlib(d,2)` factor,
the corrected probe passes 48 checks (worst error `5.16e-10`) including
`d=46`. The class/unit/Hurwitz checks and dense-table extrema are retained.
The corrected resubmission is accepted as bounded numerical evidence. The
analytic swarm is complete at its scoped directions, not at the unconditional
sign or quantitative L-one estimates.

## Parallel run smx23gemu

[smx23gemu-review.md](smx23gemu-review.md) records the coordinator's acceptance
of eight independent scoped submissions: bad-case interfaces, the wall/sharp
adapter, real-Abel convergence and reductions, PT4.1, finite/disjoint-family
Gauss certificates, Pintz arithmetic, the minimal structural interface, and the
finite-field boxed eigenline lift.

It also records the corrections: `wallRel_iff_transportRel` omits the source's
`q ∤ k` condition; the finite equivalence script does not prove target-equivalent
hardness (35 is interior-free but representable); PT2 normalization was not
finished by these component results; strip nonvanishing and quantitative L-one
estimates remain separate. An unsuccessful normalization draft is explicitly
excluded, and focused run `smx25u2fd` is checking that bridge independently.

The sources are preserved in `verification/transport/`, `verification/main/`,
and `verification/analytic/`, with `build_native_additions.py` updated to replay
them in the separate native and main build trees.

## Current transport closure and production analytic sources

`analytic-production-sources.md` documents accepted m3/m5 preservation in
`verification/analytic/`: the self-contained `GeneralPintzLower` proof and the
`Lreal`/`LFunction` continuation on the full positive real axis. Those sources
are now in `verification/build_native_additions.py`. Registered native consumers
from the odd-support interval sign or the equivalent real-zero strip also
compile. Full native/main replay: exit 0 in 294.76 s, max RSS 7,041,760 KiB,
log `.scratch/analytic-production-replay.log`. All 465 native and 123 main
collected axiom reports contain only the three allowed foundational axioms.
The real-zero strip/`OddIntervalSign`, `LOneLower`, and the public conjecture
remain open; this packaging is not an unconditional classification.

## Earlier transport closure and quantitative donor replay

`verification/transport/PT2Normalize.lean` supplies the general integral
normalized norm-p eigenline lift and transport. `PT5QuaternionTarget.lean`
reuses that input, PT4.1, PT5 arithmetic, the actual boundary converse, and the
proved RootLower to construct the exact native upper-count/obstruction inputs.
Its `target_of_pintz_lower` therefore reduces `A343099.Target` to only native
`PintzCutoff.LOneLower`, without an external wall equation. Its five exports
and the registered native consumer use only standard axioms. The expanded
separate native/main replay is `jmx27vezp`, exit 0 in 368.33 s, with log
`.scratch/quaternion-assembly-replay.log`. All 448 native and 123 main
collected axiom reports are standard. The failed PT2Complete draft is not an
ingredient.

`pintz-generic-replay.md` records the newly inspected 640-line quantitative
donor, distinct from the unbuilt large near-one import closure. Its exact
application to `PintzCutoff.GeneralPintzLower` has standard-axiom reports after
local Lean 4.35.0 elaboration. The donor remains research-only in `.scratch/`
because its pinned source has no explicit reuse licence; no donor source was
added to the committed build. This does not discharge the required near-one
`OddIntervalSign`, `LOneLower`, or the public conjecture. Production closure
still needs a suitably sourced/reformulated generic bound plus the interval
sign, or another fully proved analytic lower bound.

## Wall premise correction

`wall-premise-repair.md` records the falsified root-tied interface and its
replacement by the existing independent-witness `WallEq.WallZ`. The new
`verification/transport/WallPremiseAudit.lean` proves the exact `(11,3,7)`
counterexample and a valid independent witness. The repaired adapter, native
wall consumers, and conditional hybrid target compile with standard axioms.
An uninspected source theorem and `LOneLower` remain unresolved. This correction
does not affect the independent quaternion target, which never consumed the
root-tied premise.
