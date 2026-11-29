import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_039_subset : chunkSurvivors 39 ⊆ sieve39n := by decide

theorem chunk_039_covered : ChunkCovered 39 :=
  covered_of_chunk_subset chunk_039_subset

end A343099
