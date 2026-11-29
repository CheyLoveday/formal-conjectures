import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunkZero_subset : chunkSurvivors 0 ⊆ sieve39n := by decide

theorem chunkZero_covered : ChunkCovered 0 :=
  covered_of_chunk_subset chunkZero_subset

end A343099
