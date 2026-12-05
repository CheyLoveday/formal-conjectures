import A343099.RepresentationPatterns

namespace A343099.ExceptionalArithmetic

/-- An Rset witness avoids all equal coordinates when `3 < n`. At `n = 3`
there is only the special primitive triple `(1,1,1)`, not an exactly-two-equal
root type. -/
lemma coprime_ne_of_three_lt {n a b : ℕ} (hn : 3 < n)
    (hcop : a.Coprime b) (heq : 2 * a ^ 2 + b ^ 2 = n) : a ≠ b := by
  intro hab
  have hcop' : Nat.gcd a a = 1 := by simpa only [hab] using hcop
  have hone : a = 1 := Nat.gcd_self a ▸ hcop'
  have hs : 3 * a ^ 2 = n := by nlinarith [heq]
  rw [hone] at hs
  norm_num at hs
  omega

#print axioms A343099.ExceptionalArithmetic.coprime_ne_of_three_lt

end A343099.ExceptionalArithmetic
