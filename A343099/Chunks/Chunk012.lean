import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_012_subset : chunkSurvivors 12 ⊆ sieve39n := by decide

theorem chunk_012_covered : ChunkCovered 12 :=
  covered_of_chunk_subset chunk_012_subset

end A343099
