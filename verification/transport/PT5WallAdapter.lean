/-
A343099: purely algebraic adapter for a reported Shallit wall equation.

This file does NOT state or prove the external theorem
`primitive_norm_equation_of_bad_split`.  `WallEquation` is the exact,
source-qualified input which that theorem would have to supply (up to an
explicitly checked convention bridge).  We prove only modulo-four exclusion of
`c = 2`, doubling in the `c = 1` case, and the existing PT5/native consumers.

The nonzero root of a small split is important.  The external report says
`p ∤ k`; that alone does not imply `k ≠ 0`.  Here the split root supplies
`p ∤ b`, and primality then excludes `k = 0`.  No missing hypothesis is hidden.
-/
import PT5Arith
import FormReduction
import A343099.Target
import SquarefreeBoundary

namespace A343099.PT5.WallAdapter

open A343099.PT5

/-- The equation/congruence input requested from a source-qualified wall
norm-equation theorem.  The integer `r` is the same nonzero split root. -/
def WallEquation (d : ℕ) : Prop :=
  ∀ (p r : ℕ), p.Prime → p % 2 = 1 → ¬ p ∣ r → p ∣ r ^ 2 + d →
    ∃ k c : ℤ, (c = 1 ∨ c = 2 ∨ c = 4) ∧
      (d : ℤ) * k ^ 2 + (r : ℤ) ^ 2 = c * (p : ℤ) ^ 2

lemma sq_mod_four (z : ℤ) : z ^ 2 % 4 = 0 ∨ z ^ 2 % 4 = 1 := by
  obtain ⟨m, rfl | rfl⟩ := Int.even_or_odd' z
  · left
    rw [show (2 * m) ^ 2 = 4 * m ^ 2 by ring]
    omega
  · right
    rw [show (2 * m + 1) ^ 2 = 4 * (m * (m + 1)) + 1 by ring]
    omega

/-- The `c = 2` wall-equation case is impossible modulo four. -/
theorem not_eq_two {d p : ℕ} {k b : ℤ} (hd8 : d % 8 = 3) (hp2 : p % 2 = 1)
    (heq : (d : ℤ) * k ^ 2 + b ^ 2 = 2 * (p : ℤ) ^ 2) : False := by
  have hd4 : (d : ℤ) % 4 = 3 := by
    exact_mod_cast (show d % 4 = 3 by omega)
  have hp2Z : (p : ℤ) % 2 = 1 := by exact_mod_cast hp2
  have hk := sq_mod_four k
  have hb := sq_mod_four b
  have hp := sq_mod_four p
  have hpodd : (p : ℤ) ≡ 1 [ZMOD 2] := by
    simpa [Int.ModEq] using hp2Z
  have hp_sq_two : (p : ℤ) ^ 2 % 2 = 1 := by
    have h := (Int.ModEq.pow 2 hpodd)
    simpa [Int.ModEq] using h
  have hright : 2 * (p : ℤ) ^ 2 % 4 = 2 := by
    rw [Int.mul_emod]
    omega
  have hmod := congrArg (fun z : ℤ => z % 4) heq
  rw [Int.add_emod, Int.mul_emod, hd4, hright] at hmod
  omega

/-- A nonzero split root supplies the nonzero transport coefficient, even if
one started only with a bare norm equation in which `k = 0` was permitted. -/
theorem k_ne_zero {d p : ℕ} {k b c : ℤ} (hp : p.Prime)
    (hpb : ¬ (p : ℤ) ∣ b)
    (heq : (d : ℤ) * k ^ 2 + b ^ 2 = c * (p : ℤ) ^ 2) : k ≠ 0 := by
  intro hk
  apply hpb
  apply (Nat.prime_iff_prime_int.mp hp).dvd_of_dvd_pow
  refine ⟨c * (p : ℤ), ?_⟩
  rw [hk] at heq
  simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
    mul_zero, zero_add] at heq
  rw [heq]
  ring

/-- `c = 1` is reduced to `c = 4` by doubling both coordinates. -/
theorem double_one {d p : ℕ} {k b : ℤ} (hk : k ≠ 0)
    (heq : (d : ℤ) * k ^ 2 + b ^ 2 = (p : ℤ) ^ 2) :
    ∃ t l : ℤ, l ≠ 0 ∧ t ^ 2 + l ^ 2 * (d : ℤ) = 4 * (p : ℤ) ^ 2 := by
  refine ⟨2 * b, 2 * k, mul_ne_zero (by norm_num) hk, ?_⟩
  linear_combination 4 * heq

/-- The elementary conversion of a single wall-equation case to the exact
integral transport relation consumed by `PT5Arith`. -/
theorem transport_at_root_of_wall {d p : ℕ} {k b c : ℤ}
    (hd8 : d % 8 = 3) (hp2 : p % 2 = 1) (hp : p.Prime)
    (hpb : ¬ (p : ℤ) ∣ b) (hc : c = 1 ∨ c = 2 ∨ c = 4)
    (heq : (d : ℤ) * k ^ 2 + b ^ 2 = c * (p : ℤ) ^ 2) :
    ∃ t l : ℤ, l ≠ 0 ∧ t ^ 2 + l ^ 2 * (d : ℤ) = 4 * (p : ℤ) ^ 2 := by
  have hk := k_ne_zero hp hpb heq
  rcases hc with rfl | rfl | rfl
  · exact double_one hk (by simpa using heq)
  · exact (not_eq_two hd8 hp2 (by simpa using heq)).elim
  · exact ⟨b, k, hk, by linear_combination heq⟩

/-- A wall-equation supplier for every split root yields the PT5 transport
relation.  This is a conditional adapter, not the wall-equation proof. -/
theorem transportInt_of_wall {d : ℕ} (hd8 : d % 8 = 3)
    (h : WallEquation d) : TransportInt d := by
  intro p r hp hp2 hpr hroot
  obtain ⟨k, c, hc, heq⟩ := h p r hp hp2 hpr hroot
  have hpZ : ¬ (p : ℤ) ∣ (r : ℤ) := by
    intro hprZ
    exact hpr (Int.natCast_dvd_natCast.mp hprZ)
  exact transport_at_root_of_wall hd8 hp2 hp hpZ hc heq

/-- In particular a wall equation rules out all small odd split primes. -/
theorem noSmallSplit_of_wall {d : ℕ} (hd8 : d % 8 = 3)
    (h : WallEquation d) : NoSmallSplit d :=
  noSmallSplit_of_transportInt (transportInt_of_wall hd8 h)

/-! Exact literal comparisons, not independently redefined lookalikes. -/

theorem split_eq_native (n q : ℕ) : Split n q ↔ A343099.Split n q := Iff.rfl

theorem noSmallSplit_eq_native (d : ℕ) : NoSmallSplit d ↔ A343099.NoSmallSplit d :=
  Iff.rfl

theorem reducedForms_eq_native : reducedForms = A343099FormReduction.reducedForms :=
  rfl

/-- Native no-small-split consequence. -/
theorem native_noSmallSplit_of_wall {d : ℕ} (hd8 : d % 8 = 3)
    (h : WallEquation d) : A343099.NoSmallSplit d :=
  noSmallSplit_of_wall hd8 h

/-- The native reduced-form set really consumes PT5's no-interior corollary. -/
theorem native_no_interior_reducedForms_of_wall {d : ℕ}
    (hsf : Squarefree d) (hd8 : d % 8 = 3) (h : WallEquation d)
    {a b c : ℤ} (hf : (a, b, c) ∈ A343099FormReduction.reducedForms d) :
    ¬ (b < a ∧ a < c) := by
  rw [← reducedForms_eq_native] at hf
  exact no_interior_reducedForms hsf hd8 (transport_of_int (transportInt_of_wall hd8 h)) hf

/-- The same result in the native `Canonical` language. -/
theorem native_canonical_boundary_of_wall {d : ℕ}
    (hsf : Squarefree d) (hd8 : d % 8 = 3) (h : WallEquation d)
    {a b c : ℤ} (ha : 0 < a) (hab : -a < b) (hba : b ≤ a)
    (hac : a ≤ c) (hD : A343099FormReduction.D a b c = (d : ℤ)) :
    b = a ∨ a = c :=
  canonical_boundary hsf hd8 (transport_of_int (transportInt_of_wall hd8 h)) ha hab hba hac hD

#print axioms A343099.PT5.WallAdapter.sq_mod_four
#print axioms A343099.PT5.WallAdapter.not_eq_two
#print axioms A343099.PT5.WallAdapter.k_ne_zero
#print axioms A343099.PT5.WallAdapter.double_one
#print axioms A343099.PT5.WallAdapter.transport_at_root_of_wall
#print axioms A343099.PT5.WallAdapter.transportInt_of_wall
#print axioms A343099.PT5.WallAdapter.noSmallSplit_of_wall
#print axioms A343099.PT5.WallAdapter.native_noSmallSplit_of_wall
#print axioms A343099.PT5.WallAdapter.native_no_interior_reducedForms_of_wall
#print axioms A343099.PT5.WallAdapter.native_canonical_boundary_of_wall

end A343099.PT5.WallAdapter
