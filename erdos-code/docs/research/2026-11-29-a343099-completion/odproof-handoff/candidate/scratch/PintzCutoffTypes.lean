import PintzCutoff

namespace A343099.ExpectedPintz

theorem scalar (d h m : ℕ) (ell : ℝ)
    (size : 100000000 * 8 ^ m ≤ d) (count : h ≤ 32 * 2 ^ m)
    (lower : 1 / (2 * (Real.log (d : ℝ) + 16)) ≤ ell)
    (density : ell * Real.sqrt (d : ℝ) ≤ (18 / 5) * (h : ℝ)) :
    d < 100000000 :=
  A343099.PintzCutoff.lt_cutoff d h m ell size count lower density

end A343099.ExpectedPintz
