import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_097_subset : chunkSurvivors 97 ⊆ sieve39n := by decide

theorem chunk_097_covered : ChunkCovered 97 :=
  covered_of_chunk_subset chunk_097_subset

end A343099
