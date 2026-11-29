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

namespace A343099

/-- Fully expanded form of the upstream Lean conclusion. -/
theorem a343099_of_obstructions
    (hsupport : PrimeSupportObstruction) (hsplit : SmallSplitPrimeObstruction)
    (hcores : SquarefreeCoreClassification) {n : ℕ} :
    (n % 8 = 3 ∧ ¬ ∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
      n ∈ [3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627] := by
  change Bad n ↔ n ∈ exceptions
  exact bad_iff_mem_exceptions_of_obstructions hsupport hsplit hcores

/-- Four-input version aligned with the formalization handover: the two
structural obstructions, the analytic cutoff, and the finite sieve. -/
theorem a343099_of_cutoff_and_sieve
    (hsupport : PrimeSupportObstruction) (hsplit : SmallSplitPrimeObstruction)
    (hcutoff : SquarefreeCoreCutoff) (hsieve : FiniteCoreSieve) {n : ℕ} :
    (n % 8 = 3 ∧ ¬ ∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
      n ∈ [3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627] :=
  bad_iff_mem_exceptions_of_cutoff_and_sieve hsupport hsplit hcutoff hsieve

#print axioms A343099.representable_mod_eight
#print axioms A343099.bad_squarefree_descent
#print axioms A343099.bad_of_mem_exceptions
#print axioms A343099.mem_exceptions_of_bad_core_multiplier
#print axioms A343099.a343099_of_obstructions
#print axioms A343099.a343099_of_cutoff_and_sieve
#print axioms A343099.finiteCoreSieve_of_kernelSieveEquation
#print axioms OMA.S_oeis_a343099.main_of_cutoff_and_sieve
#print axioms OMA.S_oeis_a343099.main_of_cutoff_and_kernel_sieve
#print axioms A343099.squarefreeCoreCutoff_of_classNumberComparison
#print axioms OMA.S_oeis_a343099.main_of_classNumberComparison
#print axioms OMA.S_oeis_a343099.main_of_classNumberComparison_and_compressedSieve
#print axioms A343099.finite_core_sieve_chunked
#print axioms OMA.S_oeis_a343099.main_of_classNumberComparison_of_chunkedFinite
#print axioms A343099.factor_discriminant
#print axioms A343099.factor_primitive
#print axioms A343099.factor_reduced
#print axioms A343099.factor_inj
#print axioms A343099.bad_iff_mem_exceptions_of_structural_interface
#print axioms A343099.repeatedCoordinateCount
#print axioms A343099.boundaryFormLowerBound
#print axioms A343099.rootPairCountBound
#print axioms A343099.hPrim_pos_of_three_mod_eight
#print axioms A343099.primeSupport_of_interface
#print axioms OMA.S_oeis_a343099.main_of_structural_interface
#print axioms A343099.squarefreeCoreCutoff_of_le_comparison
#print axioms A343099.comparisonLE_of_effectiveReducedFormLowerBound
#print axioms A343099.comparison_of_reducedFormLowerBound
#print axioms OMA.S_oeis_a343099.main_of_reducedFormLowerBound
#print axioms A343099.Interior.strictInteriorSplitPrimeForm
#print axioms OMA.S_oeis_a343099.main_of_gauss_and_comparison
#print axioms OMA.S_oeis_a343099.main_of_gauss_and_reducedFormLowerBound
#print axioms A343099.not_pairwise_distinct_squares_of_bad
#print axioms A343099.r3prim_le_six_mul_pairForm_of_bad
#print axioms A343099Audit.abs_not_all_equal
#print axioms A343099Audit.famSet_card
#print axioms A343099.oneSidedGauss_of_gaussFormSelection

#print axioms A343099B.cutoff_small_gen
#print axioms A343099.halved_form_disc
#print axioms A343099.Tatuzawa.comparison_of_tatuzawa
#print axioms A343099Red.exists_reduced_of_posDef
#print axioms A343099Red.reducedPrimFormTriples_complete
#print axioms A343099.GaussBasis.exists_normalized_complement_basis
#print axioms A343099.GaussBasis.exists_normalized_basis_halved_form
#print axioms A343099Red.content_act_eq
#print axioms A343099.Field3.no_isotropic_plane
#print axioms A343099.HalvedContent.halved_content_eq_one
#print axioms A343099.HalvedContent.exists_reduced_halved_primitive
#print axioms A343099Red.reducedUnique_holds
#print axioms A343099Red.fst_le_q
#print axioms A343099Red.eq_of_mem_reducedPrimFormTriples
#print axioms A343099.BasisChange.proper_class_well_defined
#print axioms A343099.BasisChange.not_surjective_at_51
#print axioms A343099.GaussBasis.completion_of_two_sq
#print axioms A343099.GaussBasis.no_two_sq_35
#print axioms A343099.ExceptionCounts.hPrim_eq_nCount_of_mem_exceptions
#print axioms A343099.ExceptionCounts.hPrim_values
#print axioms A343099.ExceptionCounts.nCount_values
#print axioms A343099Red.root_form_reduces
#print axioms A343099Red.exists_coprime_solution
#print axioms A343099Track.root_tracking
#print axioms A343099Track.exists_rep_with_root
#print axioms A343099Track.card_rootReps_eq_nCount
#print axioms A343099Track.two_mul_nCount_eq_card_rootSet
#print axioms A343099Track.nCount_pos_iff_exists_root
#print axioms A343099Track.primeSupport_of_nCount_pos
#print axioms A343099Track.primeSupport_of_three_squares
#print axioms A343099Track.target_iff_eq_pow
#print axioms A343099.Ambig.exists_factorPair_of_ambig
#print axioms A343099.Ambig.card_ambig
#print axioms A343099.AmbigCount.factorPairs_card
#print axioms A343099.Final.hPrim_eq_pow_add_interior
#print axioms A343099.Final.target_iff_no_interior
#print axioms A343099.BadUpper.interior_card_zero_of_bad
#print axioms A343099.BadUpper.target_of_interior_witness
#print axioms A343099.InteriorWitness.interiorRepWitness_iff_badClassNumberMaximal
#print axioms A343099.InteriorWitness.halved_two_equal
#print axioms A343099.InteriorWitness.exists_boundary_of_two_equal
#print axioms A343099.InteriorWitness.not_strictInt_of_two_equal
#print axioms A343099.InteriorWitness.no_piecewise_polynomial_identity
#print axioms A343099Rep.not_strictInt_of_mirror
#print axioms A343099Rep.not_strictInt_of_repeated
#print axioms A343099Rep.ambig_of_repeated
#print axioms A343099Rep.distinct_of_strictInt
#print axioms A343099Rep.interiorRepWitness_of_classRealization
#print axioms A343099Rep.interiorRepWitness_iff_target
#print axioms A343099.Distinct.no_norm_two_orthogonal
#print axioms A343099.Distinct.hasRepeat_iff_represents_one
#print axioms A343099.Distinct.witness_of_primitive_cross
#print axioms A343099.Distinct.exists_form_represents_one_of_repeat
#print axioms A343099.Distinct.witness_59
#print axioms A343099.Audit.interior_filter_card_even
#print axioms A343099.Audit.no_gram_pair_219
#print axioms A343099.Refute.no_primitiveFrame_of_mod3
#print axioms A343099.Refute.no_primitiveFrame_171
#print axioms A343099TwoSquare.witnessExists_iff_twoSqData
#print axioms A343099TwoSquare.witnessExists_iff_distinct
#print axioms A343099TwoSquare.not_two_sq_77
#print axioms A343099TwoSquare.not_two_sq_57
#print axioms A343099.Count.r3prim_le_eight_mul_Pos
#print axioms A343099.Count.pos_card_le
#print axioms A343099.Count.r3prim_le_count
#print axioms A343099.Count.hPrim_le_two_mul
#print axioms A343099.Count.hPrim_le_pow_of_bad
#print axioms A343099.GaussPrimary.twentyfour_le_r3prim_of_primitive_rep
#print axioms A343099.GaussPrimary.twentyfour_le_r3prim_of_primitiveExistence

end A343099

