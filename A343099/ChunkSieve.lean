import A343099.CrtSieveSmallWheel

/-!
# Chunked 17-wheel coverage certificates

Each chunk is a separate mathematical coverage component. No theorem in this
file combines the chunks by normalizing a giant list.
-/

namespace A343099

/-- Number of base residues per independent computation. -/
def chunkSize : ℕ := 64

/-- Chunk `i` of the 17-wheel's residue list. -/
def wheelChunk (i : ℕ) : List ℕ :=
  (smallWheelResidues.drop (chunkSize * i)).take chunkSize

/-- The precise number of chunks in the current 64-residue configuration. -/
def chunkCount : ℕ := 142

set_option maxRecDepth 1000000 in
lemma smallWheelResidues_length : smallWheelResidues.length = 9072 := by decide

lemma list_get_chunk_index {α : Type*} {l : List α} {r : α} (hr : r ∈ l) :
    ∃ i, i < (l.length + chunkSize - 1) / chunkSize ∧
      r ∈ (l.drop (chunkSize * i)).take chunkSize := by
  obtain ⟨j, hj, hrj⟩ := List.mem_iff_getElem.mp hr
  refine ⟨j / chunkSize, ?_, ?_⟩
  · rw [Nat.div_lt_iff_lt_mul (by decide : 0 < chunkSize), chunkSize]
    omega
  · have hdiv : chunkSize * (j / chunkSize) ≤ j := Nat.mul_div_le _ _
    have hmod : j % chunkSize < chunkSize := Nat.mod_lt _ (by decide)
    have hrep : chunkSize * (j / chunkSize) + j % chunkSize = j := by
      have ht := Nat.mod_add_div j chunkSize
      simp [chunkSize] at ht ⊢
      omega
    have hlen : j % chunkSize < ((l.drop (chunkSize * (j / chunkSize))).take chunkSize).length := by
      simp only [List.length_take, List.length_drop, chunkSize]
      omega
    have hm := List.getElem_mem hlen
    have heq : ((l.drop (chunkSize * (j / chunkSize))).take chunkSize)[j % chunkSize]'hlen = r := by
      rw [List.getElem_take, List.getElem_drop]
      simpa only [hrep] using hrj
    rwa [heq] at hm

lemma mem_wheelChunk_of_mem {r : ℕ} (hr : r ∈ smallWheelResidues) :
    ∃ i < chunkCount, r ∈ wheelChunk i := by
  obtain ⟨i, hi, hm⟩ := list_get_chunk_index hr
  refine ⟨i, ?_, hm⟩
  simpa [chunkCount, smallWheelResidues_length, chunkSize] using hi

/-- Necessary-condition tests against the 11 low-prime bounds and 13 larger
modular-root tests used by the finite sieve. -/
def ChunkNecessary (n : ℕ) : Prop :=
  ∀ q ∈ sievePrimes, ¬ (4 * q ^ 2 < n ∧ BoundedRootNegMod n q)

/-- Every necessary-condition survivor whose base residue belongs to chunk `i`
lies in the exact 39-element set. -/
def ChunkCovered (i : ℕ) : Prop :=
  ∀ n : ℕ, n < 100000000 → sieveActivation ≤ n → n % 8 = 3 →
    n % smallWheelModulus ∈ wheelChunk i → ChunkNecessary n → n ∈ sieve39n

/-- A per-chunk candidate computation has at most chunkSize * 49 entries. -/
def chunkSurvivors (i : ℕ) : List ℕ :=
  (wheelCandidates 100000000 smallWheelModulus (wheelChunk i)).filter fun n ↦
    decide (n < 100000000 && sieveActivation ≤ n) && necessarySieveBoolFast n

lemma mem_chunkSurvivors_of_good {n i : ℕ} (hbound : n < 100000000)
    (hlarge : sieveActivation ≤ n) (hr : n % smallWheelModulus ∈ wheelChunk i)
    (hgood : ChunkNecessary n) : n ∈ chunkSurvivors i := by
  rw [chunkSurvivors, List.mem_filter]
  exact ⟨mem_wheelCandidates_of_mod hbound hr,
    by simp [hbound, hlarge, necessarySieveBoolFast_eq_true.mpr hgood]⟩

/-- The interface between a checked per-chunk candidate list and its formal
coverage theorem. -/
lemma covered_of_chunk_subset {i : ℕ} (hs : chunkSurvivors i ⊆ sieve39n) :
    ChunkCovered i := by
  intro n hn hl _ hr hgood
  exact hs (mem_chunkSurvivors_of_good (n := n) (i := i) hn hl hr hgood)

/-- A separate literal certificate below the activation threshold. -/
def LowCovered : Prop :=
  ∀ n : ℕ, n < sieveActivation → n % 8 = 3 → ChunkNecessary n → n ∈ sieve39n

/-- Generic assembly: 71 small coverage components plus the literal low case
yield the full sieve coverage. No list computation appears in the proof. -/
lemma coverage_of_chunks_and_low (hchunks : ∀ i < chunkCount, ChunkCovered i)
    (hlow : LowCovered) : SieveCoverage := by
  intro n hn hnmod hgood
  by_cases hl : sieveActivation ≤ n
  · have hr : n % smallWheelModulus ∈ smallWheelResidues :=
      smallWheelResidues_coverage hnmod hl hgood
    obtain ⟨i, hi, hri⟩ := mem_wheelChunk_of_mem hr
    exact hchunks i hi n hn hl hnmod hri hgood
  · exact hlow n (by omega) hnmod hgood

/-- Assemble all chunks into the stronger squarefree core classification. -/
lemma finiteCoreSieve_of_chunks_and_low (hsplit : SmallSplitPrimeObstruction)
    (hchunks : ∀ i < chunkCount, ChunkCovered i) (hlow : LowCovered) :
    FiniteCoreSieve :=
  finiteCoreSieve_of_coverage hsplit (coverage_of_chunks_and_low hchunks hlow)

end A343099
