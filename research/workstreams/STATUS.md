# Parallel A343099 workstreams (historical log)

> The current target and dependency map is [PROOF_MAP.md](../a343099/PROOF_MAP.md).
> In particular, the Formal Conjectures namespace below is a historical target
> annotation, not the registered `OMA.S_oeis_a343099.main`; upstream and local
> `OMA.R_oeis_a343099_R1.H1`/`H2` have different semantics. Subsequent open
> obligations and merged-source qualifications are superseded by that map.

## Environment and original target

- Lean 4.35.0, `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` (verified).
- The exact public declaration is
  `OeisA343099.israel_three_odd_squares_conjecture` from commit
  `89664b0555f0eaeca45611bed2d2f78c454211fa`.
  Its upstream body still contains `sorry` and is not used as a proof.
  Namespace `OeisA343099` has `A n := ∃ a<b<c, n=(2a+1)^2+(2b+1)^2+(2c+1)^2`.

## Current packages

### 1. Root-density supplier and native `RootLower`

Background job `jmx1ymmmh` compiled 18 modules in dependency order and exited 0
in 66.13 s. This includes `RootDensity.lean`, with
`roots_card_eq`, `roster_bound`, and `cutoff_density_from_roster`.
All inspected axiom outputs are only `propext`, `Classical.choice`, and
`Quot.sound`. Build artifacts are only under `.scratch`.

The source has the weaker `RootLower` consumer hypothesis:
`partialCoeff (chi d) (d^4) ≤ (RootDensity.roots d (d^4)).card`.
It currently does NOT provide the independent equality
`roots_card_eq_partialCoeff`. Several members independently checked that the
supplied `CheyLoveday/odskills` commit/path returns HTTP 404,
as do the repository and archive endpoints; the corresponding proof strings
were not found locally or in the checked repository history. Thus literal
archive recovery is unavailable, not a pending download. A new equality must
be described as a reconstruction, with its `LocalRootCounts`/CRT mathematics
and native consumer checked separately.

A resumed `RemainingAudit.lean` replay (`jmx1ysvu7`) did not finish before its
900-second background limit: it reached `NonsplitLift.lean` and did not produce
the final `RemainingAudit.olean`. This coordinator-run has since been
superseded by m6's independent clean build in `.ultramath/smx1yknqk/m6/build/out`:
its log records all 44 local native modules, including `RemainingAudit` and
`PintzJoin`, with exit status `ok`. The corresponding `axioms.txt` has the
standard axiom list for the native conditional assemblies. It also records one
mistyped auxiliary audit name, which is not a failure of the native sources.

The newly reconstructed `RootCRT.lean` in `.ultramath/smx1yknqk/m7` supplies
coprime multiplicativity, squarefree prime-factor factorization and ramified
local counts for the actual native `residues`; it is not an archived recovery.
I independently rechecked it with

```sh
export LEAN_PATH="$PWD/.ultramath/smx1yknqk/m7/build:$LEAN_PATH"
lean .ultramath/smx1yknqk/m7/RootCRT.lean
```

It exited 0 in 1.70 s on the warm cache; all six printed declarations use only
`propext`, `Classical.choice`, `Quot.sound`. The root equality and native
`RootLower` implication are NOT thereby proved.

### 2. Quaternion structural work

`PrimeTransportAlgebra.lean` compiles in 4.79 s and has an independently
re-run axiom audit for `transport_commutes`, `primitive_centralizer`, and
`sharp_norm_consequence` (standard foundational axioms only). These are the
algebraic transport/centralizer/numerical lemmas, not the full boundary proof.
The newer `PureNormForm.lean` report supplies the non-pure norm-divisibility
step, the norm-2 anticommutator and an explicit counterexample to the stray
*pure*-norm-p formulation. Its `counterexample_187_7` is important:
`187 = 2·3²+13²`, `p=7`, `r=3` satisfies the split/size conditions, but no
pure integral quaternion has norm 7. The actual pigeonhole lift must therefore
retain the non-pure `B`, not acquire a purity hypothesis.

Open core work is the integral norm-p eigenline lift with this corrected
lattice, its norm-2/norm-3 normalization, the nontrivial centralizer
coefficient, and the exact reduced-form/application to
`SquarefreeObstructions` and `UpperCount`.

An independent squarefree Gauss route can provide the same input classically,
requiring primitive embedding/class correspondence and disjoint 24-orbits,
not just primitive representation existence.

### 3. Analytic sign and estimates

The native files expose `OddIntervalSign`, `GeneralPintzLower`, `RootLower`,
and `LOneLower`. Only after supplying the ordered Pintz estimate and odd sign
can the native `LOneLower` follow. Interval nonvanishing and positivity are
not interchangeable.

The archived `ClosureWithPremises.lean` is unavailable at the supplied URL,
just as for `ConcreteDensity.lean`; its literal premise text must not be
claimed as recovered.

`PintzScalarBudget.lean` (`.ultramath/smx1yko1h/m3`) proves the sharper exact
scalar threshold

```
budgetC A = (18/5) * 32 * (8*A+16) / 10^4,  A ≥ log 10.
```

The strict threshold at `A = log 10` is approximately `0.39652624`; the earlier
`288/625` is the coarser `A=3` bound, and `1/2` suffices. `sharpC_optimal` is
only optimality for the four scalar hypotheses, not an arithmetic extremal
core. I independently compiled this file: exit 0 in 11.18 s; every printed
axiom list is standard. In `.scratch/NativeProgressAudit.lean` I applied
`lt_cutoff_of_half` to the *exact* native cutoff argument type and checked the
remaining conditional assembly plus RootCRT; it exited 0 in 3.14 s with only
standard axioms. The 44 native source files copied for the full build match
byte-for-byte (five extra native scratch files were not part of that copy).

The Jacobi-to-`DirichletCharacter` bridge in `.ultramath/smx1yko1h/m5` gives
real quadratic coefficients, nontriviality, `L_d(1) ≠ 0`, continuity, and the
series identity for `Re s > 1`; it does not yet establish reality of the
continuation on the near-one real axis or any near-one sign. The reported
donor audit (.ultramath/smx1yko1h/m8) finds 2924 OAI modules and two external
Lean dependencies including the substantive Sobolev/Rellich input. Only 26
Mathlib-only leaf modules and a 101-line threshold skeleton were ported,
not the 2923-module near-one nonvanishing proof. Donor nonvanishing supplies
neither a sign nor an $L(1)$ lower bound.

The scalar budget does not close `GeneralPintzLower`, `OddIntervalSign`, or
`LOneLower`. The root replay, conditional axiom reports, and scalar budget
must not be described as unconditional conjecture completion.

## Active scoped runs

- `smx1yknqk`: root-density recovery (8 members, max 120 calls each).
- `smx1yknwj`: quaternion structural closure/independent squarefree Gauss
  (8 members, max 150 calls each).
- `smx1yko1h`: analytic sign/donor/Pintz work (8 members, max 150 calls each).

All members run on deepseek/deepseek-v4.1-flash in this small VM.

## Coordinator checkpoint

- Accepted analytic reports: m3's scalar budget/interval transfer, m8's
  donor-admission audit/threshold reductions, m5's Jacobi-character bridge
  (submitted version), and m2's zero-free/premise audit.
- Accepted quaternion-side reports: m2's squarefree bad-core seed/prime
  support and m8's exact prime-support root-pair count with literal
  archive/main Gauss comparisons. These do not prove OneSidedGauss or the
  remaining boundary theorem.
- Coordinator-checked `RootCRT.lean` and the exact native scalar-type bridge are
  preserved with a replay driver under `verification/native/`; see its README.
  The donor's full near-one theorem is still unbuilt and not cited.
- `make check` exited 0 in 5.20 s after preserving these additions, with only
  standard axioms in its final audit. A separate clean native-additions replay
  is running as `jmx1zw49l`.
- The submitted Jacobi-character file was recompiled after its earlier draft
  errors were fixed: all 14 theorems have standard axioms. It is preserved as
  `JacobiCharacterBridge.lean` to avoid shadowing the candidate module.
  Near-one reality, primitivity and quantitative/sign inputs remain separate.
- Live member findings identify the remaining substantive gaps: unramified
  prime-power/local-to-global root counts, the corrected non-pure quaternion
  lift and PT3/PT4 links, the actual near-one sign/Pintz estimate and its
  character-form bridge. None is closed by this checkpoint.

## Replay integration and preserved reports

The accepted files and member reports are preserved under
`verification/native/`, `verification/main/`, and `verification/reports/`.
The main and native developments cannot be imported into one environment:
both have a declaration named `A343099.Bad`. An attempted combined audit
encountered exactly that kernel error and was split into two audits. The native
audit and main audit then passed in 3.84 s and 4.92 s respectively with only
standard axioms. `verification/build_native_additions.py` encodes the two
separate build environments; this distinction replaces the earlier naive
combined-import attempt. The original conjecture remains unproved.

## Accepted follow-up components

The root work has accepted local-root/Hensel/CRT substrate, a second CRT and
square-reindexing development, and an exact conditional consumer bridge. None
proves `roots_card_eq_partialCoeff`: the last prime-power/Jacobi comparison and
pointwise-to-global assembly are still needed. Sources and reports are under
`verification/root-substrate/`, `verification/bridge/`, and
`verification/reports/`.

The quaternion work has accepted the full PT3 transport/PT4 sandwich component,
the non-pure PT2.2 norm and box layer, and the independent soundness/pure-lift
controls. These are in `verification/transport/` and `verification/audit/`.
The finite-field PT2.1 input, norm-2/3 normalization, centralizer `k ≠ 0`, and
PT5/PT6 remain open. The boundary/Gauss input and the analytic estimates are
still open.

The corrected full replay of the first preserved batch, `jmx20i71v`, finished
with exit 0 after about 156 seconds. It rebuilt the separate native and main
audits from their sources and printed only standard foundational axioms.

## Quaternion normalization and analytic-convention checkpoint

`smx1yknwj/m6` was accepted after recompiling `QuatAPI.lean`: integral
IsDiv transport and PT2.3 normalization by 2 and 3, plus the necessary
finite-field norm-zero controls. The quaternion run is now complete at its
scoped directions; it has not discharged PT2.1, the centralizer nonzero
coefficient, PT5/PT6, or the full boundary theorem.

`smx1yko1h/m7` was accepted only for the Landau coefficient arithmetic and
its negative conclusion: coefficient positivity cannot establish the
near-one interval sign. Its `jacobiSym d n` is not the native
`chi d n = jacobiSym n d`. The 485 sampled values at 31/32 were all positive
on rerun, but the naive numerical check returned `nan` at 1, so there is no
validated L-one numerical bound. Sources and limitations are under
`verification/analytic/` and `verification/reports/`.

The analytic controls submission `smx1yko1h/m1` compiles, including a valid
identity-theorem proof that a nontrivial real character has real L-values.
It was nevertheless rejected in this round because its report substitutes the
reversed Jacobi argument order and a wrong primitive-χ4d normalization for
the native coefficient object. The native `JacobiCharacter.integerCharacter`
and its complex-valued specialization already prove the corresponding
character construction at modulus d. A corrected bridge must use those actual
definitions; sign and quantitative L-one inputs remain open.

## Completed root supplier and analytic convergence bridge

`smx1yknqk/m2` is a completed reconstruction of the native root/Jacobi identity,
not an archived replay: `A343099.Recover.roots_card_eq_partialCoeff` proves for
squarefree `d ≡ 3 (mod 8)` and arbitrary `X` that the actual native
`roots d X` cardinality equals `partialCoeff (chi d) X`. It uses CRT,
simple-root Hensel lifting, an explicit ramified/unramified prime-power count,
finite multiplicativity, and hyperbola reindexing. I rebuilt the five proof
modules in 13.18 s and compiled an additional theorem proving the actual
`PintzCutoff.RootLower` at `d^4`, with standard axioms. Files are preserved in
`verification/root-equality/`; **RootLower is now proved**, not a remaining
supplier. The root swarm has ended with this result.

`smx1yko1h/m4` proves continuity of native `Lreal`, `Lreal_two_pos`, the
`Lreal`/`LFunction` bridge at `s > 1` by absolute convergence and at `s = 1` by
continuity, nonvanishing on `[1,2]`, and the reduction of the 31/32 sign to
interval nonvanishing. Its files are in `verification/analytic/`. The bridge to
the continued L-function on `(0,1)` and the near-one signs/quantitative
estimates remain open.

The corrected analytic controls `smx1yko1h/m1` are also accepted. They separate
native `jacobiSym n d` from the reciprocal convention, prove reality of
nontrivial real-character L-values, and retain the sign/pole controls without
asserting the erroneous conductor-4d bridge. The coarse scalar threshold is
independently recovered; the sharper earlier `PintzScalarBudget.lean` remains
the stronger scalar result.

Full replay `python3 verification/build_native_additions.py` finished with exit
0 in about 164 s, covering the new equality, `RootLower`, analytic bridges,
controls, both interface audits, and `make check`. The root equality removes
one supplier only: `SquarefreeGauss`/`UpperCount`, `AbelComparison`,
`GeneralPintzLower`/`OddIntervalSign`, and the sub-one analytic bridge/signs
remain open, and the unconditional conjecture is not claimed.

## Numerical semantic audit: correction verified

`smx1yko1h/m6` initially had a validation failure in `semantics2.py`: its factor
probe always used `1-2^{-s}` as the denominator, even when the raw Jacobi
local factor at 2 was 0. The latest version computes the denominator using
`J_mathlib(d,2)` and adds even-core regressions. I reran it: all 48 cases pass
with worst deviation 5.16e-10, including the formerly failing `d=46` control.
`JacobiSemantics.lean` itself compiles with standard foundational axioms.

The broader checks completed: 243 imaginary-class formula tests (worst
1.034e-15), 176 real-unit ratios verified (0 mismatches; six no-unit-found
cases skipped, not passed), and Hurwitz comparisons within 5.74e-16. The supplied 24318-row dense table has no
nonpositive sign and minimum scaled value 5.190508052 at `d=-163`; its extrema
and exact row count were reproduced. That table is numerical evidence, not a
universal sign theorem. A separate large-d probe attempted here exceeded the
VM's memory on an unblocked table and was not used as a validation.

## Corrected numerical audit accepted

The resubmitted `smx1yko1h/m6` package is accepted as a scoped semantic and
numerical audit. Its actual denominator correction was re-run and is preserved.
The analytic swarm has ended with eight accepted scoped results; there are no
pending reports in that run. No near-one sign, L-one bound, native coefficient
bridge, or unconditional conjecture closure follows from this acceptance.
