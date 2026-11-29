import RootDensity
import JacobiCharacter
import FiniteConvolution
import PrimePowerRoots
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Factorization.Induction
import Mathlib.Data.Finset.NatDivisors
import Mathlib.Tactic

namespace A343099.Recover
open scoped BigOperators

/-- The polynomial whose roots modulo `m` count the root data.  This is literally the
(private) `polynomial` of `A343099.RootDensity`. -/
def poly (d r : ℕ) : ℕ := r^2 + r + (d+1)/4

lemma residues_eq (d m : ℕ) :
    A343099.RootDensity.residues d m = (Finset.range m).filter (fun r => m ∣ poly d r) := rfl

/-- Number of roots of `poly d` modulo `m`, as in `RootDensity.residues`. -/
def rho (d m : ℕ) : ℕ := (A343099.RootDensity.residues d m).card

/-! ## small arithmetic facts from `d % 8 = 3` -/

lemma four_mul_c {d : ℕ} (hd : d % 8 = 3) : 4 * ((d + 1) / 4) = d + 1 := by omega

lemma c_odd {d : ℕ} (hd : d % 8 = 3) : (d + 1) / 4 % 2 = 1 := by omega

lemma d_odd {d : ℕ} (hd : d % 8 = 3) : d % 2 = 1 := by omega

lemma half_odd {d : ℕ} (hd : d % 8 = 3) : (d / 2) % 2 = 1 := by omega

lemma poly_odd {d : ℕ} (hd : d % 8 = 3) (r : ℕ) : poly d r % 2 = 1 := by
  obtain ⟨k', hk'⟩ : ∃ k', (d+1)/4 = 2*k' + 1 := ⟨((d+1)/4 - 1)/2, by omega⟩
  obtain ⟨t, ht⟩ : ∃ t, r * (r + 1) = t + t := Nat.even_mul_succ_self r
  have h2 : r * r + r = t + t := by rw [← ht]; ring
  unfold poly
  rw [pow_two, hk']
  omega

/-! ## the ZMod model of the root set -/

/-- The root set of `poly d` modulo `m`, viewed in the ring `ZMod m`. -/
noncomputable def rootSet (d m : ℕ) : Finset (ZMod m) :=
  (A343099.RootDensity.residues d m).image (fun r : ℕ => (r : ZMod m))

private lemma poly_cast (d r m : ℕ) :
    ((poly d r : ℕ) : ZMod m) = (r : ZMod m)^2 + (r : ZMod m) + (((d+1)/4 : ℕ) : ZMod m) := by
  simp only [poly]
  push_cast
  ring

lemma mem_rootSet_iff {d m : ℕ} [NeZero m] {x : ZMod m} :
    x ∈ rootSet d m ↔ x^2 + x + (((d+1)/4 : ℕ) : ZMod m) = 0 := by
  constructor
  · intro hx
    obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp hx
    rw [residues_eq, Finset.mem_filter] at hr
    rw [← poly_cast d r m, ZMod.natCast_eq_zero_iff]
    exact hr.2
  · intro hx
    refine Finset.mem_image.mpr ⟨x.val, ?_, by simp⟩
    rw [residues_eq, Finset.mem_filter, Finset.mem_range]
    exact ⟨ZMod.val_lt x, by rw [← ZMod.natCast_eq_zero_iff, poly_cast,
      ZMod.natCast_zmod_val]; exact hx⟩

lemma rootSet_card (d m : ℕ) :
    (rootSet d m).card = (A343099.RootDensity.residues d m).card := by
  rcases eq_or_ne m 0 with rfl | hm
  · have h0 : rootSet d 0 = ∅ := by
      rw [rootSet, residues_eq]
      simp
    rw [h0, residues_eq]
    simp
  · haveI : NeZero m := ⟨hm⟩
    rw [rootSet]
    refine Finset.card_image_of_injOn ?_
    intro r hr s hs h
    have hrm : r < m := by
      have hh := hr
      simp only [residues_eq, Finset.mem_filter, Finset.mem_range, Finset.mem_coe] at hh
      exact hh.1
    have hsm : s < m := by
      have hh := hs
      simp only [residues_eq, Finset.mem_filter, Finset.mem_range, Finset.mem_coe] at hh
      exact hh.1
    have hv := congrArg ZMod.val h
    rwa [ZMod.val_natCast, ZMod.val_natCast, Nat.mod_eq_of_lt hrm,
      Nat.mod_eq_of_lt hsm] at hv

/-- Key transport lemma for ring isomorphisms. -/
private lemma isRoot_map_iff {R S : Type*} [Semiring R] [Semiring S] (φ : R ≃+* S)
    (x : R) (c : R) : x^2 + x + c = 0 ↔ (φ x)^2 + (φ x) + φ c = 0 := by
  constructor
  · intro h
    have hh : φ (x^2 + x + c) = φ 0 := by rw [h, map_zero]
    simpa [map_add, map_pow] using hh
  · intro h
    have hh := congrArg (⇑φ.symm) h
    simpa [map_add, map_pow] using hh

lemma rootSet_card_mul {d m n : ℕ} (hm : m ≠ 0) (hn : n ≠ 0) (h : m.Coprime n) :
    (rootSet d (m*n)).card = (rootSet d m).card * (rootSet d n).card := by
  classical
  haveI : NeZero m := ⟨hm⟩
  haveI : NeZero n := ⟨hn⟩
  haveI : NeZero (m*n) := ⟨Nat.mul_ne_zero hm hn⟩
  set e : ZMod (m*n) ≃+* ZMod m × ZMod n := ZMod.chineseRemainder h with he
  have hiff : ∀ x : ZMod (m*n), x ∈ rootSet d (m*n) ↔ e x ∈ rootSet d m ×ˢ rootSet d n := by
    intro x
    rw [mem_rootSet_iff, Finset.mem_product, mem_rootSet_iff, mem_rootSet_iff,
      isRoot_map_iff e x (((d+1)/4 : ℕ) : ZMod (m*n))]
    simp only [map_natCast]
    constructor
    · intro hpp
      exact ⟨by simpa using congrArg Prod.fst hpp, by simpa using congrArg Prod.snd hpp⟩
    · rintro ⟨h1, h2⟩
      ext <;> simpa using ‹_›
  rw [← Finset.card_product]
  refine Finset.card_bij (fun (x : ZMod (m*n)) (_ : x ∈ rootSet d (m*n)) => e x)
    (fun x hx => (hiff x).mp hx) ?_ ?_
  · intro x1 _ x2 _ hh
    have hh' := congrArg (⇑e.symm) hh
    simpa using hh'
  · intro y hy
    exact ⟨e.symm y, (hiff _).mpr (by simpa using hy), e.apply_symm_apply y⟩

lemma rho_mul {d m n : ℕ} (h : m.Coprime n) : rho d (m*n) = rho d m * rho d n := by
  rcases eq_or_ne m 0 with rfl | hm
  · have hn : n = 1 := by simpa using h
    subst hn
    simp [rho, residues_eq]
  rcases eq_or_ne n 0 with rfl | hn
  · have hm1 : m = 1 := by simpa using h
    subst hm1
    simp [rho, residues_eq]
  unfold rho
  rw [← rootSet_card, ← rootSet_card, ← rootSet_card, rootSet_card_mul hm hn h]

/-! ## the even prime powers -/

lemma rho_two_pow {d k : ℕ} (hd : d % 8 = 3) (hk : 0 < k) : rho d (2^k) = 0 := by
  unfold rho
  rw [residues_eq, Finset.card_eq_zero, ← Finset.not_nonempty_iff_eq_empty]
  rintro ⟨r, hr⟩
  rw [Finset.mem_filter] at hr
  have h2 : 2 ∣ poly d r := (dvd_pow_self 2 hk.ne').trans hr.2
  have h1 : poly d r % 2 = 1 := poly_odd hd r
  omega

end A343099.Recover
