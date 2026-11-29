import A343099.H2Reconstruction

namespace A343099.Audit

open A343099H2

theorem reconstructedCutoff (hmin : MinimalCount) (hdensity : FormDensity)
    (habel : AbelLower) (hsign : CandidateSign) (hzeta : ZetaSign) : H2 :=
  h2_from_leaves hmin hdensity habel hsign hzeta

theorem powerBound (d hcount : ℕ) (u ell F : ℝ)
    (hd : 100000000 ≤ d) (hu : 0 < u) (hud : u^64 = (d : ℝ))
    (hclass : ell * u^32 = Real.pi * (hcount : ℝ))
    (hcomparison : 1 - 1/u^93 - (9/4 : ℝ)*(31/15)/u^13 -
      31*ell*u^3 ≤ F) (hF : F ≤ 0) :
    d^29 < (112*hcount)^64 :=
  power_bound_of_sign d hcount u ell F hd hu hud hclass hcomparison hF

theorem negativeSign (hmin : MinimalCount)
    (hdensity : FormDensity) (habel : AbelLower) (hzeta : ZetaSign)
    (d : ℕ) (hsf : Squarefree d) (hmod : d % 8 = 3)
    (hbad : ¬ Rep d) (hsupp : Support d) (hlarge : 100000000 ≤ d) :
    Lreal d (31/32) < 0 :=
  large_bad_negative hmin hdensity habel hzeta d hsf hmod hbad hsupp hlarge

end A343099.Audit
