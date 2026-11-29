import A343099.Defs

namespace A343099

/-- An integral binary quadratic form `aX^2 + bXY + cY^2`. -/
@[ext]
structure Bqf where
  a : ℤ
  b : ℤ
  c : ℤ
  deriving DecidableEq, Repr

namespace Bqf

def discriminant (F : Bqf) : ℤ := F.b * F.b - 4 * F.a * F.c

def PositiveDefinite (F : Bqf) : Prop := 0 < F.a ∧ 0 < F.c

/-- A primitive form: the three coefficient absolute values have gcd one. -/
def Primitive (F : Bqf) : Prop :=
  (F.a.natAbs.gcd (F.b.natAbs.gcd F.c.natAbs)) = 1

/-- Reducedness, with positive coefficients on either boundary. -/
def Reduced (F : Bqf) : Prop :=
  |F.b| ≤ F.a ∧ F.a ≤ F.c ∧ (F.a = |F.b| → 0 ≤ F.b) ∧ (F.a = F.c → 0 ≤ F.b)

/-- The explicit boundary forms associated with `u < v`. -/
def factor (u v : ℕ) : Bqf :=
  if v ≥ 3 * u then
    ⟨u, u, (u + v) / 4⟩
  else
    ⟨(u + v) / 4, (v - u) / 2, (u + v) / 4⟩

end Bqf

lemma odd_of_three_mod_eight {n : ℕ} (hn : n % 8 = 3) : Odd n := by
  rw [Nat.odd_iff]
  omega

lemma odd_factors_of_three_mod_eight {n u v : ℕ} (huv : u * v = n) (hn : n % 8 = 3) :
    Odd u ∧ Odd v := by
  have hodd : Odd (u * v) := huv ▸ odd_of_three_mod_eight hn
  exact Nat.odd_mul.mp hodd

lemma four_dvd_add_of_mul_three_mod_eight {n u v : ℕ} (huv : u * v = n) (hn : n % 8 = 3) :
    4 ∣ u + v := by
  obtain ⟨huo, hvo⟩ := odd_factors_of_three_mod_eight huv hn
  have hu4 : u % 4 = 1 ∨ u % 4 = 3 := by
    rw [Nat.odd_iff] at huo
    omega
  have hv4 : v % 4 = 1 ∨ v % 4 = 3 := by
    rw [Nat.odd_iff] at hvo
    omega
  have hmul : (u * v) % 4 = 3 := by rw [huv]; omega
  rw [Nat.mul_mod] at hmul
  rcases hu4 with hu4 | hu4 <;> rcases hv4 with hv4 | hv4
  all_goals
    rw [hu4, hv4] at hmul
    apply Nat.dvd_of_mod_eq_zero
    omega

lemma coprime_sum_fourth {u v : ℕ} (h : u.Coprime v) (h4 : 4 ∣ u + v) :
    u.Coprime ((u + v) / 4) := by
  have hq : 4 * ((u + v) / 4) = u + v := by omega
  have hkq : Nat.gcd u ((u + v) / 4) ∣ 4 * ((u + v) / 4) :=
    Dvd.dvd.mul_left (Nat.gcd_dvd_right _ _) 4
  have hku : Nat.gcd u ((u + v) / 4) ∣ u := Nat.gcd_dvd_left _ _
  have hknum : Nat.gcd u ((u + v) / 4) ∣ 4 * ((u + v) / 4) - u := Nat.dvd_sub hkq hku
  have hkv : Nat.gcd u ((u + v) / 4) ∣ v := by
    rw [show 4 * ((u + v) / 4) - u = v by omega] at hknum
    exact hknum
  have hk : Nat.Coprime (Nat.gcd u ((u + v) / 4)) (Nat.gcd u ((u + v) / 4)) :=
    Nat.Coprime.of_dvd hku hkv h
  simpa [Nat.gcd_self] using hk.gcd_eq_one

lemma coprime_sum_fourth_sub_half {u v : ℕ} (h : u.Coprime v)
    (h4 : 4 ∣ u + v) (hle : u ≤ v) : ((u + v) / 4).Coprime ((v - u) / 2) := by
  have hq : 4 * ((u + v) / 4) = u + v := by omega
  have hr : (v - u) / 2 * 2 = v - u := by
    apply Nat.div_mul_cancel
    apply Nat.dvd_of_mod_eq_zero
    omega
  have h2 : 2 * ((u + v) / 4) + (v - u) / 2 = v := by omega
  have h1 : 2 * ((u + v) / 4) - (v - u) / 2 = u := by omega
  have hkq : Nat.gcd ((u + v) / 4) ((v - u) / 2) ∣ 2 * ((u + v) / 4) :=
    Dvd.dvd.mul_left (Nat.gcd_dvd_left ((u + v) / 4) ((v - u) / 2)) 2
  have hkr : Nat.gcd ((u + v) / 4) ((v - u) / 2) ∣ (v - u) / 2 := Nat.gcd_dvd_right _ _
  have hku : Nat.gcd ((u + v) / 4) ((v - u) / 2) ∣ u := by
    have hs := Nat.dvd_sub hkq hkr
    rwa [h1] at hs
  have hkv : Nat.gcd ((u + v) / 4) ((v - u) / 2) ∣ v := by
    have hs := Nat.dvd_add hkq hkr
    rwa [h2] at hs
  have hk : Nat.Coprime (Nat.gcd ((u + v) / 4) ((v - u) / 2))
      (Nat.gcd ((u + v) / 4) ((v - u) / 2)) := Nat.Coprime.of_dvd hku hkv h
  simpa [Nat.gcd_self] using hk.gcd_eq_one

lemma factor_discriminant {u v : ℕ} (h4 : 4 ∣ (u : ℤ) + v) (h2 : 2 ∣ (v : ℤ) - u) :
    (Bqf.factor u v).discriminant = -(u * v : ℤ) := by
  have hq : (u + v : ℤ) / 4 * 4 = u + v := Int.ediv_mul_cancel h4
  have hr : (v - u : ℤ) / 2 * 2 = v - u := Int.ediv_mul_cancel h2
  unfold Bqf.factor Bqf.discriminant
  split <;> push_cast <;> nlinarith

lemma int_natAbs_sum_div4 (u v : ℕ) :
    (((u : ℤ) + v) / 4).natAbs = (u + v) / 4 := by
  rw [show ((u : ℤ) + v) / 4 = ((u + v) / 4 : ℕ) by norm_cast]
  exact Int.natAbs_natCast _

lemma int_natAbs_sub_div2 {u v : ℕ} (hle : u ≤ v) :
    (((v : ℤ) - u) / 2).natAbs = (v - u) / 2 := by
  rw [show ((v : ℤ) - u) / 2 = ((v - u) / 2 : ℕ) by
    rw [← Nat.cast_sub hle, Int.natCast_div]
    norm_num]
  exact Int.natAbs_natCast _

lemma factor_primitive {u v : ℕ} (h4 : 4 ∣ u + v) (hle : u ≤ v) (hcop : u.Coprime v) :
    (Bqf.factor u v).Primitive := by
  have h4' : 4 ∣ (u : ℤ) + v := by exact_mod_cast h4
  have hq := coprime_sum_fourth hcop h4
  have hqr := coprime_sum_fourth_sub_half hcop h4 hle
  unfold Bqf.factor Bqf.Primitive
  split
  · simp [int_natAbs_sum_div4, Int.natAbs_natCast, hq.gcd_eq_one]
  · simp [int_natAbs_sum_div4, int_natAbs_sub_div2 hle, hqr.symm.gcd_eq_one]

lemma factor_reduced {u v : ℕ} (hu : 0 < u) (huv : u < v)
    (h4 : 4 ∣ (u : ℤ) + v) (h2 : 2 ∣ (v : ℤ) - u) :
    (Bqf.factor u v).Reduced := by
  have hq : (u + v : ℤ) / 4 * 4 = u + v := Int.ediv_mul_cancel h4
  have hr : (v - u : ℤ) / 2 * 2 = v - u := Int.ediv_mul_cancel h2
  have hupos : (0 : ℤ) < u := by exact_mod_cast hu
  have hvpos : u < (v : ℤ) := by exact_mod_cast huv
  have hu' : (0 : ℤ) < (v - u) / 2 := by omega
  unfold Bqf.factor Bqf.Reduced
  split_ifs with hv
  · simp only [abs_of_pos hupos]
    refine ⟨le_rfl, by omega, fun _ ↦ hupos.le, fun _ ↦ hupos.le⟩
  · simp only [abs_of_nonneg hu'.le]
    exact ⟨by omega, le_rfl, fun _ ↦ hu'.le, fun _ ↦ hu'.le⟩

end A343099

namespace A343099

lemma factor_positive_definite {u v : ℕ} (hu : 0 < u) (huv : u < v)
    (h4 : 4 ∣ (u : ℤ) + v) (h2 : 2 ∣ (v : ℤ) - u) :
    (Bqf.factor u v).PositiveDefinite := by
  have hq : (u + v : ℤ) / 4 * 4 = u + v := Int.ediv_mul_cancel h4
  have hupos : (0 : ℤ) < u := by exact_mod_cast hu
  have hvpos : u < (v : ℤ) := by exact_mod_cast huv
  unfold Bqf.PositiveDefinite
  by_cases hv : v ≥ 3 * u
  · rw [Bqf.factor, ite_eq_left hv]
    dsimp
    exact ⟨hupos, by omega⟩
  · rw [Bqf.factor, ite_eq_right hv]
    dsimp
    exact ⟨by omega, by omega⟩

/-- Injectivity of the boundary-form construction on valid indices. -/
lemma factor_inj {u v s t : ℕ} (hu : 0 < u) (huv : u < v) (hs : 0 < s) (hst : s < t)
    (h4uv : 4 ∣ (u : ℤ) + v) (h4st : 4 ∣ (s : ℤ) + t)
    (h2uv : 2 ∣ (v : ℤ) - u) (h2st : 2 ∣ (t : ℤ) - s)
    (heq : Bqf.factor u v = Bqf.factor s t) :
    u = s ∧ v = t := by
  have hqu : (u + v : ℤ) / 4 * 4 = u + v := Int.ediv_mul_cancel h4uv
  have hqt : (s + t : ℤ) / 4 * 4 = s + t := Int.ediv_mul_cancel h4st
  have hru : (v - u : ℤ) / 2 * 2 = v - u := Int.ediv_mul_cancel h2uv
  have hrt : (t - s : ℤ) / 2 * 2 = t - s := Int.ediv_mul_cancel h2st
  have hu' : (0 : ℤ) < u := by exact_mod_cast hu
  have hs' : (0 : ℤ) < s := by exact_mod_cast hs
  have huv' : u < (v : ℤ) := by exact_mod_cast huv
  have hst' : s < (t : ℤ) := by exact_mod_cast hst
  by_cases hv : v ≥ 3 * u
  · by_cases ht : t ≥ 3 * s
    · rw [Bqf.factor, ite_eq_left hv] at heq
      rw [Bqf.factor, ite_eq_left ht] at heq
      obtain ⟨ha, hb, hc⟩ := Bqf.ext_iff.mp heq
      dsimp at ha hb hc
      have hus : u = s := by exact_mod_cast ha
      subst u
      exact ⟨rfl, by nlinarith⟩
    · rw [Bqf.factor, ite_eq_left hv] at heq
      rw [Bqf.factor, ite_eq_right ht] at heq
      obtain ⟨ha, hb, hc⟩ := Bqf.ext_iff.mp heq
      have hgt : ((t - s : ℤ) / 2) < ((s + t : ℤ) / 4) := by omega
      have hqeq : ((s + t : ℤ) / 4) = ((t - s : ℤ) / 2) := ha.symm.trans hb
      exact (ne_of_gt hgt hqeq).elim
  · by_cases ht : t ≥ 3 * s
    · rw [Bqf.factor, ite_eq_right hv] at heq
      rw [Bqf.factor, ite_eq_left ht] at heq
      obtain ⟨ha, hb, hc⟩ := Bqf.ext_iff.mp heq
      have hgt : ((v - u : ℤ) / 2) < ((u + v : ℤ) / 4) := by omega
      have hqeq : ((u + v : ℤ) / 4) = ((v - u : ℤ) / 2) := ha.trans hb.symm
      exact (ne_of_gt hgt hqeq).elim
    · rw [Bqf.factor, ite_eq_right hv] at heq
      rw [Bqf.factor, ite_eq_right ht] at heq
      obtain ⟨ha, hb, hc⟩ := Bqf.ext_iff.mp heq
      exact ⟨by nlinarith, by nlinarith⟩
