import PT5QuaternionTarget
import PrimeMassDensity
import PrimeMassGeometry
import PrimeMassComparison

/-! The native squarefree transport gives a single circle of radius two.
The generic spacing and Abel-summation inputs are shared with the source qualification. -/

namespace A343099.PrimeMass

open Finset Real A004432Spacing

theorem sourceSplit_iff {d p : ℕ} :
    A004432PrimeMass.Split d p ↔ p.Prime ∧ p % 2 = 1 ∧ A343099.Split d p := by
  constructor
  · rintro ⟨hp, hp₂, r, hr, he⟩
    haveI : NeZero p := ⟨hp.ne_zero⟩
    have hv : (r.val : ZMod p) = r := ZMod.natCast_zmod_val r
    refine ⟨hp, hp.eq_two_or_odd.resolve_left (by omega), r.val, ?_, ?_⟩
    · intro hd
      apply hr
      rwa [← hv, ZMod.natCast_eq_zero_iff]
    · apply (ZMod.natCast_eq_zero_iff (r.val ^ 2 + d) p).mp
      push_cast
      rwa [hv]
  · rintro ⟨hp, ho, r, hr, he⟩
    refine ⟨hp, by have := hp.two_le; omega, (r : ZMod p), ?_, ?_⟩
    · exact fun hz => hr ((ZMod.natCast_eq_zero_iff r p).mp hz)
    · have hcast := (ZMod.natCast_eq_zero_iff (r ^ 2 + d) p).mpr he
      push_cast at hcast
      exact hcast

theorem source_small_split {d : ℕ} (h : A343099.NoSmallSplit d) :
    ∀ p, A004432PrimeMass.Split d p → ¬ 4 * p ^ 2 < d := by
  intro p hp hs
  obtain ⟨hprime, hodd, hroot⟩ := sourceSplit_iff.mp hp
  exact h p hprime hodd hs hroot

private theorem witness_on_circle {d p : ℕ} (hlarge : 4 < d)
    (hsf : Squarefree d) (hbad : A343099.Bad d)
    (hs : A004432PrimeMass.Split d p) :
    ∃ (k b : ℤ) (u : ZMod d), 0 ≤ k ∧ 0 ≤ b ∧ (k : ZMod p) ≠ 0 ∧
      k ^ 2 * (d : ℤ) + b ^ 2 = 4 * (p : ℤ) ^ 2 ∧
      u ^ 2 = 4 ∧ (b : ZMod d) = u * (p : ℕ) := by
  obtain ⟨hp, ho, r, hr, hroot⟩ := sourceSplit_iff.mp hs
  obtain ⟨t, k, hk, he⟩ := QuaternionTarget.transport_at_root hsf hbad p r hp ho hr hroot
  let a : ℤ := |k|
  let b : ℤ := |t|
  have ha : 0 < a := abs_pos.mpr hk
  have hb : 0 ≤ b := abs_nonneg _
  have hnorm : a ^ 2 * (d : ℤ) + b ^ 2 = 4 * (p : ℤ) ^ 2 := by
    dsimp [a, b]
    rw [sq_abs, sq_abs]
    linarith only [he]
  have hlt : a < (p : ℤ) := by
    by_contra! h
    have hd : (4 : ℤ) < d := by exact_mod_cast hlarge
    have hp0 : (0 : ℤ) ≤ p := by positivity
    have hsquare : (p : ℤ) ^ 2 ≤ a ^ 2 := pow_le_pow_left₀ hp0 h 2
    have hfour := mul_le_mul_of_nonneg_left hsquare (show (0 : ℤ) ≤ 4 by decide)
    have hprod := mul_lt_mul_of_pos_left hd (sq_pos_of_ne_zero ha.ne')
    linarith only [hnorm, hfour, hprod, sq_nonneg b]
  have hunit : (a : ZMod p) ≠ 0 := by
    intro hz
    have hadiv := (ZMod.intCast_zmod_eq_zero_iff_dvd a p).mp hz
    obtain ⟨j, hj⟩ := hadiv
    have hp0 : (0 : ℤ) < p := by exact_mod_cast hp.pos
    have hj0 : 0 < j := by
      by_contra! hj0
      linarith only [ha, hj, mul_nonpos_of_nonneg_of_nonpos hp0.le hj0]
    have hle := mul_le_mul_of_nonneg_left (show (1 : ℤ) ≤ j by omega) hp0.le
    linarith only [hj, hlt, hle]
  have hcop : p.Coprime d := hp.coprime_iff_not_dvd.mpr (by
    intro hd
    let : Fact p.Prime := ⟨hp⟩
    obtain ⟨_, _, u, hu, heq⟩ := hs
    rw [(ZMod.natCast_eq_zero_iff d p).mpr hd, add_zero] at heq
    exact (pow_ne_zero 2 hu) heq)
  obtain ⟨u, hu, hub⟩ := label_exists (c := 4) hcop (by simpa using hnorm)
  exact ⟨a, b, u, ha.le, hb, hunit, hnorm, by simpa using hu, hub⟩

open Classical in
theorem split_count {d X : ℕ} (hlarge : 4 < d) (hX : 0 < X)
    (hsf : Squarefree d) (hbad : A343099.Bad d) :
    (((Icc 0 X).filter (A004432PrimeMass.Split d)).card : ℝ) ≤
      2 * scaledMultiplicity d + (5 * scaledMultiplicity d / sqrt d) * X := by
  classical
  let P := (Icc 0 X).filter (A004432PrimeMass.Split d)
  have split (p : P) : A004432PrimeMass.Split d p.val := (mem_filter.mp p.property).2
  choose k b u hk hb hu hnorm husq hres using
    (fun p : P => witness_on_circle hlarge hsf hbad (split p))
  let s := sqrt (d : ℝ)
  let δ := sqrt (2 * (d : ℝ)) / X
  let B := ⌊2 * sqrt (4 : ℝ) / δ⌋₊ + 1
  have hd0 : 0 < d := by omega
  have hs : 0 < s := sqrt_pos.mpr (by exact_mod_cast hd0)
  have hδ : 0 < δ := by dsimp [δ]; positivity
  have labels (p : P) : u p ∈ squareRoots d 4 := by
    classical
    simp [squareRoots, hd0.ne', husq p]
  have hfibre (v : ZMod d) (hv : v ∈ squareRoots d 4) :
      ((Finset.univ : Finset P).filter (fun p => u p = v)).card ≤ B := by
    let T := (Finset.univ : Finset P).filter (fun p => u p = v)
    have hv' : v ^ 2 = 4 := by simpa [squareRoots, hd0.ne'] using hv
    have hlabel (i : T) : u i.val = v := (mem_filter.mp i.property).2
    have hcard := primes_per_root (ι := T) (c := 4) hd0 hX
      (fun i => i.val.val) (fun i => k i.val) (fun i => b i.val) v
      (fun i => (split i.val).1) (fun _ _ e => Subtype.ext (Subtype.ext e))
      (fun i => (mem_Icc.mp (mem_filter.mp i.val.property).1).2)
      (fun i => hk i.val) (fun i => hb i.val) (fun i => hu i.val)
      (fun i => by simpa using hnorm i.val) (by simpa using hv')
      (fun i => by simpa only [hlabel i] using hres i.val)
    rw [Fintype.card_coe] at hcard
    change T.card ≤ B
    simpa only [B, δ, Nat.cast_ofNat] using hcard
  have hc := Finset.card_le_mul_card_image_of_maps_to (s := (Finset.univ : Finset P))
    (t := squareRoots d 4) (f := u) (fun p _ => labels p) B hfibre
  have hroots := (root_count_squarefree hsf 4).trans
    (Nat.pow_le_pow_right (by decide : 0 < 2) (Finset.card_le_card (erase_subset 2 d.primeFactors)))
  have hnat : P.card ≤ B * 2 ^ d.primeFactors.card := by
    simpa only [Finset.card_univ, Fintype.card_coe] using hc.trans (Nat.mul_le_mul_left B hroots)
  have hB : (B : ℝ) ≤ (2 * sqrt (4 : ℝ) / δ) + 1 := by
    dsimp [B]
    push_cast
    exact add_le_add_left (Nat.floor_le (show 0 ≤ 2 * sqrt (4 : ℝ) / δ by positivity)) 1
  have hs₂ : 0 < sqrt (2 : ℝ) := by positivity
  have hs₂' : 4 / 3 ≤ sqrt (2 : ℝ) := Real.le_sqrt_of_sq_le (by norm_num)
  have hB' : (B : ℝ) ≤ 1 + 3 * (X : ℝ) / s := calc
    (B : ℝ) ≤ 2 * sqrt (4 : ℝ) / δ + 1 := hB
    _ = (4 / sqrt (2 : ℝ)) * (X : ℝ) / s + 1 := by
      dsimp [δ, s]
      rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2), show sqrt (4 : ℝ) = 2 by norm_num]
      have hXr : (0 : ℝ) < X := by exact_mod_cast hX
      field_simp [hXr.ne', hs₂.ne', show sqrt (d : ℝ) ≠ 0 from hs.ne'] <;> ring
    _ ≤ 1 + 3 * (X : ℝ) / s := by
      have c : 4 / sqrt (2 : ℝ) ≤ 3 := (div_le_iff₀ hs₂).mpr (by linarith only [hs₂'])
      have hx : 0 ≤ (X : ℝ) := by positivity
      have h := div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right c hx) hs.le
      linarith only [h]
  have hreal : (P.card : ℝ) ≤ B * (2 : ℝ) ^ d.primeFactors.card := by exact_mod_cast hnat
  have hpow : 0 ≤ (2 : ℝ) ^ d.primeFactors.card := by positivity
  calc
    (P.card : ℝ) ≤ (1 + 3 * (X : ℝ) / s) * (2 : ℝ) ^ d.primeFactors.card :=
      hreal.trans (mul_le_mul_of_nonneg_right hB' hpow)
    _ ≤ 2 * scaledMultiplicity d + (5 * scaledMultiplicity d / sqrt d) * X := by
      have h : 0 ≤ (1 / 5 : ℝ) * 2 ^ d.primeFactors.card := by positivity
      dsimp [s, scaledMultiplicity]
      ring_nf at h ⊢
      linarith only [h]

theorem split_weight {d : ℕ} (hlarge : 4 < d) (hsf : Squarefree d)
    (hbad : A343099.Bad d) {a b : ℝ} (ha : exp 1 ≤ a) (hab : a ≤ b) :
    A004432PrimeMass.splitInterval d ⌊a⌋₊ ⌊b⌋₊ ≤
      2 * scaledMultiplicity d * (log a / a) + (5 * scaledMultiplicity d / sqrt d) *
        (log a + (log b ^ 2 - log a ^ 2) / 2) := by
  classical
  unfold A004432PrimeMass.splitInterval A004432PrimeMass.weight
  apply affine_weight_bound _ (fun p => by
    unfold A004432PrimeMass.splitIndicator
    split_ifs <;> norm_num) ha hab
  intro t ht
  have ht₁ : 1 ≤ t := (one_le_exp (by norm_num : (0 : ℝ) ≤ 1)).trans (ha.trans ht.1)
  have htN : 0 < ⌊t⌋₊ := Nat.floor_pos.mpr ht₁
  have hc := split_count hlarge htN hsf hbad
  have heq :
      (∑ k ∈ Icc 0 ⌊t⌋₊, A004432PrimeMass.splitIndicator d k) =
        (((Icc 0 ⌊t⌋₊).filter (A004432PrimeMass.Split d)).card : ℝ) := by
    simp [A004432PrimeMass.splitIndicator, Finset.sum_boole]
  rw [heq]
  have hfloor : (⌊t⌋₊ : ℝ) ≤ t := Nat.floor_le (zero_le_one.trans ht₁)
  have hcoef : 0 ≤ 5 * scaledMultiplicity d / sqrt d := by
    unfold scaledMultiplicity
    positivity
  exact hc.trans (add_le_add_right (mul_le_mul_of_nonneg_left hfloor hcoef) _)

#print axioms A343099.PrimeMass.sourceSplit_iff
#print axioms A343099.PrimeMass.split_count
#print axioms A343099.PrimeMass.split_weight

end A343099.PrimeMass
