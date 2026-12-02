import EulerList

/-!
# The arithmetic of Hertel–Richter's convex pentagon tilings

Lemma 1 of Hertel and Richter (2014), DOI 10.1007/s00454-014-9576-7,
identifies the geometric tile counts with `Cut`.
-/

namespace PentagonTiling

open Idoneal

/-- Cut two positive triangular corners from an equilateral triangle of side p. -/
def Cut (n : ℕ) : Prop :=
  ∃ p q r : ℕ, 0 < q ∧ 0 < r ∧ q + r < p ∧ p^2 = n + q^2 + r^2

/-- The six tilable idoneal numbers, OEIS A229462. -/
def tilableIdoneals : Finset ℕ := {7, 15, 28, 60, 112, 240}

def exceptions : Finset ℕ := knownIdonealNumbers \ tilableIdoneals

private theorem cut_of_pair {x y z : ℕ} (hx : 0 < x) (hz : 0 < z) (h : x < y)
    (parity : x % 2 = y % 2) : Cut (x*y + y*z + x*z) := by
  let d := (y-x)/2
  have he : y = x + 2*d := by dsimp [d]; omega
  refine ⟨x+d+z, d, z, by omega, hz, by omega, ?_⟩
  rw [he]
  ring

theorem cut_of_triple {n : ℕ} (h : HasTriple n) : Cut n := by
  obtain ⟨a,b,c,ha,hab,hbc,rfl⟩ := h
  by_cases h₁ : a % 2 = b % 2
  · exact cut_of_pair ha (by omega) hab h₁
  by_cases h₂ : a % 2 = c % 2
  · convert cut_of_pair (x:=a) (y:=c) (z:=b) ha (by omega) (by omega) h₂ using 1
    ring
  · have h₃ : b % 2 = c % 2 := by omega
    convert cut_of_pair (x:=b) (y:=c) (z:=a) (by omega) ha hbc h₃ using 1
    ring

private def Factors (n : ℕ) : Prop :=
  ∃ t u v : ℕ, 0 < t ∧ t < u ∧ u ≤ v ∧ n+t^2 = 2*u*v

private theorem factors_of_ordered {p q r n : ℕ} (hq : 0 < q)
    (hqr : q ≤ r) (h : q+r < p) (eqn : p^2 = n+q^2+r^2) : Factors n := by
  let t := p-(q+r)
  have he : p = t+q+r := by dsimp [t]; omega
  refine ⟨t,t+q,t+r,by dsimp [t]; omega,by omega,by omega,?_⟩
  rw [he] at eqn
  nlinarith [eqn]

private theorem cut_iff_factors (n : ℕ) : Cut n ↔ Factors n := by
  constructor
  · rintro ⟨p,q,r,hq,hr,h,e⟩
    rcases le_total q r with hqr | hrq
    · exact factors_of_ordered hq hqr h e
    · exact factors_of_ordered hr hrq (by omega : r+q<p) (by linarith)
  · rintro ⟨t,u,v,ht,hu,hv,e⟩
    obtain ⟨q,hqu⟩ := Nat.exists_eq_add_of_le hu.le
    obtain ⟨r,hrv⟩ := Nat.exists_eq_add_of_le (hu.le.trans hv)
    subst u
    subst v
    refine ⟨t+q+r,q,r,by omega,by omega,by omega,?_⟩
    nlinarith [e]

private def smallFactors (n : ℕ) : Prop :=
  ∃ u : Fin 43, ∃ t : Fin 43, 0 < t.val ∧ t.val < u.val ∧
    2*u.val*u.val ≤ n+t.val^2 ∧ 2*u.val ∣ n+t.val^2

private instance (n : ℕ) : Decidable (smallFactors n) := by unfold smallFactors; infer_instance

private theorem factors_iff_small {n : ℕ} (hn : n ≤ 1848) : Factors n ↔ smallFactors n := by
  constructor
  · rintro ⟨t,u,v,ht,hu,hv,e⟩
    have huu : 2*u*u ≤ 2*u*v := Nat.mul_le_mul_left _ hv
    have t2 : t^2 < u^2 := Nat.pow_lt_pow_left hu (by decide)
    have bound : u < 43 := by
      by_contra! h
      have hu2 : 43^2 ≤ u^2 := Nat.pow_le_pow_left h 2
      nlinarith
    exact ⟨⟨u,bound⟩,⟨t,by omega⟩,ht,hu,e ▸ huu,⟨v,e⟩⟩
  · rintro ⟨u,t,ht,hu,hv,v,e⟩
    exact ⟨t,u,v,ht,hu,by rw [e] at hv; exact Nat.le_of_mul_le_mul_left hv (by omega),e⟩

private theorem known_check : ∀ n ∈ knownIdonealNumbers,
    smallFactors n ↔ n ∈ tilableIdoneals := by decide +kernel

theorem arithmetic_classification
    (complete : ∀ n : ℕ, IsIdoneal n → n ∈ knownIdonealNumbers) {n : ℕ} (hn : 0<n) :
    ¬ Cut n ↔ n ∈ exceptions := by
  have known (h : n ∈ knownIdonealNumbers) : Cut n ↔ n ∈ tilableIdoneals :=
    (cut_iff_factors n).trans ((factors_iff_small (EulerList.list_card_and_greatest.2.2 h)).trans
      (known_check n h))
  constructor
  · intro h
    have hk := complete n ⟨hn, fun t => h (cut_of_triple t)⟩
    exact Finset.mem_sdiff.mpr ⟨hk,fun ht => h ((known hk).mpr ht)⟩
  · intro h
    obtain ⟨hk, ht⟩ := Finset.mem_sdiff.mp h
    exact fun hc => ht ((known hk).mp hc)

theorem exception_count : exceptions.card = 59 := by decide +kernel

end PentagonTiling
