import A343099.RealAbelBridge

namespace A343099.Audit

theorem sameIntegral (d : ℕ) (s : ℝ) :
    A343099RealAbel.Lreal d s = A343099H2.Lreal d s :=
  real_abel_Lreal_eq d s

theorem realOnlyPowerBound (d hcount : ℕ) (u : ℝ) (hsf : Squarefree d)
    (hmod : d % 8 = 3) (hd : 100000000 ≤ d) (hu : 0 < u) (hud : u^64 = (d : ℝ))
    (hclass : A343099H2.Lreal d 1 * u^32 = Real.pi * (hcount : ℝ))
    (habel : A343099RealAbel.RealAbelLower)
    (hL : 0 ≤ A343099H2.Lreal d (31/32)) :
    d^29 < (112*hcount)^64 :=
  real_abel_power_bound d hcount u hsf hmod hd hu hud hclass habel hL

end A343099.Audit
