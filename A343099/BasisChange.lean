/-
# A343099 / Direction (A): the basis-change law for the halved Gauss complementary form

For a primitive `v ∈ ℤ³` with `u · v = w · v = 0` and `u × w = v` (a
*normalized complementary pair*), the associated Gauss form is

  `F(u,w) = (|u|²/2, u·w, |w|²/2)`,

which for `|v|² = n ≡ 3 (mod 8)` is integral, primitive and of discriminant `-n`
(`A343099/GaussComplementBasis.lean`, `A343099/HalvedContent.lean`).

This file proves the algebraic facts that make `v ↦` *proper class of* `F(u,w)` a
well-defined function, pins down the sign/rotation bookkeeping exactly, and
records the concrete obstruction showing that this map is **not surjective** onto
the reduced primitive classes.

* **Basis-change law** (`halved_vadd_vsmul`): for an integral change of the pair
  `u' = αu + βw`, `w' = γu + δw`,

    `F(u',w') = A343099Red.act ⟨α, γ, β, δ⟩ F(u,w)`.

  The transposed order is forced by `A343099/Reduction.lean`, whose action is the
  pullback along the *column* map: `p = α, q = γ, r = β, s = δ`.

* **Determinant one** (`exists_det_one_change`): if `u × w = v = u' × w'` for the
  same primitive `v`, then by Cauchy–Binet
  (`GaussBasis.cross_vadd_vsmul`, already in `GaussComplementBasis.lean`) the
  change of basis has determinant exactly `1`; hence the two halved forms are
  *properly* equivalent (`exists_proper_act_of_cross_eq`), and `v` alone
  determines the proper class (`proper_class_well_defined`).  Two vectors
  spanning a finite-index sublattice (`u × w = k·v`, `|k| > 1`) are excluded by
  the same argument; scaling the pair by `k` gives `act ⟨k,0,0,k⟩` of
  determinant `k²` (`halved_vsmul`, `cross_vsmul_vsmul`).

* **Rotation and sign bookkeeping** (`halved_cyc`, `flip1_normalized`,
  `flip1_halved_act`, `neg_normalized`): the cyclic rotation
  `(x,y,z) ↦ (y,z,x)` has determinant `+1` in `O(3)` and carries a normalized
  pair of `v` to one of `cyc v` *with the same halved form*; a coordinate sign
  flip has determinant `-1` and carries a normalized pair of `v` to the
  **swapped** pair `(flip1 w, flip1 u)` of `flip1 v`, whose halved form is the
  mirror `(C, B, A) = act ⟨0,1,1,0⟩ F` — an **improper** equivalence
  (`det = -1`).  So `-v` corresponds to the mirror `(A,-B,C)`.  A `24`-element
  sign/rotation family therefore lands in one proper class only when the class is
  ambiguous, and in a mirror pair of classes otherwise.  This is the correct
  orientation bookkeeping; a naive `24 families ↔ classes` bijection does not
  follow from it.

* **Uniqueness of the reduced representative** (`existsUnique_reduced_of_normalized_pair`):
  for a *given* normalized pair, the set of reduced primitive forms of
  discriminant `-n` properly equivalent to `F(u,w)` is a singleton; and
  `same_reduced_of_cyc` shows that the rotated pair `(cyc u, cyc w)` of the same
  `24`-family reaches the *same* reduced form.

* **The map is not onto** (`not_surjective_at_51`, `no_pair_realizes_335`): the
  primitive representation `(1,1,7)` of `51` has halved form properly equivalent
  to `(1,1,13)`, while `(3,3,5)` is another reduced primitive form of
  discriminant `-51`, so it is not properly equivalent to it (both are reduced,
  and the reduced representative of a proper class is unique, theorem
  `A343099Red.eq_of_mem_reducedPrimFormTriples`).  Hence no normalized
  complementary pair of `(1,1,7)` realizes `(3,3,5)`.  The accompanying
  exhaustive scan `coverage_scan.py` (all primitive representations,
  `n ≡ 3 (mod 8)`, `n < 1200`) shows that 97 of the 143 values of `n` with more
  than one reduced class miss at least one class, so the "reverse embedding /
  coverage" statement for arbitrary reduced forms is **false**, not merely
  unproved.  (The 46 values that do hit every class are exactly the prime
  powers, e.g. `59, 83, 107, 131, 139, 179, 211, 227, 243 = 3^5, 251, …`; the
  complete failure is at composite `n` with at least two distinct prime
  factors, e.g. `n = 35, 51, 75, 91, 99, 155, 195, 315`.)

No `sorry`, no custom axiom, no `native_decide`.
-/

import A343099.HalvedReduced
import A343099.Uniqueness

namespace A343099.BasisChange

open A343099.GaussBasis (cross dot nrm vadd vsmul dot_comm)
open A343099Red (Mat)

/-! ## 1. Bilinearity of `dot` and expansions -/

lemma dot_vadd_right (v u w : ℤ × ℤ × ℤ) : dot v (vadd u w) = dot v u + dot v w := by
  simp only [dot, vadd]; ring

lemma dot_vsmul_right (α : ℤ) (u v : ℤ × ℤ × ℤ) : dot u (vsmul α v) = α * dot u v := by
  simp only [dot, vsmul]; ring

lemma nrm_vadd (x y : ℤ × ℤ × ℤ) :
    nrm (vadd x y) = nrm x + 2 * dot x y + nrm y := by
  simp only [nrm, dot, vadd]; ring

lemma nrm_vadd_vsmul (α β : ℤ) (u w : ℤ × ℤ × ℤ) :
    nrm (vadd (vsmul α u) (vsmul β w))
      = α ^ 2 * nrm u + 2 * α * β * dot u w + β ^ 2 * nrm w := by
  simp only [nrm, dot, vsmul, vadd]; ring

lemma dot_vadd_vsmul (α β γ δ : ℤ) (u w : ℤ × ℤ × ℤ) :
    dot (vadd (vsmul α u) (vsmul β w)) (vadd (vsmul γ u) (vsmul δ w))
      = α * γ * nrm u + (α * δ + β * γ) * dot u w + β * δ * nrm w := by
  simp only [nrm, dot, vsmul, vadd]; ring

/-! ## 2. The basis-change law -/

lemma two_mul_ediv_two (A : ℤ) : 2 * A / 2 = A := by omega

/-- Doubling: if `2 ∣ M` then `M = 2 * (M / 2)`. -/
lemma eq_two_mul_ediv_two {M : ℤ} (h : 2 ∣ M) : M = 2 * (M / 2) := by
  obtain ⟨A, hA⟩ := h
  have hA' : M / 2 = A := by rw [hA]; exact two_mul_ediv_two A
  omega

lemma halved_fst (u w : ℤ × ℤ × ℤ) (h2u : 2 ∣ nrm u) (h2w : 2 ∣ nrm w)
    (α β : ℤ) :
    nrm (vadd (vsmul α u) (vsmul β w)) / 2
      = (nrm u / 2) * α ^ 2 + dot u w * α * β + (nrm w / 2) * β ^ 2 := by
  set A : ℤ := nrm u / 2 with hAdef
  set C : ℤ := nrm w / 2 with hCdef
  have hu : nrm u = 2 * A := by rw [hAdef]; exact eq_two_mul_ediv_two h2u
  have hw : nrm w = 2 * C := by rw [hCdef]; exact eq_two_mul_ediv_two h2w
  have hkey : nrm (vadd (vsmul α u) (vsmul β w)) = 2 * (A * α ^ 2 + dot u w * α * β + C * β ^ 2) := by
    rw [nrm_vadd_vsmul, hu, hw]; ring
  rw [hkey, two_mul_ediv_two, hAdef, hCdef]

lemma halved_snd (u w : ℤ × ℤ × ℤ) (h2u : 2 ∣ nrm u) (h2w : 2 ∣ nrm w)
    (α β γ δ : ℤ) :
    dot (vadd (vsmul α u) (vsmul β w)) (vadd (vsmul γ u) (vsmul δ w))
      = 2 * (nrm u / 2) * α * γ + dot u w * (α * δ + β * γ)
        + 2 * (nrm w / 2) * β * δ := by
  set A : ℤ := nrm u / 2 with hAdef
  set C : ℤ := nrm w / 2 with hCdef
  have hu : nrm u = 2 * A := by rw [hAdef]; exact eq_two_mul_ediv_two h2u
  have hw : nrm w = 2 * C := by rw [hCdef]; exact eq_two_mul_ediv_two h2w
  rw [dot_vadd_vsmul, hu, hw, hAdef, hCdef]; ring

/-- **The basis-change law.**  Under an integral change of the complementary pair
`u' = αu + βw`, `w' = γu + δw`, the halved Gauss form is the pullback of the old
one along the *transposed* matrix `⟨α, γ, β, δ⟩` (the action of
`A343099/Reduction.lean` is a pullback along columns, so the matrix of the change
of basis enters transposed). -/
theorem halved_vadd_vsmul (u w : ℤ × ℤ × ℤ) (h2u : 2 ∣ nrm u) (h2w : 2 ∣ nrm w)
    (α β γ δ : ℤ) :
    (nrm (vadd (vsmul α u) (vsmul β w)) / 2,
      dot (vadd (vsmul α u) (vsmul β w)) (vadd (vsmul γ u) (vsmul δ w)),
      nrm (vadd (vsmul γ u) (vsmul δ w)) / 2)
      = A343099Red.act (⟨α, γ, β, δ⟩ : Mat) (nrm u / 2, dot u w, nrm w / 2) := by
  rw [halved_fst u w h2u h2w α β, halved_snd u w h2u h2w α β γ δ,
    halved_fst u w h2u h2w γ δ]
  simp only [A343099Red.act, Prod.mk.injEq]
  refine ⟨trivial, ?_, trivial⟩
  ring

end A343099.BasisChange
namespace A343099.BasisChange

open A343099.GaussBasis (cross dot nrm vadd vsmul dot_comm)
open A343099Red (Mat)

/-! ## 3. Determinant one from a preserved cross product -/

/-- **The change-of-basis matrix between two normalized complementary pairs of
the same primitive `v` has determinant one.**  Both pairs span the full
orthogonal lattice `v^⊥ ∩ ℤ³` (`GaussBasis.span_eq_orthogonal_of_cross`), and
Cauchy–Binet (`GaussBasis.cross_vadd_vsmul`) turns the hypothesis
`cross u' w' = cross u w = v` into `(αδ - βγ) · v = v`. -/
theorem exists_det_one_change (v : ℤ × ℤ × ℤ)
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    {u w u' w' : ℤ × ℤ × ℤ} (hcross : cross u w = v) (hcross' : cross u' w' = v) :
    ∃ α β γ δ : ℤ, α * δ - β * γ = 1 ∧
      u' = vadd (vsmul α u) (vsmul β w) ∧ w' = vadd (vsmul γ u) (vsmul δ w) := by
  have hspan := A343099.GaussBasis.span_eq_orthogonal_of_cross v hprim hcross
  have huv : dot u' v = 0 := by
    have h := A343099.GaussBasis.dot_cross_left u' w'
    rw [hcross'] at h
    rw [dot_comm] at h
    exact h
  have hwv : dot w' v = 0 := by
    have h := A343099.GaussBasis.dot_cross_right u' w'
    rw [hcross'] at h
    rw [dot_comm] at h
    exact h
  obtain ⟨α, β, hu'⟩ := (hspan u').mp huv
  obtain ⟨γ, δ, hw'⟩ := (hspan w').mp hwv
  refine ⟨α, β, γ, δ, ?_, hu', hw'⟩
  have hB : cross u' w' = vsmul (α * δ - β * γ) (cross u w) := by
    rw [hu', hw']
    exact A343099.GaussBasis.cross_vadd_vsmul u w α β γ δ
  rw [hcross', hcross] at hB
  have hv : v.1 ≠ 0 ∨ v.2.1 ≠ 0 ∨ v.2.2 ≠ 0 := by
    by_contra hcon
    simp only [not_or, not_not] at hcon
    obtain ⟨e1, e2, e3⟩ := hcon
    exact A343099.GaussBasis.ne_zero_of_primitive hprim (Prod.ext e1 (Prod.ext e2 e3))
  rcases hv with h | h | h
  · have h1 : v.1 = (α * δ - β * γ) * v.1 := by
      have := congrArg (fun t : ℤ × ℤ × ℤ => t.1) hB
      simpa [vsmul] using this
    exact mul_right_cancel₀ h (by rw [one_mul]; exact h1.symm)
  · have h2 : v.2.1 = (α * δ - β * γ) * v.2.1 := by
      have := congrArg (fun t : ℤ × ℤ × ℤ => t.2.1) hB
      simpa [vsmul] using this
    exact mul_right_cancel₀ h (by rw [one_mul]; exact h2.symm)
  · have h3 : v.2.2 = (α * δ - β * γ) * v.2.2 := by
      have := congrArg (fun t : ℤ × ℤ × ℤ => t.2.2) hB
      simpa [vsmul] using this
    exact mul_right_cancel₀ h (by rw [one_mul]; exact h3.symm)

/-- **Well-definedness of the halved form's proper class in `v`.**  Two normalized
complementary pairs of the same primitive `v` give halved forms that are related
by a *determinant one* (i.e. proper) integral change of variable. -/
theorem exists_proper_act_of_cross_eq (v : ℤ × ℤ × ℤ)
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    {u w u' w' : ℤ × ℤ × ℤ} (hcross : cross u w = v) (hcross' : cross u' w' = v)
    (h2u : 2 ∣ nrm u) (h2w : 2 ∣ nrm w) :
    ∃ M : Mat, M.det = 1 ∧
      (nrm u' / 2, dot u' w', nrm w' / 2)
        = A343099Red.act M (nrm u / 2, dot u w, nrm w / 2) := by
  obtain ⟨α, β, γ, δ, hdet, hu', hw'⟩ := exists_det_one_change v hprim hcross hcross'
  refine ⟨⟨α, γ, β, δ⟩, ?_, ?_⟩
  · simp only [A343099Red.Mat.det]; linarith
  · rw [hu', hw']
    exact halved_vadd_vsmul u w h2u h2w α β γ δ

/-- The same statement with the parity of the halved coefficients supplied by the
arithmetic hypothesis `n % 8 = 3`: this is the form in which it applies to the
A343099 data. -/
theorem proper_class_well_defined {n : ℕ} (hn8 : n % 8 = 3) {v : ℤ × ℤ × ℤ}
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1) (hv : nrm v = (n : ℤ))
    {u w u' w' : ℤ × ℤ × ℤ} (hcross : cross u w = v) (hcross' : cross u' w' = v) :
    ∃ M : Mat, M.det = 1 ∧
      (nrm u' / 2, dot u' w', nrm w' / 2)
        = A343099Red.act M (nrm u / 2, dot u w, nrm w / 2) := by
  have hu : dot u v = 0 := by
    have h := A343099.GaussBasis.dot_cross_left u w
    rw [hcross, dot_comm] at h
    exact h
  have hw : dot w v = 0 := by
    have h := A343099.GaussBasis.dot_cross_right u w
    rw [hcross, dot_comm] at h
    exact h
  exact exists_proper_act_of_cross_eq v hprim hcross hcross'
    (A343099.GaussBasis.even_nrm_of_orth hn8 hv hu)
    (A343099.GaussBasis.even_nrm_of_orth hn8 hv hw)

/-! ## 4. Signs and cyclic coordinate rotations

The group `C₃ × (Z/2)³` of order `24` that generates the families of
`A343099/GaussFamilies.lean` is generated by cyclic coordinate rotations
(determinant `+1` in `O(3)`) and coordinate sign flips (determinant `-1`).
The two behave differently on the halved form: a rotation preserves it exactly,
a sign flip sends it to the *mirror* `(C, B, A)`, i.e. an *improper*
equivalence. -/

/-- Cyclic permutation of the coordinates, `(x,y,z) ↦ (y,z,x)`. -/
def cyc (x : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ := (x.2.1, x.2.2, x.1)

/-- Sign flip of the first coordinate. -/
def flip1 (x : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ := (-x.1, x.2.1, x.2.2)

@[simp] lemma cyc_apply (x : ℤ × ℤ × ℤ) : cyc x = (x.2.1, x.2.2, x.1) := rfl
@[simp] lemma flip1_apply (x : ℤ × ℤ × ℤ) : flip1 x = (-x.1, x.2.1, x.2.2) := rfl

lemma dot_cyc (x y : ℤ × ℤ × ℤ) : dot (cyc x) (cyc y) = dot x y := by
  simp only [dot, cyc]; ring

lemma nrm_cyc (x : ℤ × ℤ × ℤ) : nrm (cyc x) = nrm x := by
  simp only [nrm, dot, cyc]; ring

lemma cross_cyc (x y : ℤ × ℤ × ℤ) : cross (cyc x) (cyc y) = cyc (cross x y) := by
  simp only [cross, cyc]

lemma dot_flip1 (x y : ℤ × ℤ × ℤ) : dot (flip1 x) (flip1 y) = dot x y := by
  simp only [dot, flip1]; ring

lemma nrm_flip1 (x : ℤ × ℤ × ℤ) : nrm (flip1 x) = nrm x := by
  simp only [nrm, dot, flip1]; ring

lemma cross_flip1 (x y : ℤ × ℤ × ℤ) :
    cross (flip1 x) (flip1 y) = vsmul (-1) (flip1 (cross x y)) := by
  simp only [cross, flip1, vsmul]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> ring

lemma cross_swap (x y : ℤ × ℤ × ℤ) : cross y x = vsmul (-1) (cross x y) := by
  simp only [cross, vsmul]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> ring

lemma vsmul_neg_one (x : ℤ × ℤ × ℤ) : vsmul (-1) (vsmul (-1) x) = x := by
  simp only [vsmul]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> ring

lemma cross_vsmul_left (α : ℤ) (x y : ℤ × ℤ × ℤ) :
    cross (vsmul α x) y = vsmul α (cross x y) := by
  simp only [cross, vsmul]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> ring

lemma cross_vsmul_right (α : ℤ) (x y : ℤ × ℤ × ℤ) :
    cross x (vsmul α y) = vsmul α (cross x y) := by
  simp only [cross, vsmul]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> ring

lemma nrm_vsmul_neg_one (x : ℤ × ℤ × ℤ) : nrm (vsmul (-1) x) = nrm x := by
  rw [A343099.GaussBasis.nrm_vsmul]; ring

/-- **Cyclic coordinate rotation preserves the halved form exactly.** -/
theorem halved_cyc (u w : ℤ × ℤ × ℤ) :
    (nrm (cyc u) / 2, dot (cyc u) (cyc w), nrm (cyc w) / 2)
      = (nrm u / 2, dot u w, nrm w / 2) := by
  rw [dot_cyc, nrm_cyc, nrm_cyc]

/-- Rotation of the representation: the rotated pair is a normalized complementary
pair of the rotated vector, with the *same* halved form. -/
theorem cyc_normalized {v u w : ℤ × ℤ × ℤ} (hcross : cross u w = v) :
    cross (cyc u) (cyc w) = cyc v ∧
      (nrm (cyc u) / 2, dot (cyc u) (cyc w), nrm (cyc w) / 2)
        = (nrm u / 2, dot u w, nrm w / 2) :=
  ⟨by rw [cross_cyc, hcross], halved_cyc u w⟩

/-- **A sign flip sends the pair to the swapped pair of the flipped vector**, and
the halved form becomes the mirror `(C, B, A)`. -/
theorem flip1_normalized {v u w : ℤ × ℤ × ℤ} (hcross : cross u w = v) :
    cross (flip1 w) (flip1 u) = flip1 v ∧
      (nrm (flip1 w) / 2, dot (flip1 w) (flip1 u), nrm (flip1 u) / 2)
        = (nrm w / 2, dot u w, nrm u / 2) := by
  constructor
  · rw [cross_swap, cross_flip1, vsmul_neg_one, hcross]
  · simp only [flip1, dot, nrm]
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> ring

/-- The mirror `(C, B, A)` as a form action: the transposition matrix. -/
theorem mirror_act (F : ℤ × ℤ × ℤ) :
    A343099Red.act (⟨0, 1, 1, 0⟩ : Mat) F = (F.2.2, F.2.1, F.1) := by
  simp only [A343099Red.act]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> ring

theorem transpose_det : (⟨0, 1, 1, 0⟩ : Mat).det = -1 := by
  simp only [A343099Red.Mat.det]; norm_num

/-- **The sign-flip bookkeeping, in form-action language.**  A sign flip of the
representation is an *improper* change of the halved form: the transposition
matrix `⟨0,1,1,0⟩` has determinant `-1`. -/
theorem flip1_halved_act {v u w : ℤ × ℤ × ℤ} (hcross : cross u w = v) :
    cross (flip1 w) (flip1 u) = flip1 v ∧
      (nrm (flip1 w) / 2, dot (flip1 w) (flip1 u), nrm (flip1 u) / 2)
        = A343099Red.act (⟨0, 1, 1, 0⟩ : Mat) (nrm u / 2, dot u w, nrm w / 2) := by
  obtain ⟨h1, h2⟩ := flip1_normalized hcross
  refine ⟨h1, ?_⟩
  rw [h2, mirror_act]

/-- The negation of the representation: the same pair with `u` replaced by `-u`. -/
theorem neg_normalized {v u w : ℤ × ℤ × ℤ} (hcross : cross u w = v) :
    cross (vsmul (-1) u) w = vsmul (-1) v ∧
      (nrm (vsmul (-1) u) / 2, dot (vsmul (-1) u) w, nrm w / 2)
        = A343099Red.act (⟨1, 0, 0, -1⟩ : Mat) (nrm u / 2, dot u w, nrm w / 2) := by
  have h1 : cross (vsmul (-1) u) w = vsmul (-1) (cross u w) := cross_vsmul_left (-1) u w
  rw [hcross] at h1
  refine ⟨h1, ?_⟩
  rw [nrm_vsmul_neg_one]
  simp only [A343099Red.act, A343099.GaussBasis.dot_vsmul, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> ring

theorem neg_det : (⟨1, 0, 0, -1⟩ : Mat).det = -1 := by
  simp only [A343099Red.Mat.det]; norm_num

/-! ## 5. A concrete witness: the map `v ↦` class is well defined but not onto

`51 = 1² + 1² + 7²` has two reduced primitive forms of discriminant `-51`,
namely `(1,1,13)` and `(3,3,5)`.  Every normalized complementary pair of
`v = (1,1,7)` has halved form properly equivalent to `(1,1,13)`, and `(3,3,5)`
is *not* properly equivalent to it (both forms are reduced and distinct, and the
reduced representative of a proper class is unique — `A343099/Uniqueness.lean`).
Hence no normalized complementary pair of `(1,1,7)` realizes `(3,3,5)`: the
half-form map is not surjective onto the reduced classes.

This is a Lean-checked instance of the obstruction that blocks the "reverse
embedding / coverage" direction in general; the accompanying numerical scan
(`coverage_scan.py`) shows the same phenomenon for 97 of the 143 values of
`n ≡ 3 (mod 8)`, `n < 1200`, with more than one reduced class (the other 46 are
exactly the prime powers). -/

theorem nrm_117 : nrm ((1,1,7) : ℤ × ℤ × ℤ) = (51 : ℤ) := by
  simp only [nrm, dot]; norm_num

set_option maxRecDepth 100000 in
theorem prim_117 : Int.gcd (1 : ℤ) (Int.gcd 1 7) = 1 := by decide

set_option maxRecDepth 100000 in
theorem cross_117 : cross ((1,-1,0) : ℤ × ℤ × ℤ) ((7,0,-1) : ℤ × ℤ × ℤ) = (1,1,7) := by
  decide

theorem halved_117 :
    (nrm ((1,-1,0) : ℤ × ℤ × ℤ) / 2, dot (1,-1,0) (7,0,-1),
      nrm ((7,0,-1) : ℤ × ℤ × ℤ) / 2) = ((1,7,25) : ℤ × ℤ × ℤ) := by
  simp only [nrm, dot]; norm_num

theorem shear_117 : A343099Red.act (Mat.shear 3) ((1,1,13) : ℤ × ℤ × ℤ) = (1,7,25) := by
  rw [A343099Red.act_shear]; norm_num

set_option maxRecDepth 100000 in
theorem mem_113 : ((1,1,13) : ℤ × ℤ × ℤ) ∈ A343099.reducedPrimFormTriples 51 := by
  refine A343099Red.mem_reducedPrimFormTriples_of_reducedBoxed 51 (by norm_num) ?_ ?_ ?_
  · simp only [A343099Red.disc]; norm_num
  · refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> norm_num
  · decide

set_option maxRecDepth 100000 in
theorem mem_335 : ((3,3,5) : ℤ × ℤ × ℤ) ∈ A343099.reducedPrimFormTriples 51 := by
  refine A343099Red.mem_reducedPrimFormTriples_of_reducedBoxed 51 (by norm_num) ?_ ?_ ?_
  · simp only [A343099Red.disc]; norm_num
  · refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> norm_num
  · decide

set_option maxRecDepth 100000 in
/-- `(3,3,5)` is not properly equivalent to `(1,1,13)`. -/
theorem not_proper_equiv_113_335 :
    ¬ ∃ M : Mat, M.det = 1 ∧
      ((3,3,5) : ℤ × ℤ × ℤ) = A343099Red.act M ((1,1,13) : ℤ × ℤ × ℤ) := by
  rintro ⟨M, hdet, hM⟩
  have heq := A343099Red.eq_of_mem_reducedPrimFormTriples mem_113 mem_335 ⟨M, hdet, hM⟩
  exact absurd heq (by decide)

/-- The halved complementary form of any normalized pair of `(1,1,7)` is properly
equivalent to `(1,1,13)`. -/
theorem halved_117_proper {u w : ℤ × ℤ × ℤ}
    (hcross : cross u w = ((1,1,7) : ℤ × ℤ × ℤ)) :
    ∃ M : Mat, M.det = 1 ∧
      (nrm u / 2, dot u w, nrm w / 2)
        = A343099Red.act M ((1,1,13) : ℤ × ℤ × ℤ) := by
  obtain ⟨M0, hdet0, hM0⟩ := proper_class_well_defined (n := 51) (by norm_num)
    prim_117 nrm_117 cross_117 hcross
  refine ⟨Mat.mul (Mat.shear 3) M0, ?_, ?_⟩
  · rw [Mat.det_mul, Mat.det_shear, hdet0]; ring
  · rw [hM0, halved_117, ← shear_117, A343099Red.act_act]

/-- **No normalized complementary pair of `(1,1,7)` realizes `(3,3,5)`.** -/
theorem no_pair_realizes_335 {u w : ℤ × ℤ × ℤ}
    (hcross : cross u w = ((1,1,7) : ℤ × ℤ × ℤ)) :
    ¬ ∃ M : Mat, M.det = 1 ∧
      ((3,3,5) : ℤ × ℤ × ℤ) = A343099Red.act M (nrm u / 2, dot u w, nrm w / 2) := by
  rintro ⟨M, hdet, hM⟩
  obtain ⟨M1, hdet1, hM1⟩ := halved_117_proper hcross
  rw [hM1, A343099Red.act_act] at hM
  exact not_proper_equiv_113_335 ⟨Mat.mul M1 M, by rw [Mat.det_mul, hdet1, hdet]; ring, hM⟩

/-- There *is* a normalized pair for `(1,1,7)`, so the statement above is not
vacuous. -/
theorem exists_pair_117 : ∃ u w : ℤ × ℤ × ℤ, cross u w = ((1,1,7) : ℤ × ℤ × ℤ) := by
  obtain ⟨u, w, -, -, hcross, -, -, -⟩ :=
    A343099.GaussBasis.exists_normalized_complement_basis (1,1,7) prim_117
  exact ⟨u, w, hcross⟩

set_option maxRecDepth 100000 in
/-- **Capstone: the halved-form map is well defined but not surjective** (witness
at `n = 51`): `(3,3,5)` is a reduced primitive form of discriminant `-51` that no
normalized complementary pair of the primitive representation `(1,1,7)` reaches. -/
theorem not_surjective_at_51 :
    ∃ F : ℤ × ℤ × ℤ, F ∈ A343099.reducedPrimFormTriples 51 ∧
      ∀ (u w : ℤ × ℤ × ℤ), cross u w = ((1,1,7) : ℤ × ℤ × ℤ) →
        ¬ ∃ M : Mat, M.det = 1 ∧
          F = A343099Red.act M (nrm u / 2, dot u w, nrm w / 2) := by
  refine ⟨(3,3,5), ?_, ?_⟩
  · exact mem_335
  · intro u w hc
    exact no_pair_realizes_335 hc

/-! ## 6. What the class is insensitive to: scaling of the pair, and the uniqueness
of the reduced representative attached to `v` -/

lemma cross_zero_left (w : ℤ × ℤ × ℤ) : cross (0 : ℤ × ℤ × ℤ) w = 0 := by
  simp [cross]

lemma cross_zero_right (u : ℤ × ℤ × ℤ) : cross u (0 : ℤ × ℤ × ℤ) = 0 := by
  simp [cross]

lemma cross_vsmul_vsmul (k : ℤ) (u w : ℤ × ℤ × ℤ) :
    cross (vsmul k u) (vsmul k w) = vsmul (k * k) (cross u w) := by
  simp only [cross, vsmul]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> ring

/-- Scaling the complementary pair by `k` multiplies the cross product by `k²`
(so it is *not* a normalized pair unless `k = ±1`), while the halved form
becomes `act ⟨k,0,0,k⟩ F`, of determinant `k²`. -/
theorem halved_vsmul (u w : ℤ × ℤ × ℤ) (h2u : 2 ∣ nrm u) (h2w : 2 ∣ nrm w) (k : ℤ) :
    (nrm (vsmul k u) / 2, dot (vsmul k u) (vsmul k w), nrm (vsmul k w) / 2)
      = A343099Red.act (⟨k, 0, 0, k⟩ : Mat) (nrm u / 2, dot u w, nrm w / 2) := by
  set A : ℤ := nrm u / 2 with hAdef
  set C : ℤ := nrm w / 2 with hCdef
  have hu : nrm u = 2 * A := by rw [hAdef]; exact eq_two_mul_ediv_two h2u
  have hw : nrm w = 2 * C := by rw [hCdef]; exact eq_two_mul_ediv_two h2w
  have e1 : nrm (vsmul k u) = 2 * (k ^ 2 * A) := by
    rw [A343099.GaussBasis.nrm_vsmul, hu]; ring
  have e2 : dot (vsmul k u) (vsmul k w) = k ^ 2 * dot u w := by
    rw [A343099.GaussBasis.dot_vsmul, dot_vsmul_right]; ring
  have e3 : nrm (vsmul k w) = 2 * (k ^ 2 * C) := by
    rw [A343099.GaussBasis.nrm_vsmul, hw]; ring
  rw [e1, e2, e3, two_mul_ediv_two, two_mul_ediv_two, hAdef, hCdef]
  simp only [A343099Red.act, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> ring

theorem scale_det (k : ℤ) : (⟨k, 0, 0, k⟩ : Mat).det = k ^ 2 := by
  simp only [A343099Red.Mat.det]; ring

/-- The determinant of the matrix `inv M` of `A343099/Content.lean`. -/
lemma det_inv (M : Mat) : (A343099Red.inv M).det = M.det ^ 2 * M.det := by
  simp only [A343099Red.inv, A343099Red.Mat.det]; ring

/-- **For a *given* normalized complementary pair, some proper transform lies in
the project's finite set `reducedPrimFormTriples n`.**  (`exists_reduced_halved_primitive`
in `A343099/HalvedReduced.lean` only quantifies the pair; this version keeps the
prescribed pair fixed, which is what well-definedness needs.) -/
theorem exists_mem_reducedPrimFormTriples {n : ℕ} (hn : 3 < n) (hn8 : n % 8 = 3)
    {v u w : ℤ × ℤ × ℤ} (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    (hv : nrm v = (n : ℤ)) (hu : dot u v = 0) (hw : dot w v = 0)
    (hcross : cross u w = v) :
    ∃ M : Mat, M.det = 1 ∧
      A343099Red.act M (nrm u / 2, dot u w, nrm w / 2)
        ∈ A343099.reducedPrimFormTriples n := by
  have hvne : v ≠ 0 := A343099.GaussBasis.ne_zero_of_primitive hprim
  have hu0 : u ≠ 0 := by
    rintro rfl
    rw [cross_zero_left] at hcross
    exact hvne hcross.symm
  have hw0 : w ≠ 0 := by
    rintro rfl
    rw [cross_zero_right] at hcross
    exact hvne hcross.symm
  have h2u : 2 ∣ nrm u := A343099.GaussBasis.even_nrm_of_orth hn8 hv hu
  have h2w : 2 ∣ nrm w := A343099.GaussBasis.even_nrm_of_orth hn8 hv hw
  have hcont : A343099Red.content (nrm u / 2, dot u w, nrm w / 2) = 1 :=
    A343099.HalvedContent.halved_form_content_eq_one hn hn8 hprim hv hu hw hcross
  have hd : A343099Red.disc (nrm u / 2, dot u w, nrm w / 2) = -(n : ℤ) :=
    A343099.GaussBasis.halved_form_disc hn8 hv hu hw hcross
  have hpos : A343099Red.posDef (nrm u / 2, dot u w, nrm w / 2) := by
    refine ⟨A343099.GaussBasis.halved_form_pos h2u hu0, ?_⟩
    have h := hd
    simp only [A343099Red.disc] at h
    nlinarith [h]
  obtain ⟨M, hdet, hbox, -⟩ :=
    A343099Red.exists_reduced_of_posDef (n := n) (by omega) _ hpos hd
  refine ⟨M, hdet, ?_⟩
  have hdiscM : A343099Red.disc (A343099Red.act M (nrm u / 2, dot u w, nrm w / 2))
      = -(n : ℤ) := (A343099Red.disc_act_of_det M _ (Or.inl hdet)).trans hd
  have hcontM : A343099Red.content (A343099Red.act M (nrm u / 2, dot u w, nrm w / 2)) = 1 :=
    (A343099Red.content_act_eq M _ (Or.inl hdet)).trans hcont
  exact A343099Red.mem_reducedPrimFormTriples_of_reducedBoxed n (by omega) hdiscM hbox hcontM

/-- **The reduced representative attached to a normalized complementary pair is
unique.**  Every proper transform of the halved form that is reduced and primitive
of discriminant `-n` is the same form; in particular the assignment
`v ↦` reduced form is well defined, and independent of the complementary pair
chosen (`proper_class_well_defined`). -/
theorem existsUnique_reduced_of_normalized_pair {n : ℕ} (hn : 3 < n) (hn8 : n % 8 = 3)
    {v u w : ℤ × ℤ × ℤ} (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    (hv : nrm v = (n : ℤ)) (hu : dot u v = 0) (hw : dot w v = 0)
    (hcross : cross u w = v) :
    ∃! R : ℤ × ℤ × ℤ, R ∈ A343099.reducedPrimFormTriples n ∧
      ∃ M : Mat, M.det = 1 ∧ R = A343099Red.act M (nrm u / 2, dot u w, nrm w / 2) := by
  obtain ⟨M0, hdet0, hM0⟩ := exists_mem_reducedPrimFormTriples hn hn8 hprim hv hu hw hcross
  refine ⟨A343099Red.act M0 (nrm u / 2, dot u w, nrm w / 2), ⟨hM0, M0, hdet0, rfl⟩, ?_⟩
  rintro R ⟨hRmem, M1, hdet1, rfl⟩
  -- `F = act (inv M0) (act M0 F)` and `act M1 F = act (mul (inv M0) M1) (act M0 F)`
  have hF : (nrm u / 2, dot u w, nrm w / 2)
      = A343099Red.act (A343099Red.inv M0)
          (A343099Red.act M0 (nrm u / 2, dot u w, nrm w / 2)) := by
    rw [A343099Red.act_act, A343099Red.mul_inv M0 (Or.inl hdet0), A343099Red.act_id]
  have hcomp : A343099Red.act M1 (nrm u / 2, dot u w, nrm w / 2)
      = A343099Red.act (Mat.mul (A343099Red.inv M0) M1)
          (A343099Red.act M0 (nrm u / 2, dot u w, nrm w / 2)) := by
    conv_lhs => rw [hF]
    rw [A343099Red.act_act]
  have hdetMul : (Mat.mul (A343099Red.inv M0) M1).det = 1 := by
    rw [Mat.det_mul, det_inv, hdet0, hdet1]; ring
  exact (A343099Red.eq_of_mem_reducedPrimFormTriples hM0 hRmem
    ⟨Mat.mul (A343099Red.inv M0) M1, hdetMul, hcomp⟩).symm

/-! ## 7. The rotation part of the `24`-family gives the *same* reduced form -/

lemma gcd_cyc (v : ℤ × ℤ × ℤ) :
    Int.gcd (cyc v).1 (Int.gcd (cyc v).2.1 (cyc v).2.2)
      = Int.gcd v.1 (Int.gcd v.2.1 v.2.2) := by
  simp only [cyc, Int.gcd_eq_natAbs_gcd_natAbs, Int.natAbs_natCast]
  rw [← Nat.gcd_assoc v.2.1.natAbs v.2.2.natAbs v.1.natAbs,
    Nat.gcd_comm (v.2.1.natAbs.gcd v.2.2.natAbs) v.1.natAbs]

theorem prim_cyc {v : ℤ × ℤ × ℤ}
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1) :
    Int.gcd (cyc v).1 (Int.gcd (cyc v).2.1 (cyc v).2.2) = 1 := by
  rw [gcd_cyc]; exact hprim

/-- **Cyclic rotation of the representation does not change the reduced form.**
For `n ≡ 3 (mod 8)`, `n > 3`, a primitive `v` of norm `n` and a normalized pair
`(u,w)`, there is a *single* reduced primitive form `R` of discriminant `-n` that
is properly equivalent both to `F(u,w)` and to `F(cyc u, cyc w)`.  (The sign-flip
half of the `24`-family is different: `flip1_halved_act` shows it lands on the
mirror, an improper transform.) -/
theorem same_reduced_of_cyc {n : ℕ} (hn : 3 < n) (hn8 : n % 8 = 3)
    {v u w : ℤ × ℤ × ℤ} (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    (hv : nrm v = (n : ℤ)) (hu : dot u v = 0) (hw : dot w v = 0)
    (hcross : cross u w = v) :
    ∃ R : ℤ × ℤ × ℤ, R ∈ A343099.reducedPrimFormTriples n ∧
      (∃ M : Mat, M.det = 1 ∧
        R = A343099Red.act M (nrm u / 2, dot u w, nrm w / 2)) ∧
      (∃ M : Mat, M.det = 1 ∧
        R = A343099Red.act M (nrm (cyc u) / 2, dot (cyc u) (cyc w), nrm (cyc w) / 2)) := by
  obtain ⟨R, ⟨hR, hM1⟩, huniq⟩ :=
    existsUnique_reduced_of_normalized_pair hn hn8 hprim hv hu hw hcross
  have hcross' : cross (cyc u) (cyc w) = cyc v := (cyc_normalized hcross).1
  have hu' : dot (cyc u) (cyc v) = 0 := by
    have h := A343099.GaussBasis.dot_cross_left (cyc u) (cyc w)
    rw [hcross'] at h
    rw [dot_comm] at h
    exact h
  have hw' : dot (cyc w) (cyc v) = 0 := by
    have h := A343099.GaussBasis.dot_cross_right (cyc u) (cyc w)
    rw [hcross'] at h
    rw [dot_comm] at h
    exact h
  have hv' : nrm (cyc v) = (n : ℤ) := by rw [nrm_cyc, hv]
  obtain ⟨S, ⟨hS, hM2⟩, huniqS⟩ :=
    existsUnique_reduced_of_normalized_pair hn hn8 (prim_cyc hprim) hv' hu' hw' hcross'
  have heq : (nrm (cyc u) / 2, dot (cyc u) (cyc w), nrm (cyc w) / 2)
      = (nrm u / 2, dot u w, nrm w / 2) := halved_cyc u w
  have hM2' : ∃ M : Mat, M.det = 1 ∧
      S = A343099Red.act M (nrm u / 2, dot u w, nrm w / 2) := by
    rw [← heq]; exact hM2
  have hSR : S = R := huniq S ⟨hS, hM2'⟩
  exact ⟨R, hR, hM1, hSR ▸ hM2⟩

end A343099.BasisChange

#print axioms A343099.BasisChange.halved_vadd_vsmul
#print axioms A343099.BasisChange.exists_det_one_change
#print axioms A343099.BasisChange.exists_proper_act_of_cross_eq
#print axioms A343099.BasisChange.proper_class_well_defined
#print axioms A343099.BasisChange.halved_cyc
#print axioms A343099.BasisChange.cyc_normalized
#print axioms A343099.BasisChange.flip1_normalized
#print axioms A343099.BasisChange.flip1_halved_act
#print axioms A343099.BasisChange.neg_normalized
#print axioms A343099.BasisChange.no_pair_realizes_335
#print axioms A343099.BasisChange.not_surjective_at_51
#print axioms A343099.BasisChange.halved_vsmul
#print axioms A343099.BasisChange.exists_mem_reducedPrimFormTriples
#print axioms A343099.BasisChange.existsUnique_reduced_of_normalized_pair
#print axioms A343099.BasisChange.same_reduced_of_cyc
