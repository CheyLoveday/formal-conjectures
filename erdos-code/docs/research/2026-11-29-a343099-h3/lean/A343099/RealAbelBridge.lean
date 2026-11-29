import A343099.RealAbelSign
import A343099.H2Reconstruction

namespace A343099

/-- The real-only reconstruction uses the existing H2 character integral. -/
theorem real_abel_Lreal_eq (d : ℕ) (s : ℝ) :
    A343099RealAbel.Lreal d s = A343099H2.Lreal d s := rfl

/-- The real-only sign assembly supplies the input to the checked power bound. -/
theorem real_abel_power_bound (d hcount : ℕ) (u : ℝ) (hsf : Squarefree d)
    (hmod : d % 8 = 3) (hd : 100000000 ≤ d) (hu : 0 < u) (hud : u^64 = (d : ℝ))
    (hclass : A343099H2.Lreal d 1 * u^32 = Real.pi * (hcount : ℝ))
    (habel : A343099RealAbel.RealAbelLower)
    (hL : 0 ≤ A343099H2.Lreal d (31/32)) :
    d^29 < (112*hcount)^64 := by
  have hcomparison := habel d hsf hmod hd u hu hud
  rw [real_abel_Lreal_eq] at hcomparison
  have hproduct := A343099RealAbel.regularized_nonpos d (31/32)
    (by norm_num) (by norm_num) (by simpa only [real_abel_Lreal_eq] using hL)
  exact A343099H2.power_bound_of_sign d hcount u (A343099H2.Lreal d 1) _
    hd hu hud hclass hcomparison hproduct

end A343099
