import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_133_subset : chunkSurvivors 133 ⊆ sieve39n := by decide

theorem chunk_133_covered : ChunkCovered 133 :=
  covered_of_chunk_subset chunk_133_subset

end A343099
