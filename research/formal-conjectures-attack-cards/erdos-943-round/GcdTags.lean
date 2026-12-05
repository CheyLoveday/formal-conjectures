import FormalConjecturesForMathlib.Data.Nat.Full
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

/-!
# The positive gcd-tag adapter for Erdős #943

Source draft at Lean v4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474.
The native build has not been run.
-/

namespace Erdos943.GcdTags

/-- The primes which divide a positive reduced summand exactly once. -/
def singletonTags (u : ℕ) : Finset ℕ :=
  u.primeFactors.filter (fun p => ¬ p ^ 2 ∣ u)

/-- Each singleton prime in the reduced summand also divides the scale. -/
def TagsSupported (d u : ℕ) : Prop :=
  ∀ p ∈ singletonTags u, p ∣ d

theorem powerful_gcd {a b : ℕ} (ha : a.Powerful) (hb : b.Powerful) :
    (a.gcd b).Powerful := by
  by_cases ha0 : a = 0
  · simpa [ha0] using hb
  by_cases hb0 : b = 0
  · simpa [hb0] using ha
  intro p hp
  obtain ⟨prime, divides, _⟩ := Nat.mem_primeFactors.mp hp
  have left : p ∣ a := divides.trans (Nat.gcd_dvd_left a b)
  have right : p ∣ b := divides.trans (Nat.gcd_dvd_right a b)
  exact Nat.dvd_gcd (ha p (prime.mem_primeFactors left ha0))
    (hb p (prime.mem_primeFactors right hb0))

theorem powerful_mul_iff_tags {d u : ℕ} (hd : 0 < d) (hu : 0 < u)
    (hpowerful : d.Powerful) : (d * u).Powerful ↔ TagsSupported d u := by
  constructor
  · intro h p hp
    change p ∈ u.primeFactors.filter (fun q => ¬ q ^ 2 ∣ u) at hp
    obtain ⟨hpMem, hpSq⟩ := Finset.mem_filter.mp hp
    obtain ⟨prime, hpU, _⟩ := Nat.mem_primeFactors.mp hpMem
    by_contra hnot
    have hpProd : p ∣ d * u := dvd_mul_of_dvd_right hpU d
    have hpPow : p ^ 2 ∣ d * u :=
      h p (prime.mem_primeFactors hpProd (Nat.mul_pos hd hu).ne')
    have hcop : (p ^ 2).Coprime d := (prime.coprime_iff_not_dvd.mpr hnot).pow_left 2
    exact hpSq (hcop.dvd_of_dvd_mul_left hpPow)
  · intro h p hp
    obtain ⟨prime, hpProd, _⟩ := Nat.mem_primeFactors.mp hp
    by_cases hpD : p ∣ d
    · exact dvd_mul_of_dvd_left (hpowerful p (prime.mem_primeFactors hpD hd.ne')) u
    · have hpU := (prime.dvd_mul.mp hpProd).resolve_left hpD
      by_cases hpSq : p ^ 2 ∣ u
      · exact dvd_mul_of_dvd_right hpSq d
      · have hpTag : p ∈ singletonTags u := by
          unfold singletonTags
          exact Finset.mem_filter.mpr ⟨prime.mem_primeFactors hpU hu.ne', hpSq⟩
        exact (hpD (h p hpTag)).elim

/-- Ordered positive powerful summands with a prescribed sum. -/
@[ext] structure PositiveRep (n : ℕ) where
  left : ℕ
  right : ℕ
  left_pos : 0 < left
  right_pos : 0 < right
  left_powerful : left.Powerful
  right_powerful : right.Powerful
  sum_eq : left + right = n

/-- The reduced positive pair, its gcd scale and the canonical tag guards. -/
@[ext] structure TaggedRep (n : ℕ) where
  scale : ℕ
  left : ℕ
  right : ℕ
  scale_pos : 0 < scale
  left_pos : 0 < left
  right_pos : 0 < right
  scale_powerful : scale.Powerful
  coprime : left.Coprime right
  left_supported : TagsSupported scale left
  right_supported : TagsSupported scale right
  scaled_sum : scale * (left + right) = n

theorem TaggedRep.scale_dvd {n : ℕ} (r : TaggedRep n) : r.scale ∣ n :=
  ⟨r.left + r.right, r.scaled_sum.symm⟩

/-- Strip the actual gcd, retaining its value and both tag guards. -/
def encode {n : ℕ} (r : PositiveRep n) : TaggedRep n := by
  let d := r.left.gcd r.right
  have hdl : d ∣ r.left := Nat.gcd_dvd_left _ _
  have hdr : d ∣ r.right := Nat.gcd_dvd_right _ _
  have hd : 0 < d := Nat.gcd_pos_of_pos_left _ r.left_pos
  have hl : 0 < r.left / d := Nat.div_pos (Nat.le_of_dvd r.left_pos hdl) hd
  have hr : 0 < r.right / d := Nat.div_pos (Nat.le_of_dvd r.right_pos hdr) hd
  have el : d * (r.left / d) = r.left := Nat.mul_div_cancel' hdl
  have er : d * (r.right / d) = r.right := Nat.mul_div_cancel' hdr
  have hp : d.Powerful := powerful_gcd r.left_powerful r.right_powerful
  exact {
    scale := d
    left := r.left / d
    right := r.right / d
    scale_pos := hd
    left_pos := hl
    right_pos := hr
    scale_powerful := hp
    coprime := Nat.gcd_div_gcd_div_gcd_of_pos_left r.left_pos
    left_supported := (powerful_mul_iff_tags hd hl hp).mp (by simpa only [el] using r.left_powerful)
    right_supported := (powerful_mul_iff_tags hd hr hp).mp (by simpa only [er] using r.right_powerful)
    scaled_sum := by rw [Nat.mul_add, el, er, r.sum_eq]
  }

/-- Restore the original ordered pair by multiplying by the saved scale. -/
def decode {n : ℕ} (r : TaggedRep n) : PositiveRep n where
  left := r.scale * r.left
  right := r.scale * r.right
  left_pos := Nat.mul_pos r.scale_pos r.left_pos
  right_pos := Nat.mul_pos r.scale_pos r.right_pos
  left_powerful := (powerful_mul_iff_tags r.scale_pos r.left_pos r.scale_powerful).mpr
    r.left_supported
  right_powerful := (powerful_mul_iff_tags r.scale_pos r.right_pos r.scale_powerful).mpr
    r.right_supported
  sum_eq := by rw [← Nat.mul_add, r.scaled_sum]

private theorem decode_gcd {n : ℕ} (r : TaggedRep n) :
    Nat.gcd (r.scale * r.left) (r.scale * r.right) = r.scale := by
  rw [Nat.gcd_mul_left, r.coprime.gcd_eq_one, Nat.mul_one]

/-- A lossless change of coordinates on the positive ordered representation set. -/
def positiveRepEquivTagged (n : ℕ) : PositiveRep n ≃ TaggedRep n where
  toFun := encode
  invFun := decode
  left_inv := by
    intro r
    apply PositiveRep.ext
    · exact Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
    · exact Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)
  right_inv := by
    intro r
    apply TaggedRep.ext
    · exact decode_gcd r
    · change (r.scale * r.left) / (Nat.gcd (r.scale * r.left) (r.scale * r.right)) = r.left
      rw [decode_gcd r, Nat.mul_div_cancel_left _ r.scale_pos]
    · change (r.scale * r.right) / (Nat.gcd (r.scale * r.left) (r.scale * r.right)) = r.right
      rw [decode_gcd r, Nat.mul_div_cancel_left _ r.scale_pos]

end Erdos943.GcdTags
