import A343099.InteriorReduction
import A343099.BoundaryLower

/-!
# A343099: the sharpest reformulation of `InteriorRepWitness`

The open goal `InteriorRepWitness` is a statement about *interior reduced forms*
forcing three-square representations.  This file proves that it is *exactly*
the statement that, for every bad `n` (`n ≡ 3 mod 8`, `n > 3`, not a sum of
three distinct odd squares), the number `hPrim n` of reduced primitive forms of
discriminant `-n` attains the genus-theoretic maximum `2^(ω(n)-1)`:

`InteriorRepWitness ↔ ∀ n, Bad n → 3 < n → hPrim n = 2 ^ (ω n - 1)`.

Both directions use only already-compiled material:

* `Final.hPrim_eq_pow_add_interior` — the exact boundary/interior split
  `hPrim = 2^(ω-1) + #{interior}`;
* `Boundary.boundaryFormLowerBound` — `2^(ω-1) ≤ hPrim`, from the explicit
  boundary forms attached to the coprime factorisations of `n`;
* `BadUpper.target_of_interior_witness` — the witness gives the upper bound;
* `three_lt_of_strictInt` (below) — an interior form forces `n > 3`.

So the remaining mathematical content is precisely a *class-number equality*
for bad discriminants: the class group of `ℚ(√-n)` (of discriminant `-n`) is an
elementary abelian 2-group of maximal rank `ω(n)-1` at every bad `n`.  In the
literature this is the `≤` half of the classical primitive three-square
class-number formula `r3prim n = 24 hPrim n` (Gauss; Grosswald, *Representations
of Integers as Sums of Squares*), and it is *not* approachable by counting
two-equal representations: those always land in the principal class
(`BoundaryFromRepeated.exists_boundary_of_two_equal`).
-/

namespace A343099.InteriorWitness

open A343099

/-- **An interior form forces `n > 3`.**  From `|b| < a < c` and `n = 4ac - b²`
we get `n > 3a² ≥ 3`. -/
theorem three_lt_of_strictInt {n : ℕ} {t : ℤ × ℤ × ℤ}
    (ht : t ∈ (A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt) :
    3 < n := by
  obtain ⟨hmem, hstrict⟩ := Finset.mem_filter.mp ht
  rw [A343099.reducedPrimFormTriples, Finset.mem_filter, Finset.mem_product,
    Finset.mem_product, Finset.mem_Icc, Finset.mem_Icc, Finset.mem_Icc] at hmem
  obtain ⟨⟨⟨ha1, -⟩, ⟨-, -⟩, ⟨-, -⟩⟩, hdisc, hb, hac, -, -, -⟩ := hmem
  simp only [A343099.Ambig.StrictInt] at hstrict
  obtain ⟨hba, hlt⟩ := hstrict
  have h2 : t.2.1 ^ 2 < t.1 ^ 2 := by
    have h := abs_lt.mp hba
    nlinarith [h.1, h.2]
  have h3 : t.1 * t.1 < t.1 * t.2.2 := by nlinarith
  have hnat : (3 : ℤ) < (n : ℤ) := by
    have := hdisc
    nlinarith
  exact_mod_cast hnat

/-- The maximal-class-number form of the remaining theorem. -/
def BadClassNumberMaximal : Prop :=
  ∀ n : ℕ, A343099.Bad n → 3 < n → A343099.hPrim n = 2 ^ (n.primeFactors.card - 1)

/-- **Exact reformulation of the open witness.**  `InteriorRepWitness` holds iff
every bad `n > 3` has the maximal possible number of reduced primitive forms of
discriminant `-n`. -/
theorem interiorRepWitness_iff_badClassNumberMaximal :
    A343099.BadUpper.InteriorRepWitness ↔ BadClassNumberMaximal := by
  constructor
  · intro hW n hbad hn3
    have hle := A343099.BadUpper.target_of_interior_witness hW n hbad hn3
    have hge' := A343099.Boundary.boundaryFormLowerBound n hbad.1 (by omega)
    have hEq : A343099.Boundary.hPrim n = A343099.hPrim n := by
      simp [A343099.hPrim, A343099.Boundary.hPrim, A343099.reducedPrimFormTriples,
        A343099.Boundary.reducedPrimFormTriples]
    rw [hEq] at hge'
    omega
  · intro hmax n hn8 t ht
    by_cases hbad : A343099.Bad n
    · have h3 : 3 < n := three_lt_of_strictInt ht
      have hle : A343099.hPrim n ≤ 2 ^ (n.primeFactors.card - 1) := by
        rw [hmax n hbad h3]
      have hInt := (A343099.Final.hPrim_le_iff_interior_card hn8).mp hle
      rw [Finset.card_eq_zero, ← Finset.not_nonempty_iff_eq_empty] at hInt
      exact absurd ⟨t, ht⟩ hInt
    · have hrep : A343099.Representable n := by
        by_contra h
        exact hbad ⟨hn8, h⟩
      obtain ⟨x, y, z, hox, hoy, hoz, hxy, hyz, hsum⟩ :=
        A343099.representable_iff_exists_odd.mp hrep
      refine ⟨x, y, z, ?_, hxy, hyz, hox, hoy, hoz, hsum.symm⟩
      obtain ⟨k, hk⟩ := hox
      omega

#print axioms A343099.InteriorWitness.three_lt_of_strictInt
#print axioms A343099.InteriorWitness.interiorRepWitness_iff_badClassNumberMaximal
