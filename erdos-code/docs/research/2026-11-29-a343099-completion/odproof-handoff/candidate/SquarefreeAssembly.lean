import StatementAudit
import Mathlib.Data.Nat.Prime.Basic

namespace A343099.Consolidated

open OMA.S_oeis_a343099
open OMA.R_oeis_a343099_R1 (H2)

def PrimeLift : Prop :=
  ∀ d ∈ squarefreeCores, ∀ p : ℕ, p.Prime → p % 2 = 1 →
    ¬ (p = 3 ∧ (d = 3 ∨ d = 11)) → IsSumThreeDistinctOddSquares (d * p^2)

def SquarefreeObstructions : Prop :=
  ∀ d : ℕ, Squarefree d → Bad d → PrimeSupport d ∧ NoSmallSplit d

private theorem cores_mod_eight : ∀ d ∈ squarefreeCores, d % 8 = 3 := by
  decide +kernel

private theorem cores_in_exceptions : ∀ d ∈ squarefreeCores, d ∈ exceptions := by
  decide +kernel

/-- Prime lifting plus the two explicit 9-multiplier witnesses suffices for every odd multiplier. -/
theorem bad_odd_multipliers (lift : PrimeLift) {d f : ℕ} (hd : d ∈ squarefreeCores)
    (hf : f % 2 = 1) (hbad : ¬ IsSumThreeDistinctOddSquares (d * f^2)) :
    d * f^2 ∈ exceptions := by
  have modEight : d % 8 = 3 := cores_mod_eight d hd
  have modScale : f^2 % 8 = 1 := by
    have h : f % 8 = 1 ∨ f % 8 = 3 ∨ f % 8 = 5 ∨ f % 8 = 7 := by omega
    rw [Nat.pow_mod]
    rcases h with h | h | h | h <;> rw [h]
  have badScale : Bad (d * f^2) := ⟨by rw [Nat.mul_mod, modEight, modScale], hbad⟩
  have onlyThree (p : ℕ) (hp : p.Prime) (hpf : p ∣ f) : p = 3 ∧ (d = 3 ∨ d = 11) := by
    have hpodd : p % 2 = 1 := by
      by_contra! h
      have evenP : 2 ∣ p := Nat.dvd_of_mod_eq_zero (by omega)
      have evenF := Nat.mod_eq_zero_of_dvd (dvd_trans evenP hpf)
      omega
    by_contra h
    exact (bad_intermediate modEight hf badScale hpf).2 (lift d hd p hp hpodd h)
  by_cases hfOne : f = 1
  · simpa [hfOne] using cores_in_exceptions d hd
  obtain ⟨p, hp, hpf⟩ := Nat.exists_prime_and_dvd hfOne
  obtain ⟨hpThree, hdEither⟩ := onlyThree p hp hpf
  have hthree : 3 ∣ f := hpThree ▸ hpf
  have fnine : ¬ 9 ∣ f := by
    intro h9
    have hbadNine := (bad_intermediate modEight hf badScale h9).2
    rcases hdEither with rfl | rfl
    · exact hbadNine ⟨2, 3, 6, by decide, by decide, by decide⟩
    · exact hbadNine ⟨0, 3, 14, by decide, by decide, by decide⟩
  have hfThree : f = 3 := by
    obtain ⟨g, hg⟩ := hthree
    by_cases hgOne : g = 1
    · simpa [hgOne] using hg
    obtain ⟨q, hq, hqg⟩ := Nat.exists_prime_and_dvd hgOne
    have hqf : q ∣ f := hg ▸ dvd_mul_of_dvd_right hqg 3
    have hq3 := (onlyThree q hq hqf).1
    have h3g : 3 ∣ g := hq3 ▸ hqg
    obtain ⟨t, ht⟩ := h3g
    exact (fnine ⟨t, by rw [hg, ht]; omega⟩).elim
  rcases hdEither with rfl | rfl <;> rw [hfThree] <;> decide

/-- Only the squarefree core needs the two structural obstructions. -/
theorem target_from_squarefree_inputs (obstructions : SquarefreeObstructions) (cutoff : H2)
    (lift : PrimeLift) : Target := by
  intro n hn
  constructor
  · intro hrep hex
    exact StatementAudit.listed_exception_has_no_representation hex hrep
  · intro hex
    by_contra hnBad
    obtain ⟨d, f, he, hsf, hodd, hdBad⟩ := bad_squarefree_core ⟨hn, hnBad⟩
    obtain ⟨hsupport, hsplit⟩ := obstructions d hsf hdBad
    have hbound := cutoff d hsf hdBad.1 hdBad.2 hsupport
    have hc := exact_h3 d hsf hdBad.1 hbound hsupport (by
      intro q hq hqOdd hsize r hr hrq hroot
      apply hsplit q hq hqOdd hsize
      refine ⟨r, ?_, Nat.dvd_of_mod_eq_zero hroot⟩
      rw [Nat.dvd_iff_mod_eq_zero, Nat.mod_eq_of_lt hrq]
      exact Nat.ne_of_gt hr)
    rw [he] at hex hnBad
    exact hex (bad_odd_multipliers lift hc hodd hnBad)

#print axioms bad_odd_multipliers
#print axioms target_from_squarefree_inputs

end A343099.Consolidated
