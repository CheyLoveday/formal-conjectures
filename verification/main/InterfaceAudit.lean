import BadCoreSeed
import RootPairLower

/-!
The main development uses its own `A343099.Bad`. This is a separate audit
from `verification/native/InterfaceAudit.lean`: the native candidate has a
same-named but non-identical declaration and the two environments must not be
merged. `RootPairLower` proves the literal archive comparisons explicitly.
-/

#print axioms A343099.SeedAudit.seed_of_bad
#print axioms A343099.SeedAudit.support_of_bad
#print axioms A343099.RootLower.nCount_eq_two_pow
#print axioms A343099.RootLower.archiveH_eq_hPrim
#print axioms A343099.RootLower.r3All_eq_r3prim
#print axioms A343099.RootLower.archiveGauss_of_oneSidedGauss
