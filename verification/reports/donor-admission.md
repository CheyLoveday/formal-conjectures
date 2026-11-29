# Donor admission audit — `openai/math` at `fd4aeeb2`

Target: Lean 4.35.0, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`.
Donor: `lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean`, commit
`fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb`.

Everything below was measured on this VM. Sources fetched into `donor/src/`
(2924 files). No donor file was modified.

## 1. What the donor file actually is

`Nonvanishing.lean` is a 33-line wrapper. It imports two OAI modules and
re-exports two theorems:

```
theorem OAI.DirichletCharacter.LFunction_ne_zero_of_seven_eighths_lt_re
    {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) {s : ℂ}
    (hs : (7 / 8 : ℝ) < s.re) (hpole : ¬ (χ = 1 ∧ s = 1)) :
    DirichletCharacter.LFunction χ s ≠ 0

theorem OAI.riemannZeta_ne_zero_of_seven_eighths_lt_re
    {s : ℂ} (hs : (7 / 8 : ℝ) < s.re) : riemannZeta s ≠ 0
```

Both statements are about **Mathlib's own** `DirichletCharacter.LFunction`
and `riemannZeta` (`_root_.` — verified at the pin: `LFunction χ s` is
`ZMod.LFunction χ s` by `rfl`, a Hurwitz-zeta combination, and `riemannZeta`
is `hurwitzZetaEven 0` by `rfl`). So the statements are well-typed at the
target pin; only the proofs are at issue.

## 2. Transitive closure

Computed by BFS over `import` lines from the two roots.

| measure | value |
|---|---|
| OAI modules in the closure | **2924** (the closure is not missing any: 0 unresolvable OAI imports) |
| source lines in that closure | **486,490** |
| distinct non-OAI imports | 251 |
| — of which Mathlib modules | 248, **all 248 present at the target pin** (0 renamed/absent) |
| — of which *foreign* Lake packages | **3** (see §4) |
| `sorry` / `admit` tokens | **0** (no file in the closure contains the string `sorry`) |
| `axiom` / `opaque` / `native_decide` / `unsafe` / `@[implemented_by]` | **0** |

So the donor is not a `sorry`-mine. That is a real, checkable positive: the
admission problem is *size and pin*, not dishonesty at the surface.

### There is no small "7/8 fragment"

| slice | modules |
|---|---|
| `Foundation` alone | 287 |
| `Energy.CertifiedExistence` | 2212 |
| `Detector.FinalAssemblyUnconditional` (the branch that actually proves the 7/8 theorem) | **2923** |
| whole closure | 2924 |

`FinalAssemblyUnconditional`'s closure already contains `Foundation`'s. The
7/8 result consumes 2923 of the 2924 modules: essentially the entire
development. A "port only the 7/8 threshold fragment" is therefore **not
available** — there is nothing small to isolate.

The proof chain is:

```
Nonvanishing
 └ Detector.FinalAssemblyUnconditional.dirichlet_nonzero
    └ def DetectorCertifiedBands                    (∀-statement over HighData/SourceData)
       └ Energy.CertifiedExistence.terminal_certificate   (explicit numeric constants
                                                           33/50, 1/4, 9/4, 2 … by norm_num)
    └ FinalAssemblyChosenData → ChosenMomentInput / FineMomentInput
       └ Hecke.CommonProbe.UniformCommonProbe       (PrimitiveContract ω σ)
          └ Hecke.ZeroSupremum: beta := sSup (insert (1/2) zeroRealParts),
             half_le_beta, beta_le_one, beta_le_seven_eighths_of_uniform_margin
          └ HeckeDirichlet.dirichlet_seven_eighths_of_hecke   (Hecke → Dirichlet bridge)
```

`ZeroAt` (`Energy/Bands.lean:20`) and `PositiveAt` (`Energy/Bands.lean:39`) are
concrete inequalities with named constants — they are **not** vacuous, and
`beta` is a genuine `sSup` of real parts of actual zeros, not a definitional
`7/8`. So the usual "vacuous predicate" objection does not apply here.

## 3. Pin mismatch

| | donor | target |
|---|---|---|
| Lean toolchain (`lean/lean-toolchain`) | `leanprover/lean4:v4.34.1` | 4.35.0 |
| Mathlib rev (`lean/lake-manifest.json`) | `d13f23b723b8a846827a245b89c10fc7d3f11612` | `56a005855ea17e0b0958f73ec801ae140b0a1679` |
| pinned Lake packages | **42** | — |

## 4. The admission blocker: foreign Lake packages

Four OAI modules import outside OAI ∪ Mathlib:

| module | foreign import | in `Foundation` closure | in 7/8 closure |
|---|---|---|---|
| `DirichletL/CubicSieve/RadialWindows.lean:1` | `RellichKondrachov.Analysis.FunctionalSpaces.Sobolev.Euclidean.Rellich` | **yes** | yes |
| `DirichletL/IdealMangoldt.lean:2` | `PrimeNumberTheoremAnd.Wiener` | no | yes |
| `DirichletL/PrimeCounting/Progressions.lean:1` | `PrimeNumberTheoremAnd.Wiener` | no | yes |
| `DirichletL/CubicSieve/Factorization.lean:3` | `Lean.Elab.Tactic.Omega` | no | yes |

`Foundation` is the **first** import of `Nonvanishing.lean`. So even the
foundation layer is not Mathlib-only: it reaches
`Hecke.Euler → Hecke.IdealBridge → Foundation → CubicSieve.RadialWindows`,
which `open`s the RellichKondrachov Sobolev namespace and really uses it
(`EuclideanSpatial`, `C1c`, `h1`, `toL2`, `toL2Grad`, `graph`,
`memLp_of_mem_C1c`). Every Hecke-level module is therefore transitively
dependent on a third-party Sobolev/Rellich compactness development from an
unrelated project.

Reverse reach inside the closure (how many of the 2924 modules transitively
import each foreign-dependent module):

| module | modules blocked | share |
|---|---|---|
| `CubicSieve/RadialWindows` (Rellich) | **2690** | 92% |
| `IdealMangoldt` (PNT+) | 931 | 32% |
| `PrimeCounting/Progressions` (PNT+) | 716 | 24% |

So a single triple-quoted `import` line in `CubicSieve/RadialWindows.lean`
gates 92% of the donor. Replacing the RellichKondrachov Sobolev layer is the
only way to make the port feasible, and it is not a bookkeeping task.

To admit the 7/8 theorem you must additionally admit, at their pinned revisions,
**`PrimeNumberTheoremAnd` @ `c39a751132c88b6e8080b74c74023fd95b3d8be0`** and
**`rellich-kondrachov` @ `70f85d4c1bf99c6e7d61e8be4daa6f3664d08d23`** — neither
of which is present on this VM — *and* port both from Mathlib `d13f23b` to
Mathlib `56a0058`. That is the admission cost, and it is not dischargeable by
citing the file.

## 5. Empirical portability probe at the target pin

The donor's leaf modules (import only Mathlib, no OAI imports) were elaborated
with the local toolchain. There are **26** such leaves in the closure; all 26
were run:

**26 of 26 elaborate at Lean 4.35.0 / Mathlib `56a0058` with zero errors and
zero `sorry`s.** The set includes `Supremum`, `Detector/Basic`, `Detector/Euler`,
`Detector/Local`, `Detector/Gauss`, `Detector/Compensation`, `EulerFactors`,
`FiniteFourier`, `Endpoint`, `ThetaProduct`, `LogarithmicControl`,
`HeathBrownIteration`, `Parameters`, `CubicDyadicDecay`, `CubicSieve/Algebra`,
`CubicSieve/Operator`, `CubicSieve/Factorization`, `Moments/Basic`,
`Moments/Correlation`, `Descent/{Basic,Fibers,Marks,Overlap,LocalReflection}`,
`Arithmetic/EisensteinCoordinates`.

The only three modules that cannot even be attempted here are the ones with the
absent foreign imports (§4). Nothing else in the closure fails to elaborate.

Note the cost driver: each `lean` invocation re-imports ~6.4 GB of Mathlib at
≈66 s, so a serial rebuild of the 287-module `Foundation` slice is ≳5 CPU-hours
on this 4-core / 15 GB VM.

Consequence, stated carefully: **no 4.34→4.35 source breakage was observed at
the bottom of the import graph — 26/26.** That is strong evidence that the port
is mechanical for the Mathlib-only part, and it is *not* evidence that the
2923-module proof builds. It was not built.

### The one genuinely portable 7/8 fragment

`OAI/NumberTheory/DirichletL/Supremum.lean` — **101 lines**, imports only
`Mathlib.Algebra.Order.Archimedean.Real.Basic` and `Mathlib.Tactic.Linarith`,
elaborates at the pin **unchanged**, and contains exactly the threshold
skeleton the archive route needs:

```
continuationMargin, continuationMargin_pos, continuationMargin_le_gap,
continuationMargin_le_sigma, continuation_boundary_gt,
exists_gt_supremum_sub, exists_gt_supremum_sub_of_insert,
uniform_bound_below_supremum_false,
seven_eighths_of_uniform_margin,
seven_eighths_of_uniform_margin_with_sentinel
```

This is the whole of the donor that is both self-contained and about the 7/8
threshold. It is pure order theory on `sSup` of a set of reals. Anyone porting
the 7/8 argument should start from this file, not from the assembly.

## 6. The seven named Mathlib APIs, at the required pin

All seven exist. Exact types as elaborated at `56a0058` are in
`Lean/SevenEighthsPin.lean` (compiled). Two carry premises that matter:

* `jacobiSym.eq_zero_iff_not_coprime` needs `[NeZero b]`;
* `jacobiSym.at_neg_one` needs `Odd b`;
* `DirichletCharacter.LFunction_eq_LSeries` needs **`1 < s.re`**;
* `DirichletCharacter.differentiable_LFunction` needs **`χ ≠ 1`**.

## 7. Verdict

* **Do not cite the donor.** Import closure 2924 modules / 486k lines, 42 pinned
  Lake packages, two of them foreign and absent, on a different Lean and
  Mathlib revision. The work package's instruction "cannot just cite it" is
  correct and the burden is quantified above.
* **The surface is clean**: no `sorry`, `admit`, `axiom`, `opaque`,
  `native_decide`, `unsafe`, `@[implemented_by]` anywhere in the closure, and
  the central predicates are non-vacuous.
* **Nothing cheap is extractable**: the 7/8 result is a 2923-module monolith.
* **The statements are portable, the proofs are not.**
  `Lean/SevenEighthsPin.lean` carries both statements, verbatim, at the target
  pin, and pins down exactly what they add over what the pin already proves
  (see `REMAINING.md`).
