import Mathlib

/-!
# Exact field recovery and six-point interpolation in `strict.md`

The polynomial statements below use the same five-line polynomial as Section 5
of the pinned source. No analytic or entropy premise is hidden in this file.
Toolchain: Lean 4.35.0 (different from the repository pin 4.33.1).
-/

namespace DavisInterpolation

open Polynomial

variable {K : Type*} [Field K]

/-- Projection of the line `(a,d)` at the parameter `t`. -/
def proj (t : K) (g : K × K) : K := g.1 + t * g.2

/-- Two distinct projections determine a line. This is the recovery principle
used repeatedly in the chain and is also why a direction is at most one line. -/
lemma line_ext_of_proj_eq {s v : K} (hsv : s ≠ v) {g g' : K × K}
    (hs : proj s g = proj s g') (hv : proj v g = proj v g') : g = g' := by
  have hd : g.2 = g'.2 := by
    have hmul : (s - v) * (g.2 - g'.2) = 0 := by
      dsimp [proj] at hs hv
      linear_combination hs - hv
    have hne : s - v ≠ 0 := sub_ne_zero.mpr hsv
    have hz := mul_eq_zero.mp hmul
    rcases hz with hz | hz
    · exact (hne hz).elim
    · exact sub_eq_zero.mp hz
  apply Prod.ext
  · dsimp [proj] at hs
    rw [hd] at hs
    exact add_right_cancel hs
  · exact hd

/-- First-cut recovery: from `B`, `Z=proj s B+lamd(C)`, and the chain relation
at `v`, one recovers both coordinates of `C` when `lam≠0`. -/
lemma first_cut_recover_C {lam s v z : K} (hlam : lam ≠ 0) {B C : K × K}
    (hchain : proj v B = proj v C) (hz : z = proj s B + lam * C.2) :
    C.2 = (z - proj s B) / lam ∧ C.1 = proj v B - v * C.2 := by
  constructor
  · dsimp [proj] at hz ⊢
    field_simp
    linear_combination -hz
  · dsimp [proj] at hchain ⊢
    linear_combination -hchain

/-- The coordinate identity displayed in the first cut (`strict.md:74--77`).
The chain relation at `v` is essential and is stated explicitly. -/
lemma first_cut_coordinate_identity {lam s v t : K}
    (hts : t - s ≠ 0) (htv : t - v ≠ 0) {B C : K × K}
    (hchain : proj v B = proj v C) :
    proj s B + lam * C.2 =
      (s - v) / (t - v) * proj t B + (t - s) / (t - v) *
        proj (v + lam * (t - v) / (t - s)) C := by
  have hrel : C.1 = B.1 + v * B.2 - v * C.2 := by
    dsimp [proj] at hchain
    linear_combination -hchain
  dsimp [proj]
  rw [hrel]
  field_simp
  ring

/-- The new first-cut parameter is not `v`, provided `lam≠0` and `t≠v`. -/
lemma shifted_parameter_ne {lam s v t : K} (hlam : lam ≠ 0)
    (hts : t - s ≠ 0) (htv : t - v ≠ 0) :
    v + lam * (t - v) / (t - s) ≠ v := by
  intro h
  have hz : lam * (t - v) / (t - s) = 0 :=
    add_left_cancel (a := v) (h.trans (add_zero v).symm)
  have hnum : lam * (t - v) = 0 := by
    exact (div_eq_zero_iff).mp hz |>.resolve_right hts
  exact (mul_ne_zero hlam htv) hnum

/-- Full second-cut recovery on a graph. From `A` and `Y`, nonzero `c`
recovers the direction of `C`; direction uniqueness recovers `C`, and the two
chain projections at `s≠v` then recover `B`. -/
lemma second_cut_recovery_on_graph {G : Set (K × K)}
    (hG : ∀ {x y : K × K}, x ∈ G → y ∈ G → x.2 = y.2 → x = y)
    {c s u v y : K} (hc : c ≠ 0) (hsv : s ≠ v) {A B C B' C' : K × K}
    (hC : C ∈ G) (hC' : C' ∈ G)
    (hchainS : proj s A = proj s B) (hchainS' : proj s A = proj s B')
    (hchainV : proj v B = proj v C) (hchainV' : proj v B' = proj v C')
    (hy : y = proj u A + c * C.2) (hy' : y = proj u A + c * C'.2) :
    B = B' ∧ C = C' := by
  have hz : c * C.2 = c * C'.2 := by
    dsimp [proj] at hy hy'
    linear_combination hy' - hy
  have hd : C.2 = C'.2 := mul_left_cancel₀ hc hz
  have hCC : C = C' := hG hC hC' hd
  subst C'
  have hs : proj s B = proj s B' := hchainS.symm.trans hchainS'
  have hv : proj v B = proj v B' := hchainV.trans hchainV'.symm
  have hBB : B = B' := line_ext_of_proj_eq hsv hs hv
  exact ⟨hBB, rfl⟩

/-- Second-cut coordinate identity (`strict.md:105--108`), with the chain
relation at `s` made explicit. -/
lemma second_cut_coordinate_identity {c s u r : K}
    (hrs : r - s ≠ 0) (hru : r - u ≠ 0) {A B C : K × K}
    (hchain : proj s A = proj s B) :
    proj u A + c * C.2 =
      (u - s) / (r - s) * proj r A + (r - u) / (r - s) *
        (proj s B + c * (r - s) / (r - u) * C.2) := by
  have hrel : B.1 + s * B.2 = A.1 + s * A.2 := by
    dsimp [proj] at hchain
    linear_combination -hchain
  have hB : B.1 = A.1 + s * A.2 - s * B.2 := by
    linear_combination hrel
  dsimp [proj]
  rw [hB]
  field_simp
  ring

/-- The contribution of line `g` at index `j` to Davis's polynomial. -/
noncomputable def linePoly (g : K × K) (j : ℕ) : K[X] :=
  C g.1 * X ^ j + C g.2 * X ^ (j + 1)

/-- Five independent lines, exactly as in `strict.md:286--290`. -/
noncomputable def graphPoly (g : Fin 5 → K × K) : K[X] :=
  ∑ j, linePoly (g j) j

lemma coeff_linePoly (g : K × K) (j n : ℕ) :
    (linePoly g j).coeff n =
      (if n = j then g.1 else 0) + (if n = j + 1 then g.2 else 0) := by
  simp [linePoly]

lemma eval_linePoly (g : K × K) (j : ℕ) (t : K) :
    (linePoly g j).eval t = t ^ j * (g.1 + t * g.2) := by
  simp [linePoly, pow_succ]
  ring

lemma eval_graphPoly (g : Fin 5 → K × K) (t : K) :
    (graphPoly g).eval t = ∑ j : Fin 5, t ^ (j : ℕ) * ((g j).1 + t * (g j).2) := by
  classical
  unfold graphPoly
  rw [eval_finsetSum]
  apply Finset.sum_congr rfl
  intro j hj
  exact eval_linePoly (g j) j t

lemma natDegree_linePoly_le (g : K × K) (j : ℕ) :
    (linePoly g j).natDegree ≤ j + 1 := by
  rw [natDegree_le_iff_coeff_eq_zero]
  intro n hn
  rw [coeff_linePoly]
  have hnj : n ≠ j := by omega
  have hnj1 : n ≠ j + 1 := by omega
  simp [hnj, hnj1]

lemma natDegree_graphPoly_le (g : Fin 5 → K × K) :
    (graphPoly g).natDegree ≤ 5 := by
  classical
  rw [natDegree_le_iff_coeff_eq_zero]
  intro n hn
  simp only [graphPoly, finsetSum_coeff, coeff_linePoly]
  apply Finset.sum_eq_zero
  intro j hj
  have hj5 : (j : ℕ) + 1 ≤ 5 := by omega
  have hnj : n ≠ (j : ℕ) := by omega
  have hnj1 : n ≠ (j : ℕ) + 1 := by omega
  simp [hnj, hnj1]

/-- Six distinct evaluations determine the degree-at-most-five polynomial.
This is the precise interpolation theorem, not a Vandermonde determinant test. -/
lemma graphPoly_eq_of_six_eval {g g' : Fin 5 → K × K} {t : Fin 6 → K}
    (ht : Function.Injective t)
    (heval : ∀ i, (graphPoly g).eval (t i) = (graphPoly g').eval (t i)) :
    graphPoly g = graphPoly g' := by
  apply eq_of_natDegree_lt_card_of_eval_eq _ _ ht heval
  have hg := natDegree_graphPoly_le g
  have hg' := natDegree_graphPoly_le g'
  simp only [Fintype.card_fin]
  omega

/-- Direction uniqueness upgrades polynomial equality to equality of all five
lines. The proof is exactly the leading-coefficient/cancellation loop printed at
`strict.md:292`: recover `g₄`, subtract it, and continue downwards. -/
lemma graphPoly_injective_of_unique_directions {G : Set (K × K)}
    (hG : ∀ {x y : K × K}, x ∈ G → y ∈ G → x.2 = y.2 → x = y)
    {g g' : Fin 5 → K × K} (hg : ∀ j, g j ∈ G) (hg' : ∀ j, g' j ∈ G)
    (hp : graphPoly g = graphPoly g') : g = g' := by
  have hc5 := congrArg (fun p : K[X] => p.coeff 5) hp
  have hd4 : (g 4).2 = (g' 4).2 := by
    simpa [graphPoly, Fin.sum_univ_five, coeff_linePoly] using hc5
  have hg4 : g 4 = g' 4 := hG (hg 4) (hg' 4) hd4
  have hp' : graphPoly g = graphPoly g' := hp
  simp only [graphPoly, Fin.sum_univ_five] at hp'
  rw [hg4] at hp'
  have hp3 := add_right_cancel hp'

  have hc4 := congrArg (fun p : K[X] => p.coeff 4) hp3
  have hd3 : (g 3).2 = (g' 3).2 := by
    simpa [coeff_linePoly] using hc4
  have hg3 : g 3 = g' 3 := hG (hg 3) (hg' 3) hd3
  rw [hg3] at hp3
  have hp2 := add_right_cancel hp3

  have hc3 := congrArg (fun p : K[X] => p.coeff 3) hp2
  have hd2 : (g 2).2 = (g' 2).2 := by
    simpa [coeff_linePoly] using hc3
  have hg2 : g 2 = g' 2 := hG (hg 2) (hg' 2) hd2
  rw [hg2] at hp2
  have hp1 := add_right_cancel hp2

  have hc2 := congrArg (fun p : K[X] => p.coeff 2) hp1
  have hd1 : (g 1).2 = (g' 1).2 := by
    simpa [coeff_linePoly] using hc2
  have hg1 : g 1 = g' 1 := hG (hg 1) (hg' 1) hd1
  rw [hg1] at hp1
  have hp0 := add_right_cancel hp1

  have hc1 := congrArg (fun p : K[X] => p.coeff 1) hp0
  have hd0 : (g 0).2 = (g' 0).2 := by
    simpa [coeff_linePoly] using hc1
  have hg0 : g 0 = g' 0 := hG (hg 0) (hg' 0) hd0

  funext j
  fin_cases j
  · exact hg0
  · exact hg1
  · exact hg2
  · exact hg3
  · exact hg4

/-- The six-evaluation map is injective on five-tuples from any graph with
unique directions. -/
theorem evaluation_injective_on_graph {G : Set (K × K)}
    (hG : ∀ {x y : K × K}, x ∈ G → y ∈ G → x.2 = y.2 → x = y)
    {g g' : Fin 5 → K × K} (hg : ∀ j, g j ∈ G) (hg' : ∀ j, g' j ∈ G)
    {t : Fin 6 → K} (ht : Function.Injective t)
    (heval : ∀ i, (graphPoly g).eval (t i) = (graphPoly g').eval (t i)) :
    g = g' :=
  graphPoly_injective_of_unique_directions hG hg hg'
    (graphPoly_eq_of_six_eval ht heval)

/-- Exact finite counting form of interpolation. Taking `S i` to be the six
sumsets in (11) gives `|G|^5 ≤ ∏ᵢ |S i|`, before any logarithmic limit. -/
theorem card_graph_fifth_le_eval_product {G : Set (K × K)} [Fintype G]
    (hG : ∀ {x y : K × K}, x ∈ G → y ∈ G → x.2 = y.2 → x = y)
    (t : Fin 6 → K) (ht : Function.Injective t)
    (S : Fin 6 → Set K) [∀ i, Fintype (S i)]
    (hmem : ∀ (g : Fin 5 → G) i,
      (graphPoly (fun j => (g j : K × K))).eval (t i) ∈ S i) :
    (Fintype.card G) ^ 5 ≤ ∏ i, Fintype.card (S i) := by
  classical
  let F : (Fin 5 → G) → ((i : Fin 6) → S i) := fun g i =>
    ⟨(graphPoly (fun j => (g j : K × K))).eval (t i), hmem g i⟩
  have hF : Function.Injective F := by
    intro g g' hgg'
    have heval : ∀ i,
        (graphPoly (fun j => (g j : K × K))).eval (t i) =
          (graphPoly (fun j => (g' j : K × K))).eval (t i) := by
      intro i
      exact congrArg Subtype.val (congrFun hgg' i)
    have hpairs := evaluation_injective_on_graph hG
      (g := fun j => (g j : K × K)) (g' := fun j => (g' j : K × K))
      (fun j => (g j).property) (fun j => (g' j).property) ht heval
    funext j
    apply Subtype.ext
    exact congrFun hpairs j
  have hc := Fintype.card_le_of_injective F hF
  simpa only [Fintype.card_fun, Fintype.card_fin, Fintype.card_pi] using hc

end DavisInterpolation

#print axioms DavisInterpolation.first_cut_coordinate_identity
#print axioms DavisInterpolation.second_cut_coordinate_identity
#print axioms DavisInterpolation.second_cut_recovery_on_graph
#print axioms DavisInterpolation.graphPoly_eq_of_six_eval
#print axioms DavisInterpolation.graphPoly_injective_of_unique_directions
#print axioms DavisInterpolation.evaluation_injective_on_graph
#print axioms DavisInterpolation.card_graph_fifth_le_eval_product
