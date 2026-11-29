/-
# The key field lemma: no totally isotropic plane in `K³` for `char K ≠ 2`

For a field `K` with `2 ≠ 0` there is no two-dimensional subspace of `K³` on which
the form `x ↦ x₁² + x₂² + x₃²` vanishes identically.  This is the arithmetic heart
of the primitivity theorem for the Gauss complementary form: a content divisor of
the halved form would produce exactly such a plane modulo `p`.
-/
import Mathlib

namespace A343099.Field3

variable {K : Type*} [Field K]

/-- Scalar multiple of a triple. -/
def sm (t : K) (x : K × K × K) : K × K × K := (t * x.1, t * x.2.1, t * x.2.2)

/-- Sum of triples. -/
def pp (x y : K × K × K) : K × K × K := (x.1 + y.1, x.2.1 + y.2.1, x.2.2 + y.2.2)

/-- Dot product of triples. -/
def dt (x y : K × K × K) : K := x.1 * y.1 + x.2.1 * y.2.1 + x.2.2 * y.2.2

/-- The quadratic form `x₁² + x₂² + x₃²`. -/
def sq (x : K × K × K) : K := dt x x

/-- Cross product of triples. -/
def cr (x y : K × K × K) : K × K × K :=
  (x.2.1 * y.2.2 - x.2.2 * y.2.1, x.2.2 * y.1 - x.1 * y.2.2, x.1 * y.2.1 - x.2.1 * y.1)

/-- The form vanishes on the span of two isotropic orthogonal vectors. -/
theorem sq_pp_sm {a b : K × K × K} (haa : sq a = 0) (hab : dt a b = 0)
    (hbb : sq b = 0) (α β : K) : sq (pp (sm α a) (sm β b)) = 0 := by
  have expand : sq (pp (sm α a) (sm β b))
      = α ^ 2 * sq a + 2 * α * β * dt a b + β ^ 2 * sq b := by
    simp only [sq, dt, sm, pp]; ring
  rw [expand, haa, hab, hbb]; ring

/-- **The scalar contraction**: `p² + q² = 0`, `p² + r² = 0` and
`2p² + (q+r)² = 0` force `p = 0` in characteristic `≠ 2`. -/
theorem scalar_contra (h2 : (2 : K) ≠ 0) {p q r : K} (h1 : p ^ 2 + q ^ 2 = 0)
    (h2' : p ^ 2 + r ^ 2 = 0) (h3 : 2 * p ^ 2 + (q + r) ^ 2 = 0) : p = 0 := by
  have key : 2 * (q * r) = 0 := by linear_combination h3 - h1 - h2'
  have hqr : q * r = 0 := by
    rcases mul_eq_zero.mp key with h | h
    · exact absurd h h2
    · exact h
  rcases mul_eq_zero.mp hqr with hq | hr
  · have hp2 : p ^ 2 = 0 := by rw [hq] at h1; simpa using h1
    exact mul_self_eq_zero.mp (by rwa [pow_two] at hp2)
  · have hp2 : p ^ 2 = 0 := by rw [hr] at h2'; simpa using h2'
    exact mul_self_eq_zero.mp (by rwa [pow_two] at hp2)

/-- **No totally isotropic plane.**  If `a, b` span a plane on which the form
vanishes identically (isotropic and orthogonal to each other) and the cross
product `a × b` is a prescribed nonzero vector `e`, then `2 = 0`. -/
theorem no_isotropic_plane (h2 : (2 : K) ≠ 0) {a b e : K × K × K}
    (haa : sq a = 0) (hab : dt a b = 0) (hbb : sq b = 0)
    (he : e ≠ 0) (hcr : cr a b = e) : False := by
  have hc1 : e.1 = a.2.1 * b.2.2 - a.2.2 * b.2.1 := by rw [← hcr]; rfl
  have hc2 : e.2.1 = a.2.2 * b.1 - a.1 * b.2.2 := by rw [← hcr]; rfl
  have hc3 : e.2.2 = a.1 * b.2.1 - a.2.1 * b.1 := by rw [← hcr]; rfl
  have case1 : e.1 ≠ 0 → False := by
    intro he1
    have hA : sq (pp (sm b.2.2 a) (sm (-(a.2.2)) b)) = 0 := sq_pp_sm haa hab hbb _ _
    have hA' : pp (sm b.2.2 a) (sm (-(a.2.2)) b) = (-(e.2.1), e.1, 0) := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · simp only [pp, sm, hc1, hc2]; ring
      · simp only [pp, sm, hc1]; ring
      · simp only [pp, sm]; ring
    have hB : sq (pp (sm (-(b.2.1)) a) (sm (a.2.1) b)) = 0 := sq_pp_sm haa hab hbb _ _
    have hB' : pp (sm (-(b.2.1)) a) (sm (a.2.1) b) = (-(e.2.2), 0, e.1) := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · simp only [pp, sm, hc1, hc3]; ring
      · simp only [pp, sm]; ring
      · simp only [pp, sm, hc1]; ring
    have hC : sq (pp (sm (b.2.2 - b.2.1) a) (sm (-(a.2.2) + a.2.1) b)) = 0 :=
      sq_pp_sm haa hab hbb _ _
    have hC' : pp (sm (b.2.2 - b.2.1) a) (sm (-(a.2.2) + a.2.1) b)
        = (-(e.2.1) + -(e.2.2), e.1, e.1) := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · simp only [pp, sm, hc1, hc2, hc3]; ring
      · simp only [pp, sm, hc1]; ring
      · simp only [pp, sm, hc1]; ring
    have e1 : e.1 ^ 2 + e.2.1 ^ 2 = 0 := by
      have hex : sq (-(e.2.1), e.1, (0 : K)) = e.2.1 ^ 2 + e.1 ^ 2 := by
        simp only [sq, dt]; ring
      rw [hA', hex] at hA; linear_combination hA
    have e2 : e.1 ^ 2 + e.2.2 ^ 2 = 0 := by
      have hex : sq (-(e.2.2), (0 : K), e.1) = e.2.2 ^ 2 + e.1 ^ 2 := by
        simp only [sq, dt]; ring
      rw [hB', hex] at hB; linear_combination hB
    have e3 : 2 * e.1 ^ 2 + (e.2.1 + e.2.2) ^ 2 = 0 := by
      have hex : sq (-(e.2.1) + -(e.2.2), e.1, e.1)
          = (e.2.1 + e.2.2) ^ 2 + 2 * e.1 ^ 2 := by
        simp only [sq, dt]; ring
      rw [hC', hex] at hC; linear_combination hC
    exact he1 (scalar_contra h2 e1 e2 e3)
  have case2 : e.2.1 ≠ 0 → False := by
    intro he2
    have hA : sq (pp (sm b.1 a) (sm (-(a.1)) b)) = 0 := sq_pp_sm haa hab hbb _ _
    have hA' : pp (sm b.1 a) (sm (-(a.1)) b) = (0, -(e.2.2), e.2.1) := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · simp only [pp, sm]; ring
      · simp only [pp, sm, hc2, hc3]; ring
      · simp only [pp, sm, hc2]; ring
    have hB : sq (pp (sm (-(b.2.2)) a) (sm (a.2.2) b)) = 0 := sq_pp_sm haa hab hbb _ _
    have hB' : pp (sm (-(b.2.2)) a) (sm (a.2.2) b) = (e.2.1, -(e.1), 0) := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · simp only [pp, sm, hc2]; ring
      · simp only [pp, sm, hc1, hc2]; ring
      · simp only [pp, sm]; ring
    have hC : sq (pp (sm (b.1 - b.2.2) a) (sm (-(a.1) + a.2.2) b)) = 0 :=
      sq_pp_sm haa hab hbb _ _
    have hC' : pp (sm (b.1 - b.2.2) a) (sm (-(a.1) + a.2.2) b)
        = (e.2.1, -(e.2.2) + -(e.1), e.2.1) := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · simp only [pp, sm, hc2]; ring
      · simp only [pp, sm, hc1, hc2, hc3]; ring
      · simp only [pp, sm, hc2]; ring
    have e1 : e.2.1 ^ 2 + e.2.2 ^ 2 = 0 := by
      have hex : sq ((0 : K), -(e.2.2), e.2.1) = e.2.2 ^ 2 + e.2.1 ^ 2 := by
        simp only [sq, dt]; ring
      rw [hA', hex] at hA; linear_combination hA
    have e2 : e.2.1 ^ 2 + e.1 ^ 2 = 0 := by
      have hex : sq (e.2.1, -(e.1), (0 : K)) = e.2.1 ^ 2 + e.1 ^ 2 := by
        simp only [sq, dt]; ring
      rw [hB', hex] at hB; linear_combination hB
    have e3 : 2 * e.2.1 ^ 2 + (e.2.2 + e.1) ^ 2 = 0 := by
      have hex : sq (e.2.1, -(e.2.2) + -(e.1), e.2.1)
          = (e.2.2 + e.1) ^ 2 + 2 * e.2.1 ^ 2 := by
        simp only [sq, dt]; ring
      rw [hC', hex] at hC; linear_combination hC
    exact he2 (scalar_contra h2 e1 e2 e3)
  have case3 : e.2.2 ≠ 0 → False := by
    intro he3
    have hA : sq (pp (sm b.2.1 a) (sm (-(a.2.1)) b)) = 0 := sq_pp_sm haa hab hbb _ _
    have hA' : pp (sm b.2.1 a) (sm (-(a.2.1)) b) = (e.2.2, 0, -(e.1)) := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · simp only [pp, sm, hc3]; ring
      · simp only [pp, sm]; ring
      · simp only [pp, sm, hc1, hc3]; ring
    have hB : sq (pp (sm (-(b.1)) a) (sm (a.1) b)) = 0 := sq_pp_sm haa hab hbb _ _
    have hB' : pp (sm (-(b.1)) a) (sm (a.1) b) = (0, e.2.2, -(e.2.1)) := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · simp only [pp, sm]; ring
      · simp only [pp, sm, hc3]; ring
      · simp only [pp, sm, hc2, hc3]; ring
    have hC : sq (pp (sm (b.2.1 - b.1) a) (sm (-(a.2.1) + a.1) b)) = 0 :=
      sq_pp_sm haa hab hbb _ _
    have hC' : pp (sm (b.2.1 - b.1) a) (sm (-(a.2.1) + a.1) b)
        = (e.2.2, e.2.2, -(e.1) + -(e.2.1)) := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · simp only [pp, sm, hc3]; ring
      · simp only [pp, sm, hc3]; ring
      · simp only [pp, sm, hc1, hc2, hc3]; ring
    have e1 : e.2.2 ^ 2 + e.1 ^ 2 = 0 := by
      have hex : sq (e.2.2, (0 : K), -(e.1)) = e.2.2 ^ 2 + e.1 ^ 2 := by
        simp only [sq, dt]; ring
      rw [hA', hex] at hA; linear_combination hA
    have e2 : e.2.2 ^ 2 + e.2.1 ^ 2 = 0 := by
      have hex : sq ((0 : K), e.2.2, -(e.2.1)) = e.2.2 ^ 2 + e.2.1 ^ 2 := by
        simp only [sq, dt]; ring
      rw [hB', hex] at hB; linear_combination hB
    have e3 : 2 * e.2.2 ^ 2 + (e.1 + e.2.1) ^ 2 = 0 := by
      have hex : sq (e.2.2, e.2.2, -(e.1) + -(e.2.1))
          = (e.1 + e.2.1) ^ 2 + 2 * e.2.2 ^ 2 := by
        simp only [sq, dt]; ring
      rw [hC', hex] at hC; linear_combination hC
    exact he3 (scalar_contra h2 e1 e2 e3)
  rcases eq_or_ne e.1 0 with h | h
  · rcases eq_or_ne e.2.1 0 with h' | h'
    · have h'' : e.2.2 ≠ 0 := by
        intro h0
        exact he (Prod.ext h (Prod.ext h' h0))
      exact case3 h''
    · exact case2 h'
  · exact case1 h

end A343099.Field3
