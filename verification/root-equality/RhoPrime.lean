import RhoBasic

namespace A343099.Recover
open scoped BigOperators

#check @legendreSym
#check @legendreSym.eq_one_iff
#check @legendreSym.eq_neg_one_iff
#check @ZMod.χ₄_eq_neg_one_pow
#check @Even.neg_one_pow
#check @Nat.Prime.dvd_of_dvd_pow
#check @Nat.dvd_prime
#check @mul_left_cancel₀

/-! ## the root set mod `p` and square roots of `-d` -/

lemma two_ne_zero_zmod {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) : (2 : ZMod p) ≠ 0 := by
  intro h
  have hdvd : p ∣ 2 := (ZMod.natCast_eq_zero_iff 2 p).mp h
  have := (Nat.dvd_prime Nat.prime_two).mp hdvd
  rcases this with h | h
  · exact (Fact.out : p.Prime).ne_one h
  · exact hp2 h

lemma four_ne_zero_zmod {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) : (4 : ZMod p) ≠ 0 := by
  intro h
  have hdvd : p ∣ 4 := (ZMod.natCast_eq_zero_iff 4 p).mp h
  have h2 : p ∣ 2 := (Fact.out : p.Prime).dvd_of_dvd_pow (n := 2) (by simpa using hdvd)
  have := (Nat.dvd_prime Nat.prime_two).mp h2
  rcases this with h | h
  · exact (Fact.out : p.Prime).ne_one h
  · exact hp2 h

lemma four_c_zmod {p d : ℕ} (hd : d % 8 = 3) :
    (4 : ZMod p) * (((d+1)/4 : ℕ) : ZMod p) = (d : ZMod p) + 1 := by
  rw [show (4 : ZMod p) = ((4 : ℕ) : ZMod p) by norm_num, ← Nat.cast_mul, four_mul_c hd]
  push_cast
  ring

lemma rootSet_card_eq_sq_roots {p : ℕ} [Fact p.Prime] {d : ℕ} (hd : d % 8 = 3) (hp2 : p ≠ 2) :
    (rootSet d p).card = (Finset.univ.filter (fun y : ZMod p => y*y = -(d : ZMod p))).card := by
  classical
  have h2 := two_ne_zero_zmod hp2
  have h4ne := four_ne_zero_zmod hp2
  have h4c := four_c_zmod (p := p) hd
  have hexp : ∀ x : ZMod p,
      (4 : ZMod p) * (x^2 + x + (((d+1)/4 : ℕ) : ZMod p)) = (2*x+1)^2 + (d : ZMod p) := by
    intro x
    calc (4 : ZMod p) * (x^2 + x + (((d+1)/4 : ℕ) : ZMod p))
        = 4*(x^2+x) + 4*(((d+1)/4 : ℕ) : ZMod p) := by ring
      _ = 4*(x^2+x) + ((d : ZMod p) + 1) := by rw [h4c]
      _ = (2*x+1)^2 + (d : ZMod p) := by ring
  have hiff : ∀ x : ZMod p, x ∈ rootSet d p ↔ (2*x+1)^2 = -(d : ZMod p) := by
    intro x
    rw [mem_rootSet_iff]
    constructor
    · intro hx
      have h := hexp x
      rw [hx, mul_zero] at h
      rw [eq_neg_iff_add_eq_zero]
      exact h.symm
    · intro hx
      have h := hexp x
      rw [hx, neg_add_cancel] at h
      exact (mul_eq_zero.mp h).resolve_left h4ne
  refine Finset.card_bij (fun x (_ : x ∈ rootSet d p) => 2*x+1) ?_ ?_ ?_
  · intro x hx
    rw [Finset.mem_filter]
    exact ⟨Finset.mem_univ _, by rw [← pow_two]; exact (hiff x).mp hx⟩
  · intro x1 _ x2 _ hh
    have hh' : 2*x1 = 2*x2 := by linear_combination hh
    exact mul_left_cancel₀ h2 hh'
  · intro y hy
    rw [Finset.mem_filter] at hy
    refine ⟨(y-1)/2, (hiff _).mpr ?_, ?_⟩
    · have : 2*((y-1)/2)+1 = y := by
        field_simp
        ring
      rw [this, pow_two]
      exact hy.2
    · have : 2*((y-1)/2)+1 = y := by
        field_simp
        ring
      rw [this]

/-! ## counting square roots in a prime field -/

lemma card_sq_roots_of_square {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) {a : ZMod p} (ha : a ≠ 0)
    (h : IsSquare a) :
    (Finset.univ.filter (fun y : ZMod p => y*y = a)).card = 2 := by
  classical
  obtain ⟨y0, hy0⟩ : ∃ y0 : ZMod p, a = y0*y0 := h
  have hy0ne : y0 ≠ 0 := by
    intro h0; apply ha; rw [hy0, h0]; ring
  have hset : Finset.univ.filter (fun y : ZMod p => y*y = a) = {y0, -y0} := by
    ext y
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
      Finset.mem_singleton]
    constructor
    · intro hy
      have hfac : (y - y0) * (y + y0) = 0 := by
        have h2 : y*y - y0*y0 = 0 := by rw [hy, hy0]; ring
        calc (y - y0) * (y + y0) = y*y - y0*y0 := by ring
          _ = 0 := h2
      rcases mul_eq_zero.mp hfac with h1 | h1
      · left; linear_combination h1
      · right; linear_combination h1
    · rintro (rfl | rfl)
      · exact hy0.symm
      · rw [neg_mul_neg]; exact hy0.symm
  rw [hset]
  rw [Finset.card_pair]
  intro h
  have h2 : (2 : ZMod p) * y0 = 0 := by linear_combination h
  rcases mul_eq_zero.mp h2 with h3 | h3
  · exact two_ne_zero_zmod hp2 h3
  · exact hy0ne h3

lemma card_sq_roots_of_not_square {p : ℕ} [Fact p.Prime] {a : ZMod p} (h : ¬ IsSquare a) :
    (Finset.univ.filter (fun y : ZMod p => y*y = a)).card = 0 := by
  classical
  rw [Finset.card_eq_zero, ← Finset.not_nonempty_iff_eq_empty]
  rintro ⟨y, hy⟩
  exact h ⟨y, (Finset.mem_filter.mp hy).2.symm⟩

lemma card_sq_roots_eq {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) {a : ℤ} (ha : (a : ZMod p) ≠ 0) :
    ((Finset.univ.filter (fun y : ZMod p => y*y = (a : ZMod p))).card : ℤ) =
      1 + legendreSym p a := by
  classical
  by_cases h : IsSquare ((a : ZMod p))
  · rw [card_sq_roots_of_square hp2 ha h, (legendreSym.eq_one_iff (p := p) (a := a) ha).mpr h]
    norm_num
  · rw [card_sq_roots_of_not_square h, (legendreSym.eq_neg_one_iff (p := p) (a := a)).mpr h]
    norm_num

/-! ## reciprocity: `(-d | p) = (p | d)` for `d % 8 = 3` -/

lemma chi_eq_jacobi_neg {d p : ℕ} (hd : d % 8 = 3) (hp : p.Prime) (hp2 : p ≠ 2) :
    jacobiSym (-(d:ℤ)) p = A343099.JacobiCharacter.chi d p := by
  have hpo : p % 2 = 1 := by
    rcases hp.eq_two_or_odd with h | h
    · exact absurd h hp2
    · exact h
  have hpodd : Odd p := Nat.odd_iff.mpr hpo
  have hdodd : Odd d := Nat.odd_iff.mpr (d_odd hd)
  have hsplit : (-(d:ℤ)) = -1 * ((d:ℕ) : ℤ) := by ring
  have hat : jacobiSym (-1 : ℤ) p = ZMod.χ₄ ((p : ℕ) : ℤ) := jacobiSym.at_neg_one hpodd
  have hqr : jacobiSym ((d:ℕ) : ℤ) p =
      (-1:ℤ)^(d/2*(p/2)) * jacobiSym ((p:ℕ) : ℤ) d :=
    jacobiSym.quadratic_reciprocity hdodd hpodd
  have h4 : ZMod.χ₄ ((p : ℕ) : ℤ) = (-1:ℤ)^(p/2) := by
    simpa using ZMod.χ₄_eq_neg_one_pow (n := p) hpo
  have hkey : (-1:ℤ)^(p/2) * (-1:ℤ)^(d/2*(p/2)) = 1 := by
    rw [← pow_add]
    obtain ⟨t, ht⟩ : ∃ t, d/2 = 2*t + 1 := ⟨(d/2 - 1)/2, by omega⟩
    have he : Even (p/2 + d/2*(p/2)) := by
      rw [show p/2 + d/2*(p/2) = p/2*(1 + d/2) by ring, ht]
      exact ⟨p/2*(t+1), by ring⟩
    exact he.neg_one_pow
  rw [hsplit, jacobiSym.mul_left, hat, hqr, A343099.JacobiCharacter.chi, h4, ← mul_assoc,
    hkey, one_mul]

end A343099.Recover
