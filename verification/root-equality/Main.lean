import Count

namespace A343099.Recover
open scoped BigOperators
open A343099.JacobiCharacter (chi)

/-! ## `phi` and `psi` at prime powers -/

lemma phi_prime_pow (d p a : ℕ) (hp : p.Prime) :
    phi d (p^a) = ∑ j ∈ Finset.range (a/2 + 1), (rho d (p^(a - 2*j)) : ℤ) := by
  classical
  unfold phi
  have hset : (Finset.Icc 1 (p^a)).filter (fun g => g^2 ∣ p^a) =
      (Finset.range (a/2 + 1)).image (fun j => p^j) := by
    ext g
    simp only [Finset.mem_filter, Finset.mem_Icc, Finset.mem_range, Finset.mem_image]
    constructor
    · rintro ⟨⟨hg1, hg2⟩, hgd⟩
      have hg'' : g * g ∣ p^a := by rwa [pow_two] at hgd
      have hg' : g ∣ p^a := (dvd_mul_right g g).trans hg''
      obtain ⟨k, hk, rfl⟩ := (Nat.dvd_prime_pow hp).mp hg'
      refine ⟨k, ?_, rfl⟩
      have h2 : p^(2*k) ∣ p^a := by
        rw [show p^(2*k) = p^k * p^k from by rw [← pow_add]; ring_nf]
        exact hg''
      have := (Nat.pow_dvd_pow_iff_le_right hp.one_lt).mp h2
      omega
    · rintro ⟨j, hj, rfl⟩
      have hj' : j ≤ a/2 := Nat.le_of_lt_succ hj
      refine ⟨⟨by have := pow_pos hp.pos j; omega, ?_⟩, ?_⟩
      · calc p^j ≤ p^(a/2) := Nat.pow_le_pow_right hp.pos hj'
          _ ≤ p^a := Nat.pow_le_pow_right hp.pos (Nat.div_le_self a 2)
      · have h2 : (p^j)^2 = p^(2*j) := by rw [pow_two, ← pow_add]; ring_nf
        rw [h2]
        exact Nat.pow_dvd_pow p (by
          have hj' : j ≤ a/2 := Nat.le_of_lt_succ hj
          have h1 : a/2*2 ≤ a := Nat.div_mul_le_self a 2
          calc 2*j = j*2 := by ring
            _ ≤ a/2*2 := Nat.mul_le_mul_right 2 hj'
            _ ≤ a := h1)
  rw [hset, Finset.sum_image]
  · apply Finset.sum_congr rfl
    intro j hj
    rw [Finset.mem_range] at hj
    have h2 : (p^j)^2 = p^(2*j) := by rw [pow_two, ← pow_add]; ring_nf
    rw [h2, Nat.pow_div (x := p) (m := a) (n := 2*j) (by
      have hj' : j ≤ a/2 := Nat.le_of_lt_succ hj
      have h1 : a/2*2 ≤ a := Nat.div_mul_le_self a 2
      calc 2*j = j*2 := by ring
        _ ≤ a/2*2 := Nat.mul_le_mul_right 2 hj'
        _ ≤ a := h1) hp.pos]
  · intro j _ k _ hjk
    rcases lt_trichotomy j k with hlt | heq | hlt
    · exact absurd hjk (ne_of_lt (Nat.pow_lt_pow_right hp.one_lt hlt))
    · exact heq
    · exact absurd hjk.symm (ne_of_lt (Nat.pow_lt_pow_right hp.one_lt hlt))

lemma phi_pp_split (d p a : ℕ) (hp : p.Prime) :
    phi d (p^a) = (∑ j ∈ Finset.range (a/2), (rho d (p^(a - 2*j)) : ℤ))
      + (rho d (p^(a - 2*(a/2))) : ℤ) := by
  rw [phi_prime_pow d p a hp, Finset.sum_range_succ]

lemma psi_prime_pow (d p a : ℕ) (hp : p.Prime) :
    psi d (p^a) = ∑ i ∈ Finset.range (a+1), (chi d p)^i := by
  unfold psi
  rw [Nat.sum_divisors_prime_pow (k := a) (f := fun m => chi d m) hp]
  exact Finset.sum_congr rfl (fun i _ => chi_pow d p i)

/-! ## geometric sums for a square root of unity -/

lemma pow_two_mul (c : ℤ) (hc : c*c = 1) (b : ℕ) : c^(2*b) = 1 := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [show 2*(b+1) = 2*b + 2 from by ring, pow_add, ih, one_mul, pow_two]
    exact hc

lemma pow_two_mul_succ (c : ℤ) (hc : c*c = 1) (b : ℕ) : c^(2*b+1) = c := by
  rw [pow_succ, pow_two_mul c hc b, one_mul]

lemma geom_pair (c : ℤ) (hc : c*c = 1) (b : ℕ) :
    (∑ i ∈ Finset.range (2*b+1), c^i) = (b:ℤ)*(1+c) + 1 := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [show 2*(b+1)+1 = (2*b+1) + 1 + 1 from by ring, Finset.sum_range_succ,
      Finset.sum_range_succ, ih, pow_two_mul_succ c hc b]
    have h2 : c^(2*b+2) = 1 := by
      have h3 := pow_two_mul c hc (b+1)
      rwa [show 2*(b+1) = 2*b+2 from by ring] at h3
    rw [h2]
    push_cast
    ring

lemma geom_pair_succ (c : ℤ) (hc : c*c = 1) (b : ℕ) :
    (∑ i ∈ Finset.range (2*b+2), c^i) = ((b:ℤ)+1)*(1+c) := by
  rw [show 2*b+2 = (2*b+1) + 1 from by ring, Finset.sum_range_succ,
    geom_pair c hc b, pow_two_mul_succ c hc b]
  ring

/-! ## the prime power comparison -/

lemma phi_pp_unramified {d p a : ℕ} (hd : d % 8 = 3) (hp : p.Prime) (hpd : ¬ p ∣ d)
    (ha : 0 < a) :
    phi d (p^a) = ((a/2 : ℕ) : ℤ) * (1 + chi d p) + (if a % 2 = 0 then 1 else 1 + chi d p) := by
  rw [phi_pp_split d p a hp]
  have hconst : ∀ j ∈ Finset.range (a/2), (rho d (p^(a - 2*j)) : ℤ) = 1 + chi d p := by
    intro j hj
    rw [Finset.mem_range] at hj
    exact rho_prime_pow_any hd hp hpd (by omega)
  rw [Finset.sum_congr rfl hconst, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hpar : a - 2*(a/2) = a % 2 := by omega
  rw [hpar]
  rcases Nat.mod_two_eq_zero_or_one a with h | h
  · rw [h]
    simp [rho_one]
  · rw [h]
    have := rho_prime_pow_any hd hp hpd (k := 1) (by norm_num)
    simpa using this

lemma psi_pp_unramified {d p a : ℕ} (hd : d % 8 = 3) (hp : p.Prime) (hpd : ¬ p ∣ d)
    (ha : 0 < a) :
    psi d (p^a) = ((a/2 : ℕ) : ℤ) * (1 + chi d p) + (if a % 2 = 0 then 1 else 1 + chi d p) := by
  rw [psi_prime_pow d p a hp]
  have hc := chi_sq_one hp hpd
  rcases Nat.mod_two_eq_zero_or_one a with h | h
  · have hgoal : Finset.range (a+1) = Finset.range (2*(a/2)+1) := by
      congr 1
      omega
    rw [hgoal, geom_pair (chi d p) hc (a/2), if_pos h]
  · have hgoal : Finset.range (a+1) = Finset.range (2*(a/2)+2) := by
      congr 1
      omega
    rw [hgoal, geom_pair_succ (chi d p) hc (a/2), if_neg (by omega)]
    ring

lemma phi_pp_ramified {d p a : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3) (hp : p.Prime)
    (hpd : p ∣ d) (ha : 0 < a) : phi d (p^a) = 1 := by
  rw [phi_pp_split d p a hp]
  have hzero : ∀ j ∈ Finset.range (a/2), (rho d (p^(a - 2*j)) : ℤ) = 0 := by
    intro j hj
    rw [Finset.mem_range] at hj
    rw [rho_ramified_pow hsf hd hp hpd (by omega)]
    norm_num
  rw [Finset.sum_congr rfl hzero, Finset.sum_const, smul_zero, zero_add]
  have hpar : a - 2*(a/2) = a % 2 := by omega
  rw [hpar]
  rcases Nat.mod_two_eq_zero_or_one a with h | h
  · rw [h]; simp [rho_one]
  · rw [h]; simpa using rho_ramified hsf hd hp hpd

lemma psi_pp_ramified {d p a : ℕ} (hd : d % 8 = 3) (hp : p.Prime) (hpd : p ∣ d) :
    psi d (p^a) = 1 := by
  rw [psi_prime_pow d p a hp]
  have hc : chi d p = 0 := chi_zero_of_dvd hp (by omega) hpd
  rw [hc, Finset.sum_eq_single 0]
  · simp
  · intro i _ hne
    exact zero_pow hne
  · intro h0
    simp at h0

lemma phi_psi_prime_pow {d p a : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3) (hp : p.Prime) :
    phi d (p^a) = psi d (p^a) := by
  rcases eq_or_lt_of_le (Nat.zero_le a) with h | ha
  · subst h; simp [phi_one, psi_one]
  · by_cases hpd : p ∣ d
    · rw [phi_pp_ramified hsf hd hp hpd ha, psi_pp_ramified hd hp hpd]
    · exact (phi_pp_unramified hd hp hpd ha).trans (psi_pp_unramified hd hp hpd ha).symm

lemma phi_eq_psi {d : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3) (N : ℕ) :
    phi d N = psi d N := by
  have h := (ArithmeticFunction.IsMultiplicative.eq_iff_eq_on_prime_powers
    (f := ⟨phi d, phi_zero d⟩) (phi_isMult d) ⟨psi d, psi_zero d⟩ (psi_isMult d)).mpr
    (fun p i hp => phi_psi_prime_pow hsf hd hp)
  exact congrArg (fun f : ArithmeticFunction ℤ => f N) h

/-! ## the hyperbola reindexing -/

lemma sum_row (d X g : ℕ) (hg : 1 ≤ g) (hgX : g ≤ X) :
    (∑ m ∈ Finset.Icc 1 (X / g^2), (rho d m : ℤ)) =
      ∑ N ∈ (Finset.Icc 1 X).filter (fun N => g^2 ∣ N), (rho d (N / g^2) : ℤ) := by
  have hg0 : 0 < g^2 := by positivity
  refine Finset.sum_bij (s := Finset.Icc 1 (X / g^2))
    (t := (Finset.Icc 1 X).filter (fun N => g^2 ∣ N))
    (f := fun m => (rho d m : ℤ)) (g := fun N => (rho d (N / g^2) : ℤ))
    (fun m _ => g^2 * m) ?_ ?_ ?_ ?_
  · intro m hm
    rw [Finset.mem_Icc] at hm
    rw [Finset.mem_filter, Finset.mem_Icc]
    refine ⟨⟨by have := hm.1; nlinarith, ?_⟩, ⟨m, rfl⟩⟩
    have := (Nat.le_div_iff_mul_le hg0).mp hm.2
    rwa [mul_comm] at this
  · intro m1 _ m2 _ heq
    exact Nat.eq_of_mul_eq_mul_left hg0 heq
  · intro N hN
    rw [Finset.mem_filter, Finset.mem_Icc] at hN
    obtain ⟨⟨hN1, hN2⟩, c, hc⟩ := hN
    refine ⟨c, ?_, ?_⟩
    · rw [Finset.mem_Icc]
      refine ⟨?_, ?_⟩
      · rcases Nat.eq_zero_or_pos c with h0 | h0
        · rw [h0, mul_zero] at hc; omega
        · exact h0
      · rw [hc] at hN2
        exact (Nat.le_div_iff_mul_le hg0).mpr (by rwa [mul_comm] at hN2)
    · rw [hc]
  · intro m _
    rw [Nat.mul_div_cancel_left m hg0]

lemma roots_sum_eq (d X : ℕ) :
    (∑ g ∈ Finset.Icc 1 X, ∑ m ∈ Finset.Icc 1 (X / g^2), (rho d m : ℤ))
      = ∑ N ∈ Finset.Icc 1 X, phi d N := by
  classical
  have step1 : ∀ g ∈ Finset.Icc 1 X, (∑ m ∈ Finset.Icc 1 (X / g^2), (rho d m : ℤ))
      = ∑ N ∈ Finset.Icc 1 X, if g^2 ∣ N then (rho d (N / g^2) : ℤ) else 0 := by
    intro g hg
    rw [Finset.mem_Icc] at hg
    rw [sum_row d X g hg.1 hg.2, Finset.sum_filter]
  rw [Finset.sum_congr rfl step1, Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro N hN
  rw [Finset.mem_Icc] at hN
  have hfilt : (Finset.Icc 1 X).filter (fun g => g^2 ∣ N)
      = (Finset.Icc 1 N).filter (fun g => g^2 ∣ N) := by
    ext g
    simp only [Finset.mem_filter, Finset.mem_Icc]
    constructor
    · rintro ⟨⟨hg1, _⟩, hgd⟩
      have hg'' : g * g ∣ N := by rwa [pow_two] at hgd
      refine ⟨⟨hg1, Nat.le_of_dvd (by omega) ((dvd_mul_right g g).trans hg'')⟩, hgd⟩
    · rintro ⟨⟨hg1, hg2⟩, hgd⟩
      exact ⟨⟨hg1, le_trans hg2 hN.2⟩, hgd⟩
  rw [phi, ← Finset.sum_filter, hfilt]

/-! ## the archived theorem -/

theorem roots_card_eq_partialCoeff (d X : ℕ) (hsf : Squarefree d) (hd : d % 8 = 3) :
    ((A343099.RootDensity.roots d X).card : ℤ) =
      A343099.FiniteConvolution.partialCoeff (A343099.JacobiCharacter.chi d) X := by
  rw [A343099.RootDensity.roots_card_eq]
  push_cast
  unfold A343099.FiniteConvolution.partialCoeff A343099.FiniteConvolution.coeff
  change (∑ g ∈ Finset.Icc 1 X, ∑ m ∈ Finset.Icc 1 (X / g^2), (rho d m : ℤ))
    = ∑ N ∈ Finset.Icc 1 X, ∑ m ∈ N.divisors, A343099.JacobiCharacter.chi d m
  rw [roots_sum_eq]
  exact Finset.sum_congr rfl (fun N _ => phi_eq_psi hsf hd N)

end A343099.Recover
