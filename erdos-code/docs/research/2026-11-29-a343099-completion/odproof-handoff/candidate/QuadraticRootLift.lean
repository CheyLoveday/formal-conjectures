import Mathlib

namespace A343099.RootDensity

/-- Lift a simple root of the monic polynomial X² + X + c by one base-p digit.
The original residue is preserved because the correction is a multiple of pᵏ. -/
theorem lift_simple_root {p k : ℕ} (hp : p.Prime) (hk : 0 < k) (c r : ℤ)
    (hroot : (p : ℤ) ^ k ∣ r ^ 2 + r + c)
    (hsimple : ¬(p : ℤ) ∣ 2 * r + 1) :
    ∃ digit : ℕ, digit < p ∧
      (p : ℤ) ^ (k + 1) ∣
        (r + (p : ℤ) ^ k * (digit : ℤ)) ^ 2 +
          (r + (p : ℤ) ^ k * (digit : ℤ)) + c := by
  letI : Fact p.Prime := ⟨hp⟩
  letI : NeZero p := ⟨hp.ne_zero⟩
  obtain ⟨q, hq⟩ := hroot
  have hunit : ((2 * r + 1 : ℤ) : ZMod p) ≠ 0 :=
    fun hz => hsimple ((ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp hz)
  let u : ZMod p := -(q : ZMod p) / ((2 * r + 1 : ℤ) : ZMod p)
  have hu : (((2 * r + 1) * (u.val : ℤ) + q : ℤ) : ZMod p) = 0 := by
    rw [Int.cast_add, Int.cast_mul, Int.cast_natCast, ZMod.natCast_zmod_val]
    dsimp only [u]
    field_simp [hunit] <;> ring
  obtain ⟨v, hv⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp hu
  refine ⟨u.val, ZMod.val_lt u, ⟨v + (p : ℤ) ^ (k - 1) * (u.val : ℤ) ^ 2, ?_⟩⟩
  have hpowers : (p : ℤ) * (p : ℤ) ^ (k - 1) = (p : ℤ) ^ k := by
    rw [← pow_succ', show k - 1 + 1 = k by omega]
  calc
    _ = (r ^ 2 + r + c) + (p : ℤ) ^ k * ((2 * r + 1) * (u.val : ℤ)) +
        ((p : ℤ) ^ k) ^ 2 * (u.val : ℤ) ^ 2 := by ring
    _ = (p : ℤ) ^ k * ((2 * r + 1) * (u.val : ℤ) + q) +
        ((p : ℤ) ^ k) ^ 2 * (u.val : ℤ) ^ 2 := by rw [hq]; ring
    _ = _ := by
      rw [hv, pow_succ]
      linear_combination (-((p : ℤ) ^ k) * (u.val : ℤ) ^ 2) * hpowers

end A343099.RootDensity
