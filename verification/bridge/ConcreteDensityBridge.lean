/-
# A343099 — `ConcreteDensity` interface bridge (build integration, not a recovery)

## What this file is and is not

The primary archived source named by the task
`var/intake/2026-11-29-a343099-formal-conjectures-discovery/proof/A343099/ConcreteDensity.lean`
at commit `f8a27d8581ee198b36387e6c7e9b4904fd234611` of `CheyLoveday/odskills`
**does not resolve**: raw.githubusercontent, api.github.com, github.com and
codeload all answer HTTP 404 for that repository and commit, and no copy of
`ConcreteDensity.lean`, `LocalRootCounts.lean` or `RootCRT.lean` exists anywhere
in this repository (searched all 3295 commits, every tracked tree, the two
`source/*.zip` handovers, `attachments/`, and the whole project directory).
So the archived *proof body* cannot be replayed by anybody, and this file does
not pretend to.  What it does is settle the part that is still decidable:

* which locally present declaration each archived *name* has to denote, and
  whether the identification is definitional (`rfl`) or not;
* that the archived *statement* — with its exact binder shape — typechecks
  against those declarations;
* that the statement, taken as an explicit hypothesis, really drives the
  native consumer interface (`A343099.PintzCutoff.RootLower`,
  `A343099.RemainingAudit.density_from_roots_and_tail`) instead of being
  restated.

No `sorry`, no axiom, no `native_decide`, no placeholder proof is introduced
here.  Everything below is either a definitional identity checked by `rfl`, an
application of an existing native theorem, or a kernel-checked instance.

## Provenance of the three families of names

There are three separate Lean trees in this repository that carry the
definitions the archived statement needs; they use *different namespaces* for
definitionally identical objects:

| archived name  | local declaration                              | shape                     |
|----------------|------------------------------------------------|---------------------------|
| `roots`        | `A343099.RootDensity.roots`                    | `ℕ → ℕ → Finset RootData` |
| `chi`          | `A343099.JacobiCharacter.chi`                  | `ℕ → ℕ → ℤ`               |
| `coeff`        | `A343099.FiniteConvolution.coeff`              | `(ℕ → ℤ) → ℕ → ℤ`         |
| `partialCoeff` | `A343099.FiniteConvolution.partialCoeff`       | `(ℕ → ℤ) → ℕ → ℤ`         |

The `partialCoeff` row is the load-bearing one.  Two *other* declarations named
`partialCoeff` exist in the repository —
`A343099H2.partialCoeff (d N : ℕ)` (h2 tree) and `A343099RealAbel.partialCoeff
(d N : ℕ)` (h3 tree) — and neither can even be applied to `chi d`, since their
first argument is a natural number, not a function `ℕ → ℤ`.  The archived
argument shape `partialCoeff (chi d) X` therefore pins the definition to the
`FiniteConvolution` family at the level of *elaboration*, independently of any
documentation.  The bridge lemmas below also show the two orders agree on
values, so the h2/h3 lemmas remain usable.
-/

import RootDensity
import FiniteConvolution
import JacobiCharacter
import PintzJoin
import RemainingAudit
import A343099.H2Reconstruction

namespace A343099.ConcreteDensity

open scoped BigOperators

/-! ## §1. Namespace correspondence: the archived names, definitionally

The archived file lived at `proof/A343099/ConcreteDensity.lean`, so its
declarations would have been `A343099.ConcreteDensity.*`.  Reproducing that
namespace as a redirection layer (rather than renaming the native
declarations, or shadowing them with copies) is what lets the archived
statement be elaborated unchanged while *denoting* the native objects. -/

/-- The native root set.  Entries are `(scale, primitive norm, residue)`. -/
abbrev roots : ℕ → ℕ → Finset A343099.RootDensity.RootData :=
  A343099.RootDensity.roots

/-- The native Jacobi character `n ↦ (n | d)`. -/
abbrev chi : ℕ → ℕ → ℤ := A343099.JacobiCharacter.chi

/-- The native divisor-coefficient function. -/
abbrev coeff : (ℕ → ℤ) → ℕ → ℤ := A343099.FiniteConvolution.coeff

/-- The native partial sum of the divisor coefficients. -/
abbrev partialCoeff : (ℕ → ℤ) → ℕ → ℤ :=
  A343099.FiniteConvolution.partialCoeff

/-- Definitional identity: `roots` is the native `RootDensity.roots`. -/
theorem roots_eq_native : (roots : ℕ → ℕ → Finset A343099.RootDensity.RootData) =
    A343099.RootDensity.roots := rfl

/-- Definitional identity: `chi` is the native `JacobiCharacter.chi`. -/
theorem chi_eq_native : (chi : ℕ → ℕ → ℤ) = A343099.JacobiCharacter.chi := rfl

/-- Definitional identity: `coeff` is the native `FiniteConvolution.coeff`. -/
theorem coeff_eq_native : (coeff : (ℕ → ℤ) → ℕ → ℤ) =
    A343099.FiniteConvolution.coeff := rfl

/-- Definitional identity: `partialCoeff` is the native
`FiniteConvolution.partialCoeff`. -/
theorem partialCoeff_eq_native : (partialCoeff : (ℕ → ℤ) → ℕ → ℤ) =
    A343099.FiniteConvolution.partialCoeff := rfl

/-- Argument order does not matter: the archived `partialCoeff (chi d) X` and
the h2/h3 ordering `partialCoeff d X` are the same integer, definitionally. -/
theorem partialCoeff_chi_eq_H2 (d X : ℕ) :
    partialCoeff (chi d) X = A343099H2.partialCoeff d X := rfl

/-- The two `chi` definitions coincide definitionally. -/
theorem chi_eq_H2 (d n : ℕ) : chi d n = A343099H2.chi d n := rfl

/-! ## §2. The archived statement, as a type

This is the *type* the archive asserted, with the archive's binder names and
order and the native definitions behind it.  It is deliberately a `Prop`-valued
definition: it is the interface every consumer below is parameterised on.  It
is not a proof, and no proof of it is asserted anywhere in this file. -/
def RootCountStatement : Prop :=
  ∀ (d X : ℕ), Squarefree d → d % 8 = 3 →
    ((roots d X).card : ℤ) = partialCoeff (chi d) X

/-- The archived signature, replayed verbatim as an application: binders
`(d X : ℕ)`, hypotheses `hsf : Squarefree d` and `hd : d % 8 = 3`. -/
theorem statement_apply (H : RootCountStatement) (d X : ℕ) (hsf : Squarefree d)
    (hd : d % 8 = 3) : ((roots d X).card : ℤ) = partialCoeff (chi d) X :=
  H d X hsf hd

/-! ## §3. Consumer integration

The native handoff states the root-density consumer twice: as
`A343099.PintzCutoff.RootLower` (a hypothesis of
`A343099.PintzCutoff.h2_from_pintz`) and as the `hroot` argument of
`A343099.RemainingAudit.density_from_roots_and_tail`.  Both are *weaker* than
`RootCountStatement`.  The theorems below discharge both from the statement —
the identity is used, not restated. -/

/-- `RootCountStatement` implies the native `RootLower` bound. -/
theorem rootLower_of_statement (H : RootCountStatement) :
    A343099.PintzCutoff.RootLower := by
  intro d hd
  exact le_of_eq (H d (d ^ 4) hd.1 hd.2.1.1).symm

/-- The exact hypothesis shape `density_from_roots_and_tail` expects, at
`f := chi` and `X := d ^ 4`. -/
theorem rootCount_at_fourth_power (H : RootCountStatement) :
    ∀ d, A343099.Consolidated.Cutoff.LargeBad d →
      ((roots d (d ^ 4)).card : ℤ) = partialCoeff (chi d) (d ^ 4) :=
  fun d hd => H d (d ^ 4) hd.1 hd.2.1.1

/-- The native density consumer, fed by the statement: the analytic tail bound
is still required, the root count is not. -/
theorem density_from_statement (H : RootCountStatement) (L : ℕ → ℝ → ℝ)
    (htail : ∀ d, A343099.Consolidated.Cutoff.LargeBad d →
      |(partialCoeff (chi d) (d ^ 4) : ℝ) - (d : ℝ) ^ 4 * L d 1| ≤
        2 * (d : ℝ) ^ 2 * Real.sqrt d + (d : ℝ) / 2) :
    A343099.Consolidated.Cutoff.Density L :=
  A343099.RemainingAudit.density_from_roots_and_tail (fun d => chi d) L
    (rootCount_at_fourth_power H) htail

/-- The native consumer bound in the form the handoff document displays,
`∑_{n ≤ d^4} ∑_{m ∣ n} χ_d(m) ≤ |roots d (d^4)|`, obtained by unfolding
`partialCoeff`/`coeff` only. -/
theorem displayed_consumer_bound (H : RootCountStatement)
    {d : ℕ} (hd : A343099.Consolidated.Cutoff.LargeBad d) :
    ∑ n ∈ Finset.Icc 1 (d ^ 4), ∑ m ∈ n.divisors, chi d m ≤
      ((roots d (d ^ 4)).card : ℤ) := by
  have h := rootLower_of_statement H d hd
  simpa only [A343099.FiniteConvolution.partialCoeff, A343099.FiniteConvolution.coeff] using h

/-- The statement reaches the registered H2 interface through the native
Pintz assembly, given the two analytic suppliers. -/
theorem h2_from_statement (H : RootCountStatement)
    (upper : A343099.Consolidated.Cutoff.UpperCount)
    (lower : A343099.PintzCutoff.LOneLower) : OMA.R_oeis_a343099_R1.H2 :=
  A343099.PintzCutoff.h2_from_pintz upper (rootLower_of_statement H) lower

/-! ## §4. Acceptance instances

The statement is not vacuous: below are two kernel-checked evaluations of it at
the native definitions.  These are checks of the *interface* (that the archived
object is the native one and the value comes out right), not the general
theorem. -/

/-- `partialCoeff (chi 3) 4 = 3`, computed from `jacobiSym` lemmas. -/
theorem partialCoeff_chi_three_four :
    A343099.FiniteConvolution.partialCoeff (A343099.JacobiCharacter.chi 3) 4 = 3 := by
  have h1 : A343099.JacobiCharacter.chi 3 1 = 1 := by
    unfold A343099.JacobiCharacter.chi
    have e : ((1 : ℕ) : ℤ) = (1 : ℤ) := by norm_num
    rw [e, jacobiSym.one_left]
  have h2 : A343099.JacobiCharacter.chi 3 2 = -1 := by
    unfold A343099.JacobiCharacter.chi
    have e : ((2 : ℕ) : ℤ) = (2 : ℤ) := by norm_num
    rw [e, jacobiSym.at_two (by decide : Odd 3)]
    norm_num [ZMod.χ₈]
  have h3 : A343099.JacobiCharacter.chi 3 3 = 0 := by
    unfold A343099.JacobiCharacter.chi
    have e : ((3 : ℕ) : ℤ) = (3 : ℤ) := by norm_num
    rw [e, jacobiSym.eq_zero_iff_not_coprime]
    decide
  have h4 : A343099.JacobiCharacter.chi 3 4 = 1 := by
    unfold A343099.JacobiCharacter.chi
    have e : ((4 : ℕ) : ℤ) = ((2 : ℤ) * 2) := by norm_num
    rw [e, jacobiSym.mul_left, jacobiSym.at_two (by decide : Odd 3)]
    norm_num [ZMod.χ₈]
  simp only [A343099.FiniteConvolution.partialCoeff, A343099.FiniteConvolution.coeff]
  have e4 : Finset.Icc 1 4 = ({1, 2, 3, 4} : Finset ℕ) := by decide
  have d2 : Nat.divisors 2 = {1, 2} := by decide
  have d3 : Nat.divisors 3 = {1, 3} := by decide
  have d4 : Nat.divisors 4 = {1, 2, 4} := by decide
  simp [e4, d2, d3, d4, h1, h2, h3, h4]

/-- `(roots 3 4).card = 3`. -/
theorem roots_three_four : (A343099.RootDensity.roots 3 4).card = 3 := by
  decide +kernel

/-- `(roots 11 4).card = 4`. -/
theorem roots_eleven_four : (A343099.RootDensity.roots 11 4).card = 4 := by
  decide +kernel

/-- The archived statement holds at `(d, X) = (3, 4)` with the native
definitions. -/
theorem rootCountStatement_at_three_four :
    ((roots 3 4).card : ℤ) = partialCoeff (chi 3) 4 := by
  rw [show (roots 3 4).card = 3 from roots_three_four,
    show partialCoeff (chi 3) 4 = 3 from partialCoeff_chi_three_four]
  norm_num

/-- `partialCoeff (chi 11) 4 = 4`, again from `jacobiSym` lemmas. -/
theorem partialCoeff_chi_eleven_four :
    A343099.FiniteConvolution.partialCoeff (A343099.JacobiCharacter.chi 11) 4 = 4 := by
  have h1 : A343099.JacobiCharacter.chi 11 1 = 1 := by
    unfold A343099.JacobiCharacter.chi
    have e : ((1 : ℕ) : ℤ) = (1 : ℤ) := by norm_num
    rw [e, jacobiSym.one_left]
  have h2 : A343099.JacobiCharacter.chi 11 2 = -1 := by
    unfold A343099.JacobiCharacter.chi
    have e : ((2 : ℕ) : ℤ) = (2 : ℤ) := by norm_num
    rw [e, jacobiSym.at_two (by decide : Odd 11)]
    norm_num [ZMod.χ₈]
  have h3 : A343099.JacobiCharacter.chi 11 3 = 1 := by
    unfold A343099.JacobiCharacter.chi
    rw [jacobiSym.quadratic_reciprocity_three_mod_four (a := 3) (b := 11) (by decide) (by decide)]
    rw [jacobiSym.mod_left,
      show (↑(11 : ℕ) : ℤ) % (↑(3 : ℕ) : ℤ) = (2 : ℤ) from by norm_num,
      jacobiSym.at_two (by decide : Odd 3)]
    norm_num [ZMod.χ₈]
  have h4 : A343099.JacobiCharacter.chi 11 4 = 1 := by
    unfold A343099.JacobiCharacter.chi
    have e : ((4 : ℕ) : ℤ) = ((2 : ℤ) * 2) := by norm_num
    rw [e, jacobiSym.mul_left, jacobiSym.at_two (by decide : Odd 11)]
    norm_num [ZMod.χ₈]
  simp only [A343099.FiniteConvolution.partialCoeff, A343099.FiniteConvolution.coeff]
  have e4 : Finset.Icc 1 4 = ({1, 2, 3, 4} : Finset ℕ) := by decide
  have d2 : Nat.divisors 2 = {1, 2} := by decide
  have d3 : Nat.divisors 3 = {1, 3} := by decide
  have d4 : Nat.divisors 4 = {1, 2, 4} := by decide
  simp [e4, d2, d3, d4, h1, h2, h3, h4]

/-- The archived statement holds at `(d, X) = (11, 4)` with the native
definitions. -/
theorem rootCountStatement_at_eleven_four :
    ((roots 11 4).card : ℤ) = partialCoeff (chi 11) 4 := by
  rw [show (roots 11 4).card = 4 from roots_eleven_four,
    show partialCoeff (chi 11) 4 = 4 from partialCoeff_chi_eleven_four]
  norm_num

/-! ## §5. Axiom footprint -/

#print axioms roots_eq_native
#print axioms partialCoeff_eq_native
#print axioms partialCoeff_chi_eq_H2
#print axioms statement_apply
#print axioms rootLower_of_statement
#print axioms displayed_consumer_bound
#print axioms rootCount_at_fourth_power
#print axioms density_from_statement
#print axioms h2_from_statement
#print axioms rootCountStatement_at_three_four
#print axioms rootCountStatement_at_eleven_four

end A343099.ConcreteDensity
