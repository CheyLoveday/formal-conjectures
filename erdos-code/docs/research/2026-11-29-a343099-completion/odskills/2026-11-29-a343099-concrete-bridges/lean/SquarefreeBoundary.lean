import SplitForm
import RootDensity
import Mathlib.NumberTheory.Divisors
import Mathlib.Data.Finset.Powerset

namespace A343099.SquarefreeBoundary

open A343099FormReduction

/-- The finite roster counts each positive unordered factorization once. -/
def factorPairs (d : ℕ) : Finset (ℕ × ℕ) :=
  d.divisorsAntidiagonal.filter fun uv => uv.1 < uv.2

private def form (uv : ℕ × ℕ) : Form := boundary uv.1 uv.2

private theorem factor_mem {d : ℕ} {uv : ℕ × ℕ} (huv : uv ∈ factorPairs d) :
    0 < uv.1 ∧ uv.1 < uv.2 ∧ uv.1 * uv.2 = d := by
  obtain ⟨hm, hlt⟩ := Finset.mem_filter.mp huv
  exact ⟨Nat.pos_of_ne_zero (Nat.left_ne_zero_of_mem_divisorsAntidiagonal hm), hlt,
    (Nat.mem_divisorsAntidiagonal.mp hm).1⟩

private theorem factors_mod_four {u v d : ℕ} (hprod : u*v = d) (hd : d % 8 = 3) :
    (u % 4 = 1 ∧ v % 4 = 3) ∨ (u % 4 = 3 ∧ v % 4 = 1) := by
  have hp : ((u % 4) * (v % 4)) % 4 = 3 := by
    rw [← Nat.mul_mod, hprod]
    omega
  have checked : ∀ x y : Fin 4, (x.val * y.val) % 4 = 3 →
      (x.val = 1 ∧ y.val = 3) ∨ (x.val = 3 ∧ y.val = 1) := by decide +kernel
  exact checked ⟨u % 4, by omega⟩ ⟨v % 4, by omega⟩ hp

private theorem form_data {d : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3)
    {uv : ℕ × ℕ} (huv : uv ∈ factorPairs d) :
    let F := form uv
    F ∈ reducedForms d ∧ (F.1 = F.2.1 ∨ F.1 = F.2.2) ∧
      ((F.1 = F.2.1 ∧ (uv.1 : ℤ) = F.1 ∧ (uv.2 : ℤ) = 4*F.2.2-F.1) ∨
        (F.2.1 < F.1 ∧ (uv.1 : ℤ) = 2*F.1-F.2.1 ∧ (uv.2 : ℤ) = 2*F.1+F.2.1)) := by
  obtain ⟨hu, hlt, hprod⟩ := factor_mem huv
  have h := factors_mod_four hprod hd
  have hcast : (((uv.1 : ℤ) % 4 = 1) ∧ ((uv.2 : ℤ) % 4 = 3)) ∨
      (((uv.1 : ℤ) % 4 = 3) ∧ ((uv.2 : ℤ) % 4 = 1)) := by exact_mod_cast h
  exact boundary_properties hsf (by exact_mod_cast hu) (by exact_mod_cast hlt)
    (by exact_mod_cast hprod) (by omega) (by omega)

private theorem form_injOn {d : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3) :
    Set.InjOn form (factorPairs d : Set (ℕ × ℕ)) := by
  intro x hx y hy he
  have hx' := (form_data hsf hd hx).2.2
  have hy' := (form_data hsf hd hy).2.2
  rw [he] at hx'
  rcases hx' with ⟨hxA,hxU,hxV⟩ | ⟨hxB,hxU,hxV⟩ <;>
    rcases hy' with ⟨hyA,hyU,hyV⟩ | ⟨hyB,hyU,hyV⟩
  · exact Prod.ext (by exact_mod_cast hxU.trans hyU.symm) (by exact_mod_cast hxV.trans hyV.symm)
  · exact False.elim ((ne_of_lt hyB) hxA.symm)
  · exact False.elim ((ne_of_lt hxB) hyA.symm)
  · exact Prod.ext (by exact_mod_cast hxU.trans hyU.symm) (by exact_mod_cast hxV.trans hyV.symm)

theorem factorPairs_card_le {d : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3) :
    (factorPairs d).card ≤ A343099.Consolidated.Cutoff.h d := by
  have hsub : (factorPairs d).image form ⊆ reducedForms d := by
    intro a ha
    obtain ⟨uv, huv, rfl⟩ := Finset.mem_image.mp ha
    exact (form_data hsf hd huv).1
  have h := Finset.card_le_card hsub
  rwa [Finset.card_image_of_injOn (form_injOn hsf hd), A343099.RootDensity.reducedForms_eq] at h

/-- Any strict interior form is additional to every form from factor pairs. -/
theorem factorPairs_card_lt_of_interior {d : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3)
    {a b c : ℤ} (hf : (a,b,c) ∈ reducedForms d) (hab : b < a) (hac : a < c) :
    (factorPairs d).card < A343099.Consolidated.Cutoff.h d := by
  have hsub : (factorPairs d).image form ⊆ reducedForms d := by
    intro F hF
    obtain ⟨uv, huv, rfl⟩ := Finset.mem_image.mp hF
    exact (form_data hsf hd huv).1
  have hmiss : (a,b,c) ∉ (factorPairs d).image form := by
    intro h
    obtain ⟨uv, huv, he⟩ := Finset.mem_image.mp h
    have hboundary := (form_data hsf hd huv).2.1
    rw [he] at hboundary
    exact hboundary.elim (fun h => hab.ne h.symm) (fun h => hac.ne h)
  have h := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hsub, fun h => hmiss (h ▸ hf)⟩)
  rwa [Finset.card_image_of_injOn (form_injOn hsf hd), A343099.RootDensity.reducedForms_eq] at h

private theorem all_factorizations_card {d : ℕ} (hsf : Squarefree d) :
    d.divisorsAntidiagonal.card = 2^d.primeFactors.card := by
  let P := d.primeFactors
  let allocation (s : Finset ℕ) : ℕ × ℕ := (∏ p ∈ s, p, ∏ p ∈ P \ s, p)
  have hp (s : Finset ℕ) (hs : s ⊆ P) : (allocation s).1 * (allocation s).2 = d := by
    change (∏ p ∈ s, p) * (∏ p ∈ P \ s, p) = d
    rw [mul_comm, Finset.prod_sdiff hs, Nat.prod_primeFactors_of_squarefree hsf]
  have hf (s : Finset ℕ) (hs : s ⊆ P) : (allocation s).1.primeFactors = s :=
    Nat.primeFactors_prod (fun p hp' => Nat.prime_of_mem_primeFactors (hs hp'))
  have himage : P.powerset.image allocation = d.divisorsAntidiagonal := by
    ext uv
    constructor
    · intro huv
      obtain ⟨s,hs,rfl⟩ := Finset.mem_image.mp huv
      exact Nat.mem_divisorsAntidiagonal.mpr ⟨hp s (Finset.mem_powerset.mp hs), hsf.ne_zero⟩
    · intro huv
      have hu := Nat.fst_mem_divisors_of_mem_antidiagonal huv
      let s := uv.1.primeFactors
      have hs : s ⊆ P := Nat.primeFactors_mono (Nat.dvd_of_mem_divisors hu) hsf.ne_zero
      have h1 : (allocation s).1 = uv.1 :=
        Nat.prod_primeFactors_of_squarefree (hsf.squarefree_of_dvd (Nat.dvd_of_mem_divisors hu))
      have he := hp s hs
      rw [h1, ← (Nat.mem_divisorsAntidiagonal.mp huv).1] at he
      have h2 := Nat.eq_of_mul_eq_mul_left
        (Nat.pos_of_ne_zero (Nat.left_ne_zero_of_mem_divisorsAntidiagonal huv)) he
      exact Finset.mem_image.mpr ⟨s, Finset.mem_powerset.mpr hs, Prod.ext h1 h2⟩
  rw [← himage, Finset.card_image_of_injOn, Finset.card_powerset]
  intro s hs t ht he
  have hc := congrArg (fun (uv : ℕ × ℕ) => uv.1.primeFactors) he
  exact (hf s (Finset.mem_powerset.mp hs)).symm.trans
    (hc.trans (hf t (Finset.mem_powerset.mp ht)))

theorem factorPairs_card {d : ℕ} (hsf : Squarefree d) (hd : 1 < d) :
    (factorPairs d).card = 2^(d.primeFactors.card-1) := by
  have hne {uv : ℕ × ℕ} (huv : uv ∈ d.divisorsAntidiagonal) : uv.1 ≠ uv.2 := by
    intro he
    have h := (Nat.mem_divisorsAntidiagonal.mp huv).1
    rw [← he] at h
    have hunit := Nat.isUnit_iff.mp (hsf uv.1 ⟨1, by rw [mul_one, h]⟩)
    rw [hunit, one_mul] at h
    omega
  let R := d.divisorsAntidiagonal.filter (fun uv => ¬ uv.1 < uv.2)
  have hR : (factorPairs d).card = R.card := by
    apply Finset.card_bij (fun uv _ => uv.swap)
    · intro uv huv
      obtain ⟨hm,hlt⟩ := Finset.mem_filter.mp huv
      exact Finset.mem_filter.mpr ⟨Nat.swap_mem_divisorsAntidiagonal.mpr hm, not_lt_of_ge hlt.le⟩
    · intro uv _ xy _ he
      exact Prod.swap_injective he
    · intro uv huv
      obtain ⟨hm,hlt⟩ := Finset.mem_filter.mp huv
      have hh : uv.2 < uv.1 := lt_of_le_of_ne (le_of_not_gt hlt) (hne hm).symm
      exact ⟨uv.swap, Finset.mem_filter.mpr ⟨Nat.swap_mem_divisorsAntidiagonal.mpr hm, hh⟩, by simp⟩
  have hsplit : (factorPairs d).card + R.card = d.divisorsAntidiagonal.card :=
    Finset.card_filter_add_card_filter_not _
  have hk : 0 < d.primeFactors.card := by
    apply Finset.card_pos.mpr
    obtain ⟨p,hp,hpd⟩ := Nat.exists_prime_and_dvd hd.ne'
    exact ⟨p, Nat.mem_primeFactors.mpr ⟨hp,hpd,hsf.ne_zero⟩⟩
  rw [← hR, all_factorizations_card hsf,
    show d.primeFactors.card = (d.primeFactors.card-1)+1 by omega, pow_succ] at hsplit
  omega

theorem upper_count_forces_no_interior {d : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3)
    (hupper : A343099.Consolidated.Cutoff.h d ≤ 2^(d.primeFactors.card-1))
    {a b c : ℤ} (hf : (a,b,c) ∈ reducedForms d) (hab : b < a) (hac : a < c) : False := by
  have h := factorPairs_card_lt_of_interior hsf hd hf hab hac
  rw [factorPairs_card hsf (by omega)] at h
  omega

/-- The exact small-split obstruction follows once the upper form count is supplied. -/
theorem noSmallSplit_from_upper {d : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3)
    (hupper : A343099.Consolidated.Cutoff.h d ≤ 2^(d.primeFactors.card-1)) :
    A343099.NoSmallSplit d := by
  intro q hq hqodd hsize hsplit
  obtain ⟨r,hrUnit,hrDiv⟩ := hsplit
  have hm : Nat.ModEq q (r % q) r := by simp [Nat.ModEq]
  have hr0 : 0 < r % q := by
    by_contra! h
    exact hrUnit (Nat.dvd_of_mod_eq_zero (Nat.eq_zero_of_le_zero h))
  have hm' := (hm.pow 2).add_right d
  change ((r % q)^2 + d) % q = (r^2+d) % q at hm'
  have hroot : ((r % q)^2 + d) % q = 0 := hm'.trans (Nat.mod_eq_zero_of_dvd hrDiv)
  obtain ⟨b,c,hb,hbq,_,_,hform,_⟩ :=
    A343099.H1SplitForm.strict_form_of_split_root d q (r % q) hd hq hqodd hsize
      hr0 (Nat.mod_lt _ hq.pos) hroot
  have hZ : (b : ℤ)^2 + (d : ℤ) = 4*(q : ℤ)*(c : ℤ) := by exact_mod_cast hform
  have hD : D (q : ℤ) (b : ℤ) (c : ℤ) = (d : ℤ) := by unfold D; linarith
  have hqZ : (0 : ℤ) < q := by exact_mod_cast hq.pos
  have hbZ : (0 : ℤ) < b := by exact_mod_cast hb
  have hbqZ : (b : ℤ) < q := by exact_mod_cast hbq
  have hsizeZ : 4*(q : ℤ)^2 < (d : ℤ) := by exact_mod_cast hsize
  obtain ⟨hmem,hbq',hqc'⟩ :=
    interior_form hsf hqZ (by omega) hbqZ hD hsizeZ
  exact upper_count_forces_no_interior hsf hd hupper hmem hbq' hqc'

#print axioms noSmallSplit_from_upper
#print axioms all_factorizations_card
#print axioms factorPairs_card
#print axioms upper_count_forces_no_interior
#print axioms factorPairs_card_le
#print axioms factorPairs_card_lt_of_interior

end A343099.SquarefreeBoundary
