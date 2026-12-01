import SubOneContinuation

namespace A343099.SubOneContinuation

open Filter Set
open scoped Topology
open A343099.JacobiCharacter (complexCharacter complexCharacter_ne_one)
open A343099.JacobiAbel (Lreal)

/-- The native real Abel value has a real derivative at every positive real point.
Its value is the real part of the complex derivative of the continued Dirichlet
`L`-function. -/
theorem hasDerivAt_Lreal_of_pos (d : ℕ) [NeZero d] (hd : d % 8 = 3) {s : ℝ}
    (hs : 0 < s) :
    HasDerivAt (Lreal d)
      (deriv (complexCharacter d).LFunction (s : ℂ)).re s := by
  have hcomplex : HasDerivAt
      (fun x : ℝ => ((complexCharacter d).LFunction (x : ℂ)).re)
      (deriv (complexCharacter d).LFunction (s : ℂ)).re s :=
    (DirichletCharacter.differentiable_LFunction
      (complexCharacter_ne_one d hd) (s : ℂ)).hasDerivAt.real_of_complex
  refine hcomplex.congr_of_eventuallyEq ?_
  filter_upwards [isOpen_Ioi.mem_nhds hs] with x hx
  exact Lreal_eq_LFunction_re_of_pos d hd hx

/-- Real differentiability of the actual native `Lreal`, on the positive axis. -/
theorem differentiableAt_Lreal_of_pos (d : ℕ) [NeZero d] (hd : d % 8 = 3) {s : ℝ}
    (hs : 0 < s) : DifferentiableAt ℝ (Lreal d) s :=
  (hasDerivAt_Lreal_of_pos d hd hs).differentiableAt

/-- Same result without a separate `NeZero d` premise: `d % 8 = 3` supplies it. -/
theorem differentiableAt_Lreal_of_pos' (d : ℕ) (hd : d % 8 = 3) {s : ℝ}
    (hs : 0 < s) : DifferentiableAt ℝ (Lreal d) s := by
  haveI : NeZero d := ⟨by omega⟩
  exact differentiableAt_Lreal_of_pos d hd hs

/-- The native real Abel value is real-differentiable throughout `(0,∞)`. -/
theorem differentiableOn_Lreal_Ioi (d : ℕ) (hd : d % 8 = 3) :
    DifferentiableOn ℝ (Lreal d) (Set.Ioi (0 : ℝ)) := by
  intro s hs
  exact (differentiableAt_Lreal_of_pos' d hd hs).differentiableWithinAt

#print axioms hasDerivAt_Lreal_of_pos
#print axioms differentiableAt_Lreal_of_pos
#print axioms differentiableAt_Lreal_of_pos'
#print axioms differentiableOn_Lreal_Ioi

end A343099.SubOneContinuation
