import Audit
import A343099.Assembly
import A343099.Forms
import A343099.ComparisonLE
import A343099.StructuralOma
import A343099.StructuralComparison
import A343099.RepresentationBounds
import A343099.GaussFamilies
import A343099.Interior
import A343099.Lemma3Arithmetic
import A343099.Threshold
import A343099.GaussThreeSquare
import A343099.Tatuzawa
import A343099.ReductionBridge
import A343099.GaussComplementBasis
import A343099.Content
import A343099.Field3
import A343099.HalvedReduced
import A343099.Uniqueness
import A343099.BasisChange
import A343099.CompletionCriterion
import A343099.ExceptionCounts
import A343099.RootLift
import A343099.RootCardinality
import A343099.InteriorCount
import A343099.InteriorReduction
import A343099.InteriorWitnessReduction
import A343099.RepeatedBoundary
import A343099.NoPolynomialWitness
import A343099.RepeatedReflection
import A343099.GramWitness
import A343099.InteriorParity
import A343099.GramObstruction
import A343099.FrameObstruction
import A343099.TwoSquareWitness
import A343099.CountingReduction
import A343099.GaussPrimitiveExistence

/-! ## Soundness scan: every declaration in every project root namespace -/

#audit_scan A343099
#audit_scan A343099Audit
#audit_scan A343099Track
#audit_scan A343099Red
#audit_scan A343099TwoSquare
#audit_scan A343099S
#audit_scan A343099Rep
#audit_scan A343099B
#audit_scan OMA
#audit_scan ExceptionCounts
#audit_scan Tatuzawa
#audit_scan Mat
#audit_scan Bqf

/-! ## Module-level scan: every constant declared in an `A343099` / `OMA` module -/

#audit_mod_scan A343099
#audit_mod_scan OMA

/-! ## The final theorems, their hypotheses and axiom sets -/

#audit OMA.S_oeis_a343099.main_of_gauss_and_comparison
#audit OMA.S_oeis_a343099.main_of_gauss_and_reducedFormLowerBound
#audit OMA.S_oeis_a343099.main_of_classNumberComparison_of_chunkedFinite
#audit A343099.Interior.strictInteriorSplitPrimeForm
#audit A343099.Interior.exists_interior_form
#audit A343099.OneSidedGauss
#audit A343099Audit.OneSidedGauss
#audit A343099.BadSquarefreeClassNumberComparison
#audit A343099.ReducedFormLowerBound

/-! ## Are the two hypotheses discharged anywhere in the development? -/

#audit_hyp OMA.S_oeis_a343099.main_of_gauss_and_comparison
#audit_discharge OMA.S_oeis_a343099.main_of_gauss_and_comparison A343099
#audit_discharge OMA.S_oeis_a343099.main_of_gauss_and_comparison A343099Audit
#audit_discharge OMA.S_oeis_a343099.main_of_gauss_and_reducedFormLowerBound A343099

/-! ## The inputs are not vacuous: computed values of the two counting functions -/

#eval (A343099.hPrim 3, A343099.r3prim 3)
#eval (A343099.hPrim 11, A343099.r3prim 11)
#eval (A343099.hPrim 19, A343099.r3prim 19)
#eval (A343099.hPrim 43, A343099.r3prim 43)

#eval (A343099.hPrim 35, A343099.r3prim 35)
#eval (A343099.hPrim 27, A343099.r3prim 27)
