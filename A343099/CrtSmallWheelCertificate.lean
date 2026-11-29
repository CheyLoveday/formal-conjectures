import A343099.CrtSieveSmallWheel

/-!
# Incomplete computational benchmark

This file is not an accepted certificate and is not imported by the main
reduction. Full evaluation of the theorem below was killed at the VM's memory
limit (233.92 seconds, 12.60 GB peak RSS), including an attempt with no other
Lean processes running.
-/

namespace A343099

set_option maxRecDepth 10000000 in
set_option maxHeartbeats 0 in
theorem kernelSmallWheelSieveEquation : KernelSmallWheelSieveEquation := by
  unfold KernelSmallWheelSieveEquation
  decide

end A343099
