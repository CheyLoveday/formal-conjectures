import FormReduction
import FiniteDensity
import CutoffJoin
import Mathlib.Data.Int.GCD
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

namespace A343099.RootDensity

open A343099FormReduction
open scoped BigOperators

abbrev Vector := ℤ × ℤ
abbrev RootData := ℕ × ℕ × ℕ
abbrev SignedRoot := RootData × Bool

private def polynomial (d r : ℕ) : ℕ := r^2 + r + (d+1)/4

/-- The entries are the scale, the primitive norm, and the residue. -/
def roots (d X : ℕ) : Finset RootData :=
  ((Finset.Icc 1 X) ×ˢ (Finset.Icc 1 X ×ˢ Finset.range X)).filter
    (fun t => t.1^2 * t.2.1 ≤ X ∧ t.2.2 < t.2.1 ∧ t.2.1 ∣ polynomial d t.2.2)

private theorem root_mem {d X : ℕ} {t : RootData} (ht : t ∈ roots d X) :
    0 < t.1 ∧ 0 < t.2.1 ∧ t.1^2 * t.2.1 ≤ X ∧
      t.2.2 < t.2.1 ∧ t.2.1 ∣ polynomial d t.2.2 := by
  obtain ⟨hbox, hdata⟩ := Finset.mem_filter.mp ht
  obtain ⟨hg, hm⟩ := Finset.mem_product.mp hbox
  exact ⟨(Finset.mem_Icc.mp hg).1, (Finset.mem_Icc.mp (Finset.mem_product.mp hm).1).1,
    hdata⟩

private def det (v w : Vector) : ℤ := v.1 * w.2 - v.2 * w.1

private def norm (F : Form) (v : Vector) : ℤ := Q F.1 F.2.1 F.2.2 v.1 v.2

private def middle (F : Form) (v w : Vector) : ℤ :=
  polar F.1 F.2.1 F.2.2 v.1 v.2 w.1 w.2

private def scale (g : ℤ) (v : Vector) : Vector := (g*v.1, g*v.2)

private theorem lift_root {d X : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3)
    (t : RootData) (ht : t ∈ roots d X) :
    ∃ (F : Form) (v w : Vector), F ∈ reducedForms d ∧ det v w = 1 ∧
      norm F v = (t.2.1 : ℤ) ∧ middle F v w = 2*(t.2.2 : ℤ)+1 := by
  obtain ⟨_, hm, _, _, hdiv⟩ := root_mem ht
  obtain ⟨c, hc⟩ := hdiv
  have hd4 : 4*((d+1)/4) = d+1 := by omega
  have hcZ : (t.2.2 : ℤ)^2 + (t.2.2 : ℤ) + (((d+1)/4 : ℕ) : ℤ) =
      (t.2.1 : ℤ) * (c : ℤ) := by exact_mod_cast hc
  have h4Z : 4 * (((d+1)/4 : ℕ) : ℤ) = (d : ℤ) + 1 := by exact_mod_cast hd4
  have hD : D (t.2.1 : ℤ) (2*(t.2.2 : ℤ)+1) (c : ℤ) = (d : ℤ) := by
    unfold D
    linear_combination -4*hcZ + h4Z
  obtain ⟨a,b,e,x,y,z,w,hF,hdet,hv,hmiddle,_⟩ :=
    root_form_lift d (by omega) hsf (t.2.1 : ℤ) (2*(t.2.2 : ℤ)+1) c
      (by exact_mod_cast hm) hD
  exact ⟨(a,b,e),(x,y),(z,w),hF,hdet,hv,hmiddle⟩

private theorem oriented_gcd {v w : Vector} (h : det v w = 1) :
    v.1.gcd v.2 = 1 := by
  apply Nat.dvd_one.mp
  have hx := Int.gcd_dvd_left v.1 v.2
  have hy := Int.gcd_dvd_right v.1 v.2
  have hd : (↑(v.1.gcd v.2) : ℤ) ∣ det v w :=
    dvd_sub (dvd_mul_of_dvd_left hx _) (dvd_mul_of_dvd_left hy _)
  rw [h] at hd
  exact_mod_cast hd

private theorem scale_gcd (g : ℕ) (v : Vector) (h : v.1.gcd v.2 = 1) :
    (scale g v).1.gcd (scale g v).2 = g := by
  change Nat.gcd (((g : ℤ)*v.1).natAbs) (((g : ℤ)*v.2).natAbs) = g
  rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_natCast, Nat.gcd_mul_left]
  change g * v.1.gcd v.2 = g
  rw [h, mul_one]

private theorem det_sign (s : Bool) (v w : Vector) :
    det (scale (if s then -1 else 1) v) (scale (if s then -1 else 1) w) = det v w := by
  cases s <;> simp [det, scale]

private theorem norm_scale (g : ℤ) (F : Form) (v : Vector) :
    norm F (scale g v) = g^2 * norm F v := by
  simp only [norm, scale, Q]
  ring

private theorem middle_sign (s : Bool) (F : Form) (v w : Vector) :
    middle F (scale (if s then -1 else 1) v) (scale (if s then -1 else 1) w) =
      middle F v w := by
  cases s <;> simp [middle, polar, scale]

private theorem unsigned_root_unique {d X : ℕ} {t u : RootData}
    (ht : t ∈ roots d X) (hu : u ∈ roots d X)
    {F : Form} {v w w' : Vector}
    (hv : norm F v = (t.2.1 : ℤ)) (hv' : norm F v = (u.2.1 : ℤ))
    (hw : det v w = 1) (hw' : det v w' = 1)
    (hr : middle F v w = 2*(t.2.2 : ℤ)+1)
    (hr' : middle F v w' = 2*(u.2.2 : ℤ)+1) :
      t.2 = u.2 := by
  have hm : t.2.1 = u.2.1 := by exact_mod_cast hv.symm.trans hv'
  obtain ⟨k, _, _, hk⟩ := completion_shift (a := F.1) (b := F.2.1) (c := F.2.2) hw hw'
  change middle F v w' = middle F v w + 2*norm F v*k at hk
  rw [hr, hr', hv] at hk
  have he : (u.2.2 : ℤ) = (t.2.2 : ℤ) :=
    root_unique (by exact_mod_cast (root_mem ht).2.1) (by positivity)
      (by exact_mod_cast (root_mem ht).2.2.2.1) (by positivity)
      (by rw [hm]; exact_mod_cast (root_mem hu).2.2.2.1) hk
  exact Prod.ext hm (by exact_mod_cast he.symm)

/-- The principal form is in the very same finite set used by the cutoff. -/
theorem principal_mem {d : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3) :
    ((1 : ℤ), (1 : ℤ), (((d+1)/4 : ℕ) : ℤ)) ∈ reducedForms d := by
  have h4 : 4*((d+1)/4) = d+1 := by omega
  have h4Z : 4 * (((d+1)/4 : ℕ) : ℤ) = (d : ℤ) + 1 := by exact_mod_cast h4
  apply canonical_mem hsf
  · exact ⟨by norm_num, by norm_num, le_rfl, by exact_mod_cast (show 1 ≤ (d+1)/4 by omega),
      fun _ => by norm_num⟩
  · unfold D
    linarith

theorem reducedForms_eq (d : ℕ) :
    reducedForms d = A343099.Consolidated.Cutoff.reducedForms d := rfl

theorem count_pos {d : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3) :
    1 ≤ A343099.Consolidated.Cutoff.h d := by
  unfold A343099.Consolidated.Cutoff.h
  rw [← reducedForms_eq]
  exact Finset.card_pos.mpr ⟨_, principal_mem hsf hd⟩

private theorem neg_ne_self {v w : Vector} (h : det v w = 1) :
    scale (-1) v ≠ v := by
  intro he
  have hx := congrArg Prod.fst he
  have hy := congrArg Prod.snd he
  change -1 * v.1 = v.1 at hx
  change -1 * v.2 = v.2 at hy
  have hx0 : v.1 = 0 := by omega
  have hy0 : v.2 = 0 := by omega
  simp [det, hx0, hy0] at h

private theorem scale_injective {g : ℤ} (hg : g ≠ 0) :
    Function.Injective (scale g) := by
  intro v w he
  have hx := congrArg Prod.fst he
  have hy := congrArg Prod.snd he
  exact Prod.ext (mul_left_cancel₀ hg hx) (mul_left_cancel₀ hg hy)

private theorem form_data {d : ℕ} {F : Form} (h : F ∈ reducedForms d) :
    1 ≤ F.1 ∧ F.1 ≤ (d : ℤ) ∧ D F.1 F.2.1 F.2.2 = (d : ℤ) := by
  obtain ⟨hb, hf⟩ := Finset.mem_filter.mp h
  exact ⟨(Finset.mem_Icc.mp (Finset.mem_product.mp hb).1).1,
    (Finset.mem_Icc.mp (Finset.mem_product.mp hb).1).2, hf.2.2.2.2.1⟩

/-- The finite signed-root image supplies the whole geometric upper bound. -/
theorem roster_bound {d X : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3) (hX : 0 < X) :
    2 * ((roots d X).card : ℝ) ≤
      (A343099.Consolidated.Cutoff.h d : ℝ) *
        ((85/12) * (X : ℝ) / Real.sqrt d + 19 * Real.sqrt X + 8) := by
  classical
  let T := {t // t ∈ roots d X}
  choose F v w hF hdet hv hr using fun t : T => lift_root hsf hd t.val t.property
  let signed (s : Bool) (u : Vector) := scale (if s then -1 else 1) u
  let f (t : T × Bool) : Form × Vector :=
    (F t.1, scale (t.1.val.1 : ℤ) (signed t.2 (v t.1)))
  have hnorm (t : T × Bool) : norm (F t.1) (signed t.2 (v t.1)) = (t.1.val.2.1 : ℤ) := by
    dsimp only [signed]
    rw [norm_scale, hv]
    cases t.2 <;> simp
  have hpolar (t : T × Bool) :
      middle (F t.1) (signed t.2 (v t.1)) (signed t.2 (w t.1)) =
        2 * (t.1.val.2.2 : ℤ) + 1 := by
    dsimp only [signed]
    rw [middle_sign, hr]
  have hdet' (t : T × Bool) : det (signed t.2 (v t.1)) (signed t.2 (w t.1)) = 1 := by
    dsimp only [signed]
    rw [det_sign, hdet]
  have hG (t : T × Bool) : (f t).2.1.gcd (f t).2.2 = t.1.val.1 :=
    scale_gcd _ _ (oriented_gcd (hdet' t))
  have inj : Function.Injective f := by
    intro t u he
    have hform : F t.1 = F u.1 := congrArg Prod.fst he
    have hvec : (f t).2 = (f u).2 := congrArg Prod.snd he
    have hg : t.1.val.1 = u.1.val.1 := by rw [← hG t, ← hG u, hvec]
    have hvec' : signed t.2 (v t.1) = signed u.2 (v u.1) := by
      change scale (t.1.val.1 : ℤ) _ = scale (u.1.val.1 : ℤ) _ at hvec
      rw [← hg] at hvec
      apply scale_injective _ hvec
      exact_mod_cast (root_mem t.1.property).1.ne'
    have htu : t.1 = u.1 := by
      apply Subtype.ext
      refine Prod.ext hg (unsigned_root_unique t.1.property u.1.property
        (w' := signed u.2 (w u.1)) (hnorm t) ?_ (hdet' t) ?_ (hpolar t) ?_)
      · rw [hform, hvec']; exact hnorm u
      · rw [hvec']; exact hdet' u
      · rw [hform, hvec']; exact hpolar u
    have hsign : t.2 = u.2 := by
      rw [← htu] at hvec'
      by_contra! hs
      cases ht : t.2 <;> cases hu : u.2
      · exact hs (ht.trans hu.symm)
      · rw [ht, hu] at hvec'
        apply neg_ne_self (hdet t.1)
        simpa [signed, scale] using hvec'.symm
      · rw [ht, hu] at hvec'
        apply neg_ne_self (hdet t.1)
        simpa [signed, scale] using hvec'
      · exact hs (ht.trans hu.symm)
    exact Prod.ext htu hsign
  let I := (Finset.univ : Finset (T × Bool)).image f
  have hI : I.card = 2 * (roots d X).card := by
    change ((Finset.univ : Finset (T × Bool)).image f).card = _
    rw [Finset.card_image_of_injOn inj.injOn]
    simp [T, Nat.mul_comm]
  let fibre (a : Form) := ((I.filter fun t => t.1 = a).image Prod.snd)
  have hfibre (a : Form) : (fibre a).card = (I.filter fun t => t.1 = a).card := by
    apply Finset.card_image_of_injOn
    intro t ht u hu hv'
    exact Prod.ext ((Finset.mem_filter.mp ht).2.trans (Finset.mem_filter.mp hu).2.symm) hv'
  have hpartition : I.card = ∑ a ∈ reducedForms d, (fibre a).card := by
    simp_rw [hfibre]
    apply Finset.card_eq_sum_card_fiberwise
    intro p hp
    obtain ⟨t, _, rfl⟩ := Finset.mem_image.mp hp
    exact hF t.1
  have hbound (a : Form) (ha : a ∈ reducedForms d) :
      ((fibre a).card : ℝ) ≤
        (85/12) * (X : ℝ) / Real.sqrt d + 19 * Real.sqrt X + 8 := by
    obtain ⟨h1, h2, hD⟩ := form_data ha
    apply A343099FiniteDensity.form_count (fibre a) (a.1 : ℝ) (a.2.1 : ℝ) (a.2.2 : ℝ)
    · exact_mod_cast h1
    · exact_mod_cast h2
    · exact_mod_cast hX
    · unfold D at hD
      exact_mod_cast hD
    · intro p hp
      obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
      obtain ⟨hqI, haeq⟩ := Finset.mem_filter.mp hq
      obtain ⟨t, _, rfl⟩ := Finset.mem_image.mp hqI
      change F t.1 = a at haeq
      have hN : norm a (f t).2 ≤ (X : ℤ) := by
        rw [← haeq]
        change norm (F t.1) (scale (t.1.val.1 : ℤ) (signed t.2 (v t.1))) ≤ (X : ℤ)
        rw [norm_scale, hnorm]
        exact_mod_cast (root_mem t.1.property).2.2.1
      unfold norm Q at hN
      exact_mod_cast hN
  calc
    2 * ((roots d X).card : ℝ) = ∑ a ∈ reducedForms d, ((fibre a).card : ℝ) := by
      exact_mod_cast hI.symm.trans hpartition
    _ ≤ ∑ _ ∈ reducedForms d, ((85/12) * (X : ℝ) / Real.sqrt d + 19 * Real.sqrt X + 8) :=
      Finset.sum_le_sum hbound
    _ = _ := by
      rw [Finset.sum_const, nsmul_eq_mul, reducedForms_eq]
      rfl

def residues (d m : ℕ) : Finset ℕ :=
  (Finset.range m).filter (fun r => m ∣ polynomial d r)

/-- Arithmetic can count the actual roster one primitive norm at a time. -/
theorem roots_card_eq (d X : ℕ) :
    (roots d X).card =
      ∑ g ∈ Finset.Icc 1 X, ∑ m ∈ Finset.Icc 1 (X/g^2), (residues d m).card := by
  let row (g : ℕ) :=
    (Finset.Icc 1 (X/g^2) ×ˢ Finset.range X).filter
      (fun mr => mr.2 < mr.1 ∧ mr.1 ∣ polynomial d mr.2)
  have houter :
      (∑ t ∈ roots d X, (1 : ℕ)) =
        ∑ g ∈ Finset.Icc 1 X, ∑ _ ∈ row g, (1 : ℕ) := by
    apply Finset.sum_finset_product
    intro t
    simp only [roots, row, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc,
      Finset.mem_range]
    constructor
    · intro ⟨⟨hg, ⟨hm,hr⟩⟩, hgm, hlt, hdiv⟩
      have hg0 : 0 < t.1^2 := pow_pos hg.1 2
      have hm' : t.2.1 ≤ X/t.1^2 :=
        (Nat.le_div_iff_mul_le hg0).mpr (by simpa only [mul_comm] using hgm)
      exact ⟨hg, ⟨⟨hm.1, hm'⟩, hr⟩, hlt, hdiv⟩
    · intro ⟨hg, ⟨⟨hm,hr⟩,hlt,hdiv⟩⟩
      have hg0 : 0 < t.1^2 := pow_pos hg.1 2
      have hgm := (Nat.le_div_iff_mul_le hg0).mp hm.2
      exact ⟨⟨hg, ⟨⟨hm.1,hm.2.trans (Nat.div_le_self _ _)⟩,hr⟩⟩,
        by simpa only [mul_comm] using hgm, hlt, hdiv⟩
  have hinner (g : ℕ) :
      (∑ _ ∈ row g, (1 : ℕ)) =
        ∑ m ∈ Finset.Icc 1 (X/g^2), ∑ _ ∈ residues d m, (1 : ℕ) := by
    apply Finset.sum_finset_product
    intro mr
    simp only [row, residues, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc,
      Finset.mem_range]
    constructor
    · exact fun ⟨⟨hm,_⟩,hr,hdiv⟩ => ⟨hm,hr,hdiv⟩
    · intro ⟨hm,hr,hdiv⟩
      exact ⟨⟨hm,hr.trans_le (hm.2.trans (Nat.div_le_self _ _))⟩,hr,hdiv⟩
  simp_rw [hinner] at houter
  simpa using houter

theorem ramified_residues {d p : ℕ} (hd : d % 8 = 3)
    (hp : p.Prime) (hodd : p % 2 = 1) (hpd : p ∣ d) :
    residues d p = {(p-1)/2} := by
  have hd4 : 4*((d+1)/4) = d+1 := by omega
  have he (r : ℕ) : (2*r+1)^2+d = 4*polynomial d r := by
    unfold polynomial
    nlinarith only [hd4]
  ext r
  simp only [residues, Finset.mem_filter, Finset.mem_range, Finset.mem_singleton]
  constructor
  · intro ⟨hr,hdiv⟩
    have hsum : p ∣ (2*r+1)^2+d := by rw [he]; exact dvd_mul_of_dvd_right hdiv _
    have hb : p ∣ 2*r+1 := hp.dvd_of_dvd_pow ((Nat.dvd_add_iff_left hpd).mpr hsum)
    obtain ⟨q,hq⟩ := hb
    have hq0 : 1 ≤ q := by
      by_contra! h
      have : q = 0 := by omega
      simp [this] at hq
    have hq1 : q ≤ 1 := by
      by_contra! h
      have hk := Nat.mul_le_mul_left p (show 2 ≤ q by omega)
      omega
    have hqeq : q = 1 := by omega
    rw [hqeq,mul_one] at hq
    omega
  · intro hr
    have hb : 2*r+1 = p := by omega
    have hsum : p ∣ 4*polynomial d r := by
      rw [← he, hb]
      exact dvd_add (dvd_pow_self p (by decide : 2 ≠ 0)) hpd
    have hn4 : ¬p ∣ 4 := by
      intro h
      have hp4 := Nat.le_of_dvd (by decide : 0 < 4) h
      have hp2 := hp.two_le
      have hp3 : p = 3 := by omega
      exact (by decide : ¬(3 : ℕ) ∣ 4) (hp3 ▸ h)
    exact ⟨by omega,(hp.dvd_mul.mp hsum).resolve_left hn4⟩

#print axioms roots_card_eq
#print axioms ramified_residues

theorem no_root_at_two {d : ℕ} (hd : d % 8 = 3) (r : ℕ) :
    ¬ 2 ∣ polynomial d r := by
  have hconstant : ((d+1)/4) % 2 = 1 := by omega
  have hpol : polynomial d r % 2 = 1 := by
    unfold polynomial
    rw [Nat.add_mod (r^2+r), hconstant, Nat.add_mod (r^2), Nat.pow_mod]
    have hparity : r % 2 = 0 ∨ r % 2 = 1 := by omega
    rcases hparity with h | h <;> norm_num [h]
  exact fun h => by have hz := Nat.mod_eq_zero_of_dvd h; omega

theorem no_root_at_ramified_square {d p : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3)
    (hp : p.Prime) (hpd : p ∣ d) (r : ℕ) : ¬ p^2 ∣ polynomial d r := by
  intro hdiv
  have hd4 : 4*((d+1)/4) = d+1 := by omega
  have he : (2*r+1)^2+d = 4*polynomial d r := by
    unfold polynomial
    nlinarith only [hd4]
  have hsq : p^2 ∣ (2*r+1)^2+d := by
    rw [he]
    exact dvd_mul_of_dvd_right hdiv _
  have hlin : p ∣ (2*r+1)^2 := by
    have hsum := (dvd_pow_self p (by decide : 2 ≠ 0)).trans hsq
    exact (Nat.dvd_add_iff_left hpd).mpr hsum
  have hr : p ∣ 2*r+1 := hp.dvd_of_dvd_pow hlin
  have hp2 : p^2 ∣ (2*r+1)^2 := pow_dvd_pow_of_dvd hr 2
  have hD : p^2 ∣ d := (Nat.dvd_add_iff_right hp2).mpr hsq
  exact hp.ne_one (Nat.isUnit_iff.mp (hsf p (by simpa only [pow_two] using hD)))

/-- The cutoff density uses only the root/divisor correspondence and the hyperbola tail. -/
theorem cutoff_density_from_roster {d : ℕ} {A ell : ℝ} (hsf : Squarefree d)
    (hd : d % 8 = 3) (hlarge : 100000000 ≤ d)
    (hroster : ((roots d (d^4)).card : ℝ) = A)
    (herror : (d : ℝ)^4 * ell ≤ A + 2 * (d : ℝ)^2 * Real.sqrt d + (d : ℝ)/2) :
      ell * Real.sqrt d ≤ (18/5) * (A343099.Consolidated.Cutoff.h d : ℝ) := by
  have hdpos : (0 : ℝ) < d := by exact_mod_cast (show 0 < d by omega)
  have hcount := roster_bound hsf hd (X := d^4) (pow_pos (show 0 < d by omega) _)
  rw [hroster, Nat.cast_pow, show (d : ℝ)^4 = ((d : ℝ)^2)^2 by ring,
    Real.sqrt_sq (sq_nonneg _), ← pow_mul] at hcount
  exact A343099FiniteDensity.finite_density_bound (d : ℝ) (A343099.Consolidated.Cutoff.h d)
    A ell (Real.sqrt d) (by exact_mod_cast hlarge) (by exact_mod_cast count_pos hsf hd)
    (Real.sqrt_pos.2 hdpos) (Real.sq_sqrt hdpos.le) hcount herror

#print axioms no_root_at_two
#print axioms no_root_at_ramified_square
#print axioms cutoff_density_from_roster
#print axioms principal_mem
#print axioms reducedForms_eq
#print axioms roster_bound

end A343099.RootDensity
