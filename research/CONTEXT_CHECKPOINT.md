# A343099 current checkpoint

## Proof status and current work

The unconditional `OeisA343099.israel_three_odd_squares_conjecture` classification
is **not proved in this repository**. The native development remains conditional.
Important scoped components are proved, including
`A343099.PintzCutoff.RootLower`. Both external H1/H2 pull requests are merged,
but their proof files have not been replayed or independently checked here.
Merged upstream is not proved here; source identified is not input admitted.

Read [closure-routes.md](closure-routes.md) for the alternative Gauss–Tatuzawa,
squarefree-Gauss/Abel, quaternion/Pintz and Shallit-qualified hybrid routes.
Read [external-suppliers.md](external-suppliers.md) for the externally verified
records and the actual source boundary. The older
[workstreams/STATUS.md](workstreams/STATUS.md) is chronological and contains
superseded statements; this file and those two files are the current account.

A new eight-member Ultramath run `smx23gemu` started in this session with
`deepseek/deepseek-v4.1-flash`, a 180-minute deadline and 120 steps per member.
Its directions are independent PT2–PT6, squarefree/full Gauss, and the actual
analytic sign/lower estimate. All previous three runs named below are complete;
their accepted scoped results are not completions of the original theorem.

## Target and verification constraints

The public declaration is at recorded commit
`89664b0555f0eaeca45611bed2d2f78c454211fa`; its upstream `sorry` body is not
evidence. For `n ≡ 3 (mod 8)`, the registered predicate for three distinct
positive odd squares is to be equivalent to exclusion of
`{3,11,19,27,43,51,67,99,123,163,187,267,627}`.

Environment: Lean 4.35.0 (`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`),
Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Allowed axioms are only
`propext`, `Classical.choice`, `Quot.sound`. No `sorry`, new axioms,
`native_decide`, or substituted hypotheses. The VM has four CPUs and about 15
GiB RAM: a Mathlib-alone PT5 replay used 7 GiB peak resident memory, so heavy
builds must not be multiplied. The unblocked `D = 10^8` numerical probe failed
by exhausting memory and is not evidence.

Local branch: `codex/a343099-completion`, at `81cc79e8` before this checkpoint's
new research/adapter additions. The connected repository's tracked branch is at
`45a887c2`. Unrelated `.skill/` and `verification/__pycache__/` remain unstaged.
The ignored `.ultramath/` and `.scratch/` are research stores, not durable
project proof dependencies.

## Completed and checked local components

1. **Exact root-density supplier, now closed.** For squarefree `d ≡ 3 (mod 8)`
   and arbitrary natural `X`,
   `A343099.Recover.roots_card_eq_partialCoeff` proves
   `((A343099.RootDensity.roots d X).card : ℤ) =
     A343099.FiniteConvolution.partialCoeff (A343099.JacobiCharacter.chi d) X`.
   `A343099.RootConsumerCheck.rootLower` discharges the actual
   `A343099.PintzCutoff.RootLower` at `X = d^4`, not a renamed premise. This is
   a reconstruction through CRT, simple-root Hensel lifting, ramified and
   unramified prime-power counts, multiplicativity and reindexing, not recovery
   from `ConcreteDensity.lean`. Coordinator replay: 13.18 s, standard axioms.
   Sources: `verification/root-equality/` and its README. Do not reconstruct
   this result again; `.ultramath/smx1yknqk/{m1,m3,m5}` is earlier substrate.

2. **Structural infrastructure.** Reduction, root tracking, root-pair counts,
   boundary/interior counting, finite 142-chunk core, multiplier lifting and all
   13 exceptions being bad are compiled in the conditional main development.
   `GaussPrimitiveExistence` makes 24 distinct images from one primitive
   representation, but not the full Gauss representation/class inequality.
   `verification/native/BadCoreSeed.lean` gives odd coprime `a,b` with
   `d = 2a²+b²` and prime support `1,3 mod 8` for squarefree bad `d`.
   `RootPairLower.lean` proves exact `nCount d = 2^(ω(d)-1)` under prime
   support and bridges archive/main counts. It does not prove `SquarefreeGauss`.

3. **Quaternion components, partial.** `verification/transport/QuatAPI.lean`
   supplies integral transport and PT2.3 norm-2p/norm-3p rescaling;
   `Transport.lean` gives PT3 and the PT4 commuting sandwich;
   `PureNormForm.lean` and `PT2Support.lean` supply divisibility, box support
   and anticommutation controls. PT2.1, its complete norm-p lift, PT4's nonzero
   centralizer coefficient, PT5/PT6 and the native counting assembly remain.
   Integral general `β` must be retained: purity fails (counterexample 187, 7).

4. **Analytic components, partial.** `verification/analytic/SignObligations.lean`,
   `LFunctionBridge.lean` and `Controls.lean` prove continuity, positivity at 2,
   the native/continued L-function bridge for `s > 1` and at `s = 1`, reality
   controls and nonvanishing on `[1,2]`. The sub-one bridge remains open; an
   actual native real-Abel sign route could bypass it.
   `verification/native/PintzScalarBudget.lean` proves the sharper scalar cutoff
   constant `(18/5)*32*(8 log 10 + 16)/10^4 ≈ 0.39652624`; `1/2` is enough for
   that scalar comparison. It is not the quantitative `L(1)` lower estimate.
   The donor's 2924-module closure was not built here (RadicalWindows/Sobolev
   gates 2690), and its 7/8 result is not admitted or a sign/lower bound.

5. **Corrected numerical semantic audit.** Actual Jacobi local factors at 2 are
   now used, with 48 controls passing to worst `5.16e-10`, including even `d`
   and `d=46`. The supplied 24318-row table was analyzed (not wholly
   regenerated): no nonpositive entries, minimum `L_-163(31/32) =
   0.229426733936`, scaled minimum `5.190508052482` at `-163`. Class/Hurwitz/
   unit checks have small numerical discrepancies; 151,166,199,211,214,271
   are skipped in the real-unit test, not passed. This is bounded numerical
   evidence, never a universal sign or effective constant.

## PT5 replay and the next adapter (not source closure)

Coordinator replay, in this session:

```
lean -o .scratch/pt5-replay/PT5Arith.olean .ultramath/smx1yknwj/m5/PT5Arith.lean
```

succeeded in 9.12 s, maximum RSS 7,010,132 KiB. All 18 printed theorems use only
standard axioms. The module proves boundary/no-small-split results **from its
explicit `Transport`/`TransportInt` equation**, not PT2–PT4 or unconditional
closure. It includes the adverse `d=59` witness: `TransportInt 59` is false.
No `TransportInt` theorem should therefore be asserted for arbitrary squarefree
`d ≡ 3 (mod 8)`.

The reported (still uninspected) Shallit declaration
`primitive_norm_equation_of_bad_split` is in
`lefttosolve2/open-math-agents/proofs/oeis-a004432.lean`, revision
`f819bc658afbbdf8af8329decacc6335d1f13c9d` at commit `f819bc658`. The reported
form is `d*k² + b² = c*p²`, `c ∈ {1,2,4}`, with `p ∤ k`. The immediate elementary
adapter is: `c=2` impossible modulo 4 for `d ≡ 3 (mod 8)` and odd `p`;
`c=1` gives the `c=4` equation by doubling `k,b`; `c=4` is already in transport
shape. **A nonzero transport coefficient remains an explicit requirement**:
`p ∤ k` alone does not exclude `k=0`. If `p ∤ b` from the split root is supplied,
primality does force `k ≠ 0` in the displayed equation. This distinction must be
kept until the literal source theorem and consumer bridge exist.

An adapter proving only those algebra/parity steps plus exact native PT5
`reducedForms` consumers is useful, but is neither the Shallit theorem nor an
independent PT2–PT4 proof. In particular the `c=4` output alone must not be
silently substituted for a source theorem not inspected here.

**Update, implemented and focused-replayed:** `verification/transport/PT5Arith.lean`
now preserves the original file byte-for-byte; `PT5WallAdapter.lean` proves the
three case conversions, derives `k ≠ 0` from `p ∤ b`, and discharges the literal
native no-small-split, `Canonical` boundary and no-interior consequences. Focused
compile took 2.27 s; all ten exports have standard axioms.

The needed native boundary-cover converse was then found already present as
`TransportBoundaryCount.lean`'s `PrimeTransport.upper_count_of_boundary`; it was
missing from the expanded build list, not from the source tree. That source and
`PrimeTransport.support_of_bad` were separately compiled. New
`PT5NativeUpper.lean` proves the exact native upper count, `UpperCount`, and
bad-core `SquarefreeObstructions` from a wall supplier, without Gauss. New
`PT5ConditionalTarget.lean` proves

```
target_of_wall_and_pintz_lower
  (hWall : ∀ d, Squarefree d → Bad d → WallEquation d)
  (lower : PintzCutoff.LOneLower) : A343099.Target
```

with only standard axioms. These are the two actual missing inputs for this
hybrid assembly, not completed results. The literal external theorem still needs
to be inspected, including compatibility with every nonzero split root, and the
$L(1)$ lower estimate remains substantive open work. See [wall-adapter.md](wall-adapter.md).
First expanded replay, `jmx23oicp`, including both initial PT5 files, exited 0 in
177 s. The later upper-count/target additions were then included in full replay
`jmx23w5j2`, which exited 0 in 221 s; log `.scratch/wall-target-replay.log`.
That complete replay printed standard axioms for the new target and both
separate interface audits.

- **A: independent Gauss–Tatuzawa.** Full `OneSidedGauss`, including
  nonfundamental cases, followed by an effective class/form comparison or a
  valid `ReducedFormLowerBound` with `0 < C ≤ 14`.
- **B: squarefree Gauss + real Abel.** `SquarefreeGauss`, `AbelComparison` and
  a restricted sign for the actual candidate population. RootLower is proved.
  `LValueContinuation.lean` and `ConcreteAbel.lean` are identified archived
  suppliers, not locally admitted proofs. Direct native real Abel need not
  require the complex sub-one continuation bridge.
- **C: quaternion + Pintz.** A squarefree upper count/obstruction, the proved
  RootLower, and `GeneralPintzLower` with `OddIntervalSign` (or a checked
  replacement). PT2.1/PT4/PT5/PT6 remain independent structural work.
- **Shallit hybrid.** A source-qualified norm equation can bypass PT2–PT4 after
  its exact adapter and factor-pair/count bridge are checked. It still needs
  the Pintz computation and does not close independent quaternion transport.

The main remaining mathematical blocker is an effective sign or lower bound for
the actual candidate characters. A structural supply alone cannot close the
public classification. `SquarefreeGauss` on the branch where it is used is the
native bad upper-form bound (see `verification/reports/squarefree-gauss-assessment.md`),
not a third independent structural theorem.

## Source access and prohibited repetitions

The H1/H2 merge records verified by API are
`lefttosolve2/open-math-agents#84653` (merged 2026-11-29 16:39:58 UTC, merge
SHA `3c0572826088cfcf51f014fc5447dc205f229367`) and `#84668` (16:40:22 UTC,
merge SHA `61e7810eb74e531cb1e3de722da85b93f8d91b59`). Only their file
inventories—not their bodies or local checker receipts—are verified here.
The historical analytic sources are in the earlier authenticated `odskills`
intake snapshot described by `external-suppliers.md`. These artifacts must be
obtained through that authorized channel and elaborated; do not guess their
statements. Earlier raw URLs returned 404; subsequent GitHub API requests hit
429. Do not repeat those requests or work around the refusal/rate limit.
`platform_request` without a configured service does not provide another
authenticated archive channel. Do not request or invent credentials.

Other settled negative controls: normalized reverse representations fail at
35 and 51; universal primitive Gram lifts at 171 and 219; no global polynomial
root-construction family; `n=59` rejects blanket boundary claims; `n=3` proves
`3<n` necessary in OneSidedGauss; Landau coefficient positivity cannot provide
near-one sign because the `ζL` pole at 1 blocks it; the full tree's
`A343099.Bad` collides with native `A343099.Bad` and builds must stay separate.
Historical timeout/OOM is not formal impossibility: the corrected dependency-
isolated expanded replay succeeded in about 164 s with standard axioms.

## Reproduction and handoff order

- Main: `make check` (previously 5.20 s).
- Current full separate native/main replay: `python3 verification/build_native_additions.py`;
  job `jmx23w5j2` exited 0 in 221 s, log `.scratch/wall-target-replay.log`.
  It includes PT5, the native upper count, the conditional target, root equality
  and both separate audits. Initial PT5 integration replay `jmx23oicp` also
  exited 0 in 177 s.
- Earlier full replay exited 0 in about 164 s, log
  `.scratch/root-and-analytic-replay-final.log`. Old `jmx1zw49l` failed;
  superseding `jmx20i71v` exited 0 (~156 s).
- The previous root, analytic and quaternion runs are `smx1yknqk`, `smx1yko1h`
  and `smx1yknwj`; each accepted only its stated scoped components.
- No earlier run is live: the newly started current run is `smx23gemu`.

Next: inspect the exact external wall equation and prove its bridge to
`WallEquation` on every nonzero split root; establish `PintzCutoff.LOneLower`
or its two independently named analytic suppliers; judge each live Ultramath
report. The conditional native adapter/target and full separate replay are done,
not pending. Only then assemble and independently replay the exact original
public declaration. Do not claim closure from the new conditional target,
numbered upstream merges, clean axioms alone or numerics.
