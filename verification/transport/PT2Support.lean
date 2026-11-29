import Mathlib.Algebra.Quaternion
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push
import Mathlib.Tactic.Linarith

/-!
# PT2.2, the box pigeonhole (A343099 prime transport)

`source/prime-transport/PROOF.md` PT2.2: with `m = floor(sqrt p)`, the integer box
`{0,...,m}^4` has `(m+1)^4 > p^2` points, hence two distinct points have the same
image under the eigenline map `T = L_alpha - r`, whose image has cardinality `p^2`.
Their difference `B` is nonzero, satisfies `T B = 0 mod p` and `N B <= 4 m^2 < 4p`.

This file formalises the two combinatorial/size ingredients:
* `exists_box_collision` : a box of `(m+1)^4` lattice points cannot inject into a
  set of `p^2` residues;
* `box_difference` : the difference quaternion is nonzero and has reduced norm at
  most `4 m^2`.

The remaining input is PT2.1 (`Fintype.card S = p^2` for the eigenline image).
-/

namespace A343099.PT2Support

open Quaternion

/-- Box pigeonhole: `(m+1)^4` points cannot map injectively into `p^2` residues. -/
theorem exists_box_collision {p m : ℕ} {S : Type*} [Fintype S]
    (hS : Fintype.card S = p ^ 2) (hm : p ^ 2 < (m + 1) ^ 4)
    (f : (Fin 4 → ZMod p) → S) :
    ∃ v w : Fin 4 → Fin (m + 1), v ≠ w ∧
      f (fun i => ((v i : ℕ) : ZMod p)) = f (fun i => ((w i : ℕ) : ZMod p)) := by
  classical
  have hcard : Fintype.card (Fin 4 → Fin (m + 1)) = (m + 1) ^ 4 := by
    rw [Fintype.card_fun]
    simp [Fintype.card_fin]
  have hlt : Fintype.card S < Fintype.card (Fin 4 → Fin (m + 1)) := by
    rw [hcard, hS]
    exact hm
  obtain ⟨v, w, hne, heq⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun v : Fin 4 → Fin (m + 1) => f (fun i => ((v i : ℕ) : ZMod p))) hlt
  exact ⟨v, w, hne, heq⟩

/-- The difference of two distinct box points, as an integral quaternion. -/
def boxDiff {m : ℕ} (v w : Fin 4 → Fin (m + 1)) : Quaternion ℤ :=
  ⟨(v 0 : ℤ) - (w 0 : ℤ), (v 1 : ℤ) - (w 1 : ℤ),
   (v 2 : ℤ) - (w 2 : ℤ), (v 3 : ℤ) - (w 3 : ℤ)⟩

theorem boxDiff_ne_zero {m : ℕ} {v w : Fin 4 → Fin (m + 1)} (hne : v ≠ w) :
    boxDiff v w ≠ 0 := by
  intro h
  apply hne
  funext i
  have h' : ∀ j, (v j : ℤ) - (w j : ℤ) = 0 := by
    intro j
    have := congrArg (fun q : Quaternion ℤ => ![q.re, q.imI, q.imJ, q.imK] j) h
    fin_cases j <;> simpa [boxDiff] using this
  have hi := h' i
  have : (v i : ℤ) = (w i : ℤ) := by omega
  exact Fin.ext (by omega)

theorem normSq_boxDiff_le {m : ℕ} (v w : Fin 4 → Fin (m + 1)) :
    Quaternion.normSq (boxDiff v w) ≤ 4 * (m : ℤ) ^ 2 := by
  have hb : ∀ j : Fin 4, ((v j : ℤ) - (w j : ℤ)) ^ 2 ≤ (m : ℤ) ^ 2 := by
    intro j
    have hv : (0 : ℤ) ≤ (v j : ℤ) := Int.natCast_nonneg _
    have hw : (0 : ℤ) ≤ (w j : ℤ) := Int.natCast_nonneg _
    have hv' : (v j : ℤ) < (m : ℤ) + 1 := by
      have := (v j).isLt
      omega
    have hw' : (w j : ℤ) < (m : ℤ) + 1 := by
      have := (w j).isLt
      omega
    nlinarith [hv, hw, hv', hw']
  rw [Quaternion.normSq_def', boxDiff]
  simp only
  nlinarith [hb 0, hb 1, hb 2, hb 3]

/-- PT2.2 size part, packaged: a nonzero integral quaternion of reduced norm at most
`4 m^2`, obtained from a box collision. -/
theorem exists_nonzero_normSq_le_of_collision {m : ℕ} {v w : Fin 4 → Fin (m + 1)}
    (hne : v ≠ w) :
    ∃ B : Quaternion ℤ, B ≠ 0 ∧ Quaternion.normSq B ≤ 4 * (m : ℤ) ^ 2 :=
  ⟨boxDiff v w, boxDiff_ne_zero hne, normSq_boxDiff_le v w⟩

#print axioms A343099.PT2Support.exists_box_collision
#print axioms A343099.PT2Support.boxDiff_ne_zero
#print axioms A343099.PT2Support.normSq_boxDiff_le
#print axioms A343099.PT2Support.exists_nonzero_normSq_le_of_collision

/-! ### PT2.2/PT4 interface: the integral `delta` of the eigenline congruence -/

/-- Componentwise reduction of an integral quaternion into `Quaternion (ZMod p)`. -/
def red (p : ℕ) (q : Quaternion ℤ) : Quaternion (ZMod p) :=
  ⟨(q.re : ZMod p), (q.imI : ZMod p), (q.imJ : ZMod p), (q.imK : ZMod p)⟩

/-- `red` is multiplicative. -/
theorem red_mul (p : ℕ) (a b : Quaternion ℤ) :
    red p (a * b) = red p a * red p b := by
  ext <;>
    simp [red, Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul] <;>
    push_cast <;> ring

/-- An integral quaternion whose reduction vanishes is `p` times an integral
quaternion. -/
theorem exists_int_of_red_eq_zero {p : ℕ} {q : Quaternion ℤ} (h : red p q = 0) :
    ∃ δ : Quaternion ℤ, q = (p : Quaternion ℤ) * δ := by
  have hr : (p : ℤ) ∣ q.re := by
    have h1 : ((q.re : ℤ) : ZMod p) = 0 := by
      have := congrArg (fun z : Quaternion (ZMod p) => z.re) h
      simpa [red] using this
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd q.re p).mp h1
  have hi : (p : ℤ) ∣ q.imI := by
    have h1 : ((q.imI : ℤ) : ZMod p) = 0 := by
      have := congrArg (fun z : Quaternion (ZMod p) => z.imI) h
      simpa [red] using this
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd q.imI p).mp h1
  have hj : (p : ℤ) ∣ q.imJ := by
    have h1 : ((q.imJ : ℤ) : ZMod p) = 0 := by
      have := congrArg (fun z : Quaternion (ZMod p) => z.imJ) h
      simpa [red] using this
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd q.imJ p).mp h1
  have hk : (p : ℤ) ∣ q.imK := by
    have h1 : ((q.imK : ℤ) : ZMod p) = 0 := by
      have := congrArg (fun z : Quaternion (ZMod p) => z.imK) h
      simpa [red] using this
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd q.imK p).mp h1
  obtain ⟨a, ha⟩ := hr
  obtain ⟨b, hb⟩ := hi
  obtain ⟨c, hc⟩ := hj
  obtain ⟨d, hd⟩ := hk
  refine ⟨⟨a, b, c, d⟩, ?_⟩
  ext <;> simp [ha, hb, hc, hd, Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul,
    Quaternion.imK_mul] <;> ring

/-- **PT2 to transport interface.**  If the eigenline congruence holds modulo `p`
for integral `alpha`, `B` and `r`, then it holds exactly as
`(alpha - r) * B = (p : Quaternion Int) * delta` for an integral `delta` -- the
hypothesis shape used by the transport layer (`alpha * beta - r * beta = p * delta`). -/
theorem exists_eigen_delta {p : ℕ} {α B : Quaternion ℤ} {r : ℤ}
    (h : red p ((α - (r : Quaternion ℤ)) * B) = 0) :
    ∃ δ : Quaternion ℤ, (α - (r : Quaternion ℤ)) * B = (p : Quaternion ℤ) * δ :=
  exists_int_of_red_eq_zero h

#print axioms A343099.PT2Support.red_mul
#print axioms A343099.PT2Support.exists_int_of_red_eq_zero
#print axioms A343099.PT2Support.exists_eigen_delta

end A343099.PT2Support
