LEAN ?= lean
export LEAN_PATH := $(CURDIR):$(LEAN_PATH)

CHUNK_MODULES := $(patsubst %.lean,%.olean,$(wildcard A343099/Chunks/Chunk*.lean))

OLEANS := A343099/Defs.olean A343099/Basic.olean A343099/Finite.olean \
  A343099/Closure.olean A343099/CutoffPrimes.olean A343099/CutoffReal.olean \
  A343099/Sieve.olean A343099/SieveCompletion.olean A343099/CrtSieve.olean \
  A343099/CrtSieveCompressed.olean A343099/CrtSieveSmallWheel.olean \
  A343099/Oma.olean A343099/ChunkLow.olean A343099/ChunkAll.olean \
  A343099/Assembly.olean A343099/Forms.olean A343099/ComparisonLE.olean \
  A343099/StructuralOma.olean A343099/StructuralComparison.olean \
  A343099/ClassicalLowerBound.olean A343099/GaussFamilies.olean \
  A343099/Interior.olean A343099/Lemma3Arithmetic.olean \
  A343099/Threshold.olean A343099/GaussThreeSquare.olean \
  A343099/Tatuzawa.olean A343099/ReductionBridge.olean \
  A343099/GaussComplementBasis.olean A343099/Content.olean A343099/Field3.olean \
  A343099/HalvedReduced.olean A343099/Uniqueness.olean \
  A343099/BasisChange.olean A343099/CompletionCriterion.olean \
  A343099/ExceptionCounts.olean A343099/RepresentationBounds.olean \
  A343099/RootLift.olean A343099/RootCardinality.olean \
  A343099/AmbiguousForms.olean A343099/FactorPairCount.olean \
  A343099/InteriorCount.olean A343099/InteriorReduction.olean \
  A343099/InteriorWitnessReduction.olean A343099/RepeatedBoundary.olean \
  A343099/NoPolynomialWitness.olean A343099/RepeatedReflection.olean \
  A343099/GramWitness.olean A343099/InteriorParity.olean \
  A343099/GramObstruction.olean A343099/FrameObstruction.olean \
  A343099/TwoSquareWitness.olean A343099/RepresentationSigns.olean \
  A343099/RepresentationPatterns.olean A343099/CountingReduction.olean \
  A343099/GaussPrimitiveExistence.olean


.PHONY: all check
all: check
check: $(OLEANS)
	$(LEAN) A343099.lean

A343099/Orbit.olean: A343099/Orbit.lean A343099/Defs.olean
	$(LEAN) -o $@ $<
A343099/BoundaryLower.olean: A343099/BoundaryLower.lean A343099/Defs.olean
	$(LEAN) -o $@ $<
A343099/RootPair.olean: A343099/RootPair.lean A343099/Basic.olean
	$(LEAN) -o $@ $<
A343099/Forms.olean: A343099/Forms.lean A343099/Defs.olean
	$(LEAN) -o $@ $<
A343099/ComparisonLE.olean: A343099/ComparisonLE.lean A343099/CutoffReal.olean A343099/Closure.olean
	$(LEAN) -o $@ $<
A343099/Structural.olean: A343099/Structural.lean A343099/ChunkAll.olean A343099/CutoffReal.olean A343099/Orbit.olean A343099/BoundaryLower.olean A343099/RootPair.olean
	$(LEAN) -o $@ $<
A343099/ClassicalLowerBound.olean: A343099/ClassicalLowerBound.lean A343099/StructuralComparison.olean
	$(LEAN) -o $@ $<
A343099/StructuralOma.olean: A343099/StructuralOma.lean A343099/Structural.olean A343099/Oma.olean A343099/ClassicalLowerBound.olean
	$(LEAN) -o $@ $<

A343099/Threshold.olean: A343099/Threshold.lean
	$(LEAN) -o $@ $<
A343099/GaussThreeSquare.olean: A343099/GaussThreeSquare.lean A343099/StructuralComparison.olean A343099/ThreeSquares.olean A343099/Orbit.olean
	$(LEAN) -o $@ $<
A343099/Tatuzawa.olean: A343099/Tatuzawa.lean A343099/Interior.olean
	$(LEAN) -o $@ $<
A343099/Reduction.olean: A343099/Reduction.lean
	$(LEAN) -o $@ $<
A343099/ReductionBridge.olean: A343099/ReductionBridge.lean A343099/Reduction.olean A343099/Structural.olean
	$(LEAN) -o $@ $<
A343099/GaussComplementBasis.olean: A343099/GaussComplementBasis.lean A343099/ThreeSquares.olean
	$(LEAN) -o $@ $<
A343099/HalvedContent.olean: A343099/HalvedContent.lean A343099/GaussComplementBasis.olean A343099/Field3.olean A343099/Content.olean
	$(LEAN) -o $@ $<
A343099/HalvedReduced.olean: A343099/HalvedReduced.lean A343099/HalvedContent.olean A343099/ReductionBridge.olean
	$(LEAN) -o $@ $<
A343099/Uniqueness.olean: A343099/Uniqueness.lean A343099/Structural.olean A343099/Reduction.olean
	$(LEAN) -o $@ $<
A343099/BasisChange.olean: A343099/BasisChange.lean A343099/Uniqueness.olean A343099/HalvedReduced.olean
	$(LEAN) -o $@ $<
A343099/CompletionCriterion.olean: A343099/CompletionCriterion.lean A343099/GaussComplementBasis.olean
	$(LEAN) -o $@ $<
A343099/Content.olean: A343099/Content.lean A343099/Reduction.olean
	$(LEAN) -o $@ $<
A343099/Field3.olean: A343099/Field3.lean
	$(LEAN) -o $@ $<
A343099/Lemma3Arithmetic.olean: A343099/Lemma3Arithmetic.lean A343099/ClassicalLowerBound.olean
	$(LEAN) -o $@ $<
A343099/GaussFamilies.olean: A343099/GaussFamilies.lean A343099/Structural.olean
	$(LEAN) -o $@ $<
A343099/Interior.olean: A343099/Interior.lean A343099/StructuralOma.olean
	$(LEAN) -o $@ $<
A343099/StructuralComparison.olean: A343099/StructuralComparison.lean A343099/Structural.olean A343099/ComparisonLE.olean
	$(LEAN) -o $@ $<
A343099/ThreeSquares.olean: A343099/ThreeSquares.lean A343099/Structural.olean
	$(LEAN) -o $@ $<
A343099/CoincidenceCount.olean: A343099/CoincidenceCount.lean
	$(LEAN) -o $@ $<
A343099/RepresentationBounds.olean: A343099/RepresentationBounds.lean A343099/CoincidenceCount.olean A343099/ThreeSquares.olean
	$(LEAN) -o $@ $<
A343099/ExceptionCounts.olean: A343099/ExceptionCounts.lean A343099/Structural.olean
	$(LEAN) -o $@ $<
A343099/RootLift.olean: A343099/RootLift.lean A343099/Uniqueness.olean
	$(LEAN) -o $@ $<
A343099/RootCardinality.olean: A343099/RootCardinality.lean A343099/RootLift.olean A343099/ThreeSquares.olean
	$(LEAN) -o $@ $<
A343099/AmbiguousForms.olean: A343099/AmbiguousForms.lean A343099/Structural.olean
	$(LEAN) -o $@ $<
A343099/FactorPairCount.olean: A343099/FactorPairCount.lean A343099/Structural.olean
	$(LEAN) -o $@ $<
A343099/InteriorCount.olean: A343099/InteriorCount.lean A343099/AmbiguousForms.olean A343099/FactorPairCount.olean
	$(LEAN) -o $@ $<
A343099/InteriorReduction.olean: A343099/InteriorReduction.lean A343099/InteriorCount.olean
	$(LEAN) -o $@ $<
A343099/InteriorWitnessReduction.olean: A343099/InteriorWitnessReduction.lean A343099/InteriorReduction.olean A343099/BoundaryLower.olean
	$(LEAN) -o $@ $<
A343099/RepeatedBoundary.olean: A343099/RepeatedBoundary.lean A343099/HalvedReduced.olean A343099/Uniqueness.olean A343099/BasisChange.olean A343099/InteriorReduction.olean
	$(LEAN) -o $@ $<
A343099/NoPolynomialWitness.olean: A343099/NoPolynomialWitness.lean A343099/HalvedReduced.olean A343099/Uniqueness.olean A343099/InteriorReduction.olean
	$(LEAN) -o $@ $<
A343099/RepeatedReflection.olean: A343099/RepeatedReflection.lean A343099/AmbiguousForms.olean A343099/BasisChange.olean A343099/HalvedReduced.olean A343099/InteriorReduction.olean A343099/StructuralComparison.olean
	$(LEAN) -o $@ $<
A343099/GramWitness.olean: A343099/GramWitness.lean A343099/InteriorReduction.olean A343099/Uniqueness.olean A343099/ThreeSquares.olean A343099/ReductionBridge.olean A343099/GaussComplementBasis.olean
	$(LEAN) -o $@ $<
A343099/InteriorParity.olean: A343099/InteriorParity.lean A343099/BoundaryLower.olean A343099/AmbiguousForms.olean
	$(LEAN) -o $@ $<
A343099/GramObstruction.olean: A343099/GramObstruction.lean A343099/BoundaryLower.olean A343099/AmbiguousForms.olean
	$(LEAN) -o $@ $<
A343099/FrameObstruction.olean: A343099/FrameObstruction.lean A343099/InteriorReduction.olean
	$(LEAN) -o $@ $<
A343099/TwoSquareWitness.olean: A343099/TwoSquareWitness.lean
	$(LEAN) -o $@ $<
A343099/RepresentationSigns.olean: A343099/RepresentationSigns.lean A343099/Orbit.olean A343099/ThreeSquares.olean A343099/RootPair.olean
	$(LEAN) -o $@ $<
A343099/RepresentationPatterns.olean: A343099/RepresentationPatterns.lean A343099/RepresentationSigns.olean
	$(LEAN) -o $@ $<
A343099/CountingReduction.olean: A343099/CountingReduction.lean A343099/RepresentationPatterns.olean A343099/Orbit.olean A343099/Structural.olean A343099/InteriorCount.olean
	$(LEAN) -o $@ $<
A343099/GaussPrimitiveExistence.olean: A343099/GaussPrimitiveExistence.lean A343099/GaussFamilies.olean
	$(LEAN) -o $@ $<

A343099/Defs.olean: A343099/Defs.lean
	$(LEAN) -o $@ $<
A343099/Basic.olean: A343099/Basic.lean A343099/Defs.olean
	$(LEAN) -o $@ $<
A343099/Finite.olean: A343099/Finite.lean A343099/Basic.olean
	$(LEAN) -o $@ $<
A343099/Closure.olean: A343099/Closure.lean A343099/Finite.olean
	$(LEAN) -o $@ $<
A343099/CutoffPrimes.olean: A343099/CutoffPrimes.lean A343099/Defs.olean
	$(LEAN) -o $@ $<
A343099/CutoffReal.olean: A343099/CutoffReal.lean A343099/CutoffPrimes.olean
	$(LEAN) -o $@ $<
A343099/CrtSieve.olean: A343099/CrtSieve.lean A343099/SieveCompletion.olean
	$(LEAN) -o $@ $<
A343099/CrtSieveCompressed.olean: A343099/CrtSieveCompressed.lean A343099/CrtSieve.olean
	$(LEAN) -o $@ $<
A343099/Assembly.olean: A343099/Assembly.lean A343099/Oma.olean A343099/CutoffReal.olean A343099/CrtSieveCompressed.olean A343099/CrtSieveSmallWheel.olean A343099/ChunkAll.olean
	$(LEAN) -o $@ $<
A343099/Sieve.olean: A343099/Sieve.lean A343099/Closure.olean
	$(LEAN) -o $@ $<
A343099/SieveCompletion.olean: A343099/SieveCompletion.lean A343099/Sieve.olean
	$(LEAN) -o $@ $<
A343099/CrtSieveSmallWheel.olean: A343099/CrtSieveSmallWheel.lean A343099/CrtSieveCompressed.olean
	$(LEAN) -o $@ $<
A343099/ChunkLow.olean: A343099/ChunkLow.lean A343099/ChunkSieve.olean
	$(LEAN) -o $@ $<
A343099/ChunkAll.olean: A343099/ChunkAll.lean A343099/ChunkLow.olean A343099/ChunkZero.olean A343099/ChunkSieve.olean
	$(LEAN) -o $@ $<
A343099/Chunks/%.olean: A343099/Chunks/%.lean A343099/ChunkSieve.olean
	$(LEAN) -o $@ $<
A343099/Oma.olean: A343099/Oma.lean A343099/SieveCompletion.olean
	$(LEAN) -o $@ $<

.PHONY: check-strength
check-strength:
	$(LEAN) A343099/Strength.lean

.PHONY: check-chunks
check-chunks: A343099/ChunkSieve.olean A343099/ChunkZero.olean

A343099/ChunkSieve.olean: A343099/ChunkSieve.lean A343099/CrtSieveSmallWheel.olean
	$(LEAN) -o $@ $<
A343099/ChunkZero.olean: A343099/ChunkZero.lean A343099/ChunkSieve.olean
	$(LEAN) -o $@ $<

.PHONY: check-finite
check-finite: $(CHUNK_MODULES) A343099/ChunkLow.olean A343099/ChunkZero.olean A343099/ChunkAll.olean
