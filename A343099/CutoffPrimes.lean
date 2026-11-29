import A343099.Defs

namespace A343099

/-- Product of a list bounded below by a power of a common lower bound. -/
lemma pow_length_le_prod {c : ℕ} : ∀ {l : List ℕ}, (∀ p ∈ l, c ≤ p) →
    c ^ l.length ≤ l.prod
  | [], _ => by simp
  | a :: l, h => by
    have ht : c ^ l.length ≤ l.prod := pow_length_le_prod (fun p hp ↦ h p (by simp [hp]))
    simpa [pow_succ, Nat.mul_comm] using Nat.mul_le_mul ht (h a (by simp))

lemma no_prime_allowed_between_3_11 {p : ℕ} (hp : p.Prime)
    (hm : p % 8 = 1 ∨ p % 8 = 3) (hlo : 3 < p) (hhi : p < 11) : False := by
  interval_cases p <;> norm_num at *

lemma no_prime_allowed_between_11_17 {p : ℕ} (hp : p.Prime)
    (hm : p % 8 = 1 ∨ p % 8 = 3) (hlo : 11 < p) (hhi : p < 17) : False := by
  interval_cases p <;> norm_num at *

lemma no_prime_allowed_between_17_19 {p : ℕ} (hp : p.Prime)
    (hm : p % 8 = 1 ∨ p % 8 = 3) (hlo : 17 < p) (hhi : p < 19) : False := by
  interval_cases p <;> norm_num at *

lemma no_prime_allowed_between_19_41 {p : ℕ} (hp : p.Prime)
    (hm : p % 8 = 1 ∨ p % 8 = 3) (hlo : 19 < p) (hhi : p < 41) : False := by
  interval_cases p <;> norm_num at *

lemma no_prime_allowed_between_41_43 {p : ℕ} (hp : p.Prime)
    (hm : p % 8 = 1 ∨ p % 8 = 3) (hlo : 41 < p) (hhi : p < 43) : False := by
  interval_cases p <;> norm_num at *

lemma no_prime_allowed_between_43_59 {p : ℕ} (hp : p.Prime)
    (hm : p % 8 = 1 ∨ p % 8 = 3) (hlo : 43 < p) (hhi : p < 59) : False := by
  interval_cases p <;> norm_num at *

/-- A sorted list of at least seven distinct primes supported in `1,3 mod 8`
has the exact product bound needed in the large-prime-support branch. -/
lemma oneBillion_mul_59_pow_lt_prod_of_sorted_primes {l : List ℕ}
    (hlen : 7 ≤ l.length) (hsort : l.SortedLT)
    (hprime : ∀ p ∈ l, p.Prime) (hallowed : ∀ p ∈ l, p % 8 = 1 ∨ p % 8 = 3) :
    1000000000 * 59 ^ (l.length - 7) < l.prod := by
  rcases l with _ | ⟨a, _ | ⟨b, _ | ⟨c, _ | ⟨d, _ | ⟨e, _ | ⟨f, _ | ⟨g, rest⟩⟩⟩⟩⟩⟩⟩
  all_goals simp at hlen
  have ha : 3 ≤ a := by
    have hp := hprime a (by simp)
    have hm := hallowed a (by simp)
    have := hp.two_le
    omega
  have hsa := List.sortedLT_cons.mp hsort
  have hab : a < b := hsa.1 b (by simp)
  have hb : 11 ≤ b := by
    by_contra hn
    exact no_prime_allowed_between_3_11 (hprime b (by simp))
      (hallowed b (by simp)) (lt_of_le_of_lt ha hab) (by omega)
  have hsb := List.sortedLT_cons.mp hsa.2
  have hbc : b < c := hsb.1 c (by simp)
  have hc : 17 ≤ c := by
    by_contra hn
    exact no_prime_allowed_between_11_17 (hprime c (by simp))
      (hallowed c (by simp)) (lt_of_le_of_lt hb hbc) (by omega)
  have hsc := List.sortedLT_cons.mp hsb.2
  have hcd : c < d := hsc.1 d (by simp)
  have hdd : 19 ≤ d := by
    by_contra hn
    exact no_prime_allowed_between_17_19 (hprime d (by simp))
      (hallowed d (by simp)) (lt_of_le_of_lt hc hcd) (by omega)
  have hsd := List.sortedLT_cons.mp hsc.2
  have hde : d < e := hsd.1 e (by simp)
  have he : 41 ≤ e := by
    by_contra hn
    exact no_prime_allowed_between_19_41 (hprime e (by simp))
      (hallowed e (by simp)) (lt_of_le_of_lt hdd hde) (by omega)
  have hse := List.sortedLT_cons.mp hsd.2
  have hef : e < f := hse.1 f (by simp)
  have hf : 43 ≤ f := by
    by_contra hn
    exact no_prime_allowed_between_41_43 (hprime f (by simp))
      (hallowed f (by simp)) (lt_of_le_of_lt he hef) (by omega)
  have hsf := List.sortedLT_cons.mp hse.2
  have hfg : f < g := hsf.1 g (by simp)
  have hg : 59 ≤ g := by
    by_contra hn
    exact no_prime_allowed_between_43_59 (hprime g (by simp))
      (hallowed g (by simp)) (lt_of_le_of_lt hf hfg) (by omega)
  have hsg := List.sortedLT_cons.mp hsf.2
  have hrest : 59 ^ rest.length ≤ rest.prod := by
    apply pow_length_le_prod
    intro p hp
    exact (show 59 < p from lt_of_le_of_lt hg (hsg.1 p hp)).le
  have hprefix : 1000000000 < a * b * c * d * e * f * g := by
    calc
      1000000000 < 3 * 11 * 17 * 19 * 41 * 43 * 59 := by norm_num
      _ ≤ a * b * c * d * e * f * g := by gcongr
  have hmul := (Nat.mul_lt_mul_right (pow_pos (by norm_num : 0 < 59) rest.length)).2 hprefix
  have hfinal : 1000000000 * 59 ^ rest.length < a * b * c * d * e * f * g * rest.prod := by
    calc
      1000000000 * 59 ^ rest.length < (a * b * c * d * e * f * g) * 59 ^ rest.length := hmul
      _ ≤ (a * b * c * d * e * f * g) * rest.prod := by gcongr
  have hlength : ([a, b, c, d, e, f, g] ++ rest).length - 7 = rest.length := by
    simp
  change 1000000000 * 59 ^ (([a, b, c, d, e, f, g] ++ rest).length - 7) <
    ([a, b, c, d, e, f, g] ++ rest).prod
  rw [hlength]
  simpa [List.prod_append, mul_assoc] using hfinal

/-- The permitted-prime product lower bound for an arbitrary bad integer. -/
lemma oneBillion_mul_59_pow_lt_primeFactors_prod_of_bad {d : ℕ}
    (hsupport : PrimeSupportObstruction) (hbad : Bad d)
    (hk : 7 ≤ d.primeFactors.card) :
    1000000000 * 59 ^ (d.primeFactors.card - 7) < ∏ p ∈ d.primeFactors, p := by
  let l := d.primeFactors.sort
  have hlen : 7 ≤ l.length := by simpa [l] using hk
  have hprime : ∀ p ∈ l, p.Prime := by
    intro p hp
    have hp' : p ∈ d.primeFactors := by simpa [l] using hp
    exact Nat.prime_of_mem_primeFactors hp'
  have hallowed : ∀ p ∈ l, p % 8 = 1 ∨ p % 8 = 3 := by
    intro p hp
    have hp' : p ∈ d.primeFactors := by simpa [l] using hp
    exact hsupport hbad (Nat.prime_of_mem_primeFactors hp') (Nat.dvd_of_mem_primeFactors hp')
  have hsort : l.SortedLT := by
    exact Finset.sortedLT_sort d.primeFactors
  have hbound := oneBillion_mul_59_pow_lt_prod_of_sorted_primes hlen hsort hprime hallowed
  have hprod : l.prod = ∏ p ∈ d.primeFactors, p := by
    dsimp [l]
    rw [← Multiset.prod_coe, Finset.sort_eq]
    change d.primeFactors.val.prod = (d.primeFactors.val.map fun p : ℕ ↦ p).prod
    rw [Multiset.map_id']
  rw [hprod] at hbound
  simpa only [l, Finset.length_sort] using hbound

end A343099
